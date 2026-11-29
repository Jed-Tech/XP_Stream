param(
    [Parameter(Mandatory = $false)]
    [string]$Mod = "xp_stream",

    [Parameter(Mandatory = $false)]
    [string]$Loader = "all",

    [Parameter(Mandatory = $false)]
    [string]$Platform = "all"
)

$ErrorActionPreference = "Stop"

function Read-PropertiesFile {
    param([string]$Path)

    $values = @{}
    Get-Content -LiteralPath $Path | ForEach-Object {
        if ($_ -match '^\s*#' -or $_ -match '^\s*$') {
            return
        }

        $parts = $_ -split '=', 2
        if ($parts.Count -eq 2) {
            $values[$parts[0].Trim()] = $parts[1].Trim()
        }
    }

    return $values
}

function Get-CurseForgeMinecraftVersion {
    param([string]$Version)

    if ($Version -notmatch '^(\d+)\.(\d+)(?:\.(\d+))?(?:-(snapshot|pre|rc)-\d+)?$') {
        throw "Unsupported CurseForge Minecraft version format: '$Version'."
    }

    $one = $Matches[1]
    $major = $Matches[2]
    $patch = $Matches[3]
    if ($Matches[4]) {
        return [pscustomobject]@{
            Type = "minecraft-$one-snapshots"
            Slug = "$one-$major-snapshot"
        }
    }

    $slug = if ($patch) { "$one-$major-$patch" } else { "$one-$major" }

    return [pscustomobject]@{
        Type = "minecraft-$one-$major"
        Slug = $slug
    }
}

function Get-PublishTaskPath {
    param(
        [string]$ModId,
        [string]$LoaderName,
        [string]$PlatformName
    )

    if ($LoaderName -eq "fabric") {
        if ($PlatformName -eq "modrinth") {
            return ":mods:${ModId}:publishFabric:modrinth"
        }

        return ":mods:${ModId}:publishFabric:publishFabricPublicationToCurseForge"
    }

    if ($PlatformName -eq "modrinth") {
        return ":mods:${ModId}:publishNeoForge:modrinth"
    }

    switch ($ModId) {
        "xp_stream" { return ":mods:${ModId}:neoforge:publishNeoForgePublicationToCurseForge" }
        "saturation_regen" { return ":mods:${ModId}:publishNeoForge:publishNeoforgePublicationToCurseForge" }
        default { throw "Add a NeoForge CurseForge task mapping for mod '$ModId'." }
    }
}

if ([string]::IsNullOrWhiteSpace($Loader)) {
    $Loader = "all"
}

if ([string]::IsNullOrWhiteSpace($Platform)) {
    $Platform = "all"
}

$validLoaders = @("all", "fabric", "neoforge")
if ($validLoaders -notcontains $Loader) {
    throw "Invalid loader '$Loader'. Expected 'all', 'fabric', or 'neoforge'."
}

$validPlatforms = @("all", "modrinth", "curseforge")
if ($validPlatforms -notcontains $Platform) {
    throw "Invalid platform '$Platform'. Expected 'all', 'modrinth', or 'curseforge'."
}

$root = Split-Path -Parent $PSScriptRoot
$rootPropsPath = Join-Path $root "gradle.properties"
$modPropsPath = Join-Path $root "mods\$Mod\gradle.properties"
$changelogPath = Join-Path $root "mods\$Mod\CHANGELOG.md"

if (-not (Test-Path -LiteralPath $modPropsPath)) {
    throw "Unknown mod '$Mod'. Expected gradle.properties at '$modPropsPath'."
}

$rootProps = Read-PropertiesFile -Path $rootPropsPath
$props = Read-PropertiesFile -Path $modPropsPath
$modId = $props["mod_id"]
$modName = $props["mod_name"]
$modVersion = $props["mod_version"]
$modrinthProjectId = $props["modrinth_project_id"]
$curseforgeProjectId = $props["curseforge_project_id"]
$modrinthToken = $env:MODRINTH_TOKEN
$curseforgeToken = $env:CURSEFORGE_TOKEN

$loadersToCheck = if ($Loader -eq "all") { @("fabric", "neoforge") } else { @($Loader) }
$platformsToCheck = if ($Platform -eq "all") { @("modrinth", "curseforge") } else { @($Platform) }
$checkModrinth = $platformsToCheck -contains "modrinth"
$checkCurseForge = $platformsToCheck -contains "curseforge"

$issues = [System.Collections.Generic.List[string]]::new()
$notes = [System.Collections.Generic.List[string]]::new()
$verified = [System.Collections.Generic.List[string]]::new()

if ([string]::IsNullOrWhiteSpace($modId)) {
    $issues.Add("Missing 'mod_id' in '$modPropsPath'.")
}

if ([string]::IsNullOrWhiteSpace($modName)) {
    $issues.Add("Missing 'mod_name' in '$modPropsPath'.")
}

if ([string]::IsNullOrWhiteSpace($modVersion)) {
    $issues.Add("Missing 'mod_version' in '$modPropsPath'.")
}

if (-not [string]::IsNullOrWhiteSpace($modVersion)) {
    if (-not (Test-Path -LiteralPath $changelogPath)) {
        $issues.Add("Missing changelog at '$changelogPath'.")
    } else {
        $escapedVersion = [regex]::Escape($modVersion)
        $changelog = Get-Content -Raw -LiteralPath $changelogPath
        if ($changelog -notmatch "(?m)^## \[$escapedVersion\](?:\s|$)") {
            $issues.Add("Could not find a CHANGELOG section for version '$modVersion' in '$changelogPath'.")
        } else {
            $verified.Add("CHANGELOG section exists for version $modVersion")
        }
    }
}

foreach ($loaderName in $loadersToCheck) {
    $minecraftProperty = "${loaderName}_minecraft_version"
    if ([string]::IsNullOrWhiteSpace($rootProps[$minecraftProperty])) {
        $issues.Add("Missing '$minecraftProperty' in '$rootPropsPath'.")
    }
}

if ($checkModrinth) {
    if ([string]::IsNullOrWhiteSpace($modrinthProjectId)) {
        $issues.Add("Missing 'modrinth_project_id' in '$modPropsPath'.")
    }

    if ([string]::IsNullOrWhiteSpace($modrinthToken)) {
        $issues.Add("Environment variable 'MODRINTH_TOKEN' is not set.")
    }

    if (-not [string]::IsNullOrWhiteSpace($modrinthToken)) {
        try {
            $modrinthHeaders = @{ "Authorization" = $modrinthToken }
            $null = Invoke-RestMethod -Uri "https://api.modrinth.com/v2/user" -Headers $modrinthHeaders -UserAgent "JedTech-XP_Stream/1.0" -Method Get
            $verified.Add("MODRINTH_TOKEN was accepted by Modrinth")
        } catch {
            $issues.Add("MODRINTH_TOKEN was rejected by Modrinth: $($_.Exception.Message)")
        }
    }

    try {
        $modrinthVersions = Invoke-RestMethod -Uri "https://api.modrinth.com/v2/tag/game_version" -UserAgent "JedTech-XP_Stream/1.0" -Method Get
        $modrinthLoaders = Invoke-RestMethod -Uri "https://api.modrinth.com/v2/tag/loader" -UserAgent "JedTech-XP_Stream/1.0" -Method Get

        foreach ($loaderName in $loadersToCheck) {
            $minecraftVersion = $rootProps["${loaderName}_minecraft_version"]
            if ($minecraftVersion -and -not ($modrinthVersions | Where-Object { $_.version -eq $minecraftVersion })) {
                $issues.Add("Modrinth does not currently list Minecraft '$minecraftVersion'.")
            } elseif ($minecraftVersion) {
                $verified.Add("Modrinth lists Minecraft $minecraftVersion")
            }

            if (-not ($modrinthLoaders | Where-Object { $_.name -eq $loaderName })) {
                $issues.Add("Modrinth does not currently list loader '$loaderName'.")
            } else {
                $verified.Add("Modrinth lists loader $loaderName")
            }
        }
    } catch {
        $issues.Add("Could not validate the Modrinth catalog: $($_.Exception.Message)")
    }

    if ($modrinthProjectId -and $modVersion -and $modrinthToken) {
        try {
            $project = [Uri]::EscapeDataString($modrinthProjectId)
            $headers = @{ "Authorization" = $modrinthToken }
            $published = Invoke-RestMethod -Uri "https://api.modrinth.com/v2/project/$project/version" -Headers $headers -UserAgent "JedTech-XP_Stream/1.0" -Method Get
            foreach ($loaderName in $loadersToCheck) {
                $existing = $published | Where-Object { $_.version_number -eq $modVersion -and $_.loaders -contains $loaderName }
                if ($existing) {
                    $issues.Add("Modrinth already has $modVersion for $loaderName on project '$modrinthProjectId'.")
                } else {
                    $verified.Add("No existing Modrinth version $modVersion for $loaderName")
                }
            }
        } catch {
            $issues.Add("Could not check existing Modrinth versions: $($_.Exception.Message)")
        }
    }
}

if ($checkCurseForge) {
    if ([string]::IsNullOrWhiteSpace($curseforgeProjectId)) {
        $issues.Add("Missing 'curseforge_project_id' in '$modPropsPath'.")
    }

    if ([string]::IsNullOrWhiteSpace($curseforgeToken)) {
        $issues.Add("Environment variable 'CURSEFORGE_TOKEN' is not set.")
    }

    if (-not [string]::IsNullOrWhiteSpace($curseforgeToken)) {
        try {
            $curseForgeHeaders = @{ "X-Api-Token" = $curseforgeToken }
            # CurseForge returns a top-level JSON array. Wrapping Invoke-RestMethod
            # in @() produces a one-element nested array in Windows PowerShell,
            # which prevents property-based catalog lookups from matching.
            $curseForgeTypes = Invoke-RestMethod -Uri "https://minecraft.curseforge.com/api/game/version-types" -Headers $curseForgeHeaders -Method Get
            $curseForgeVersions = Invoke-RestMethod -Uri "https://minecraft.curseforge.com/api/game/versions" -Headers $curseForgeHeaders -Method Get

            foreach ($loaderName in $loadersToCheck) {
                $minecraftVersion = $rootProps["${loaderName}_minecraft_version"]
                $expectedVersion = Get-CurseForgeMinecraftVersion -Version $minecraftVersion
                if ($loaderName -eq "fabric") {
                    $catalogType = $rootProps["curseforge_fabric_game_version_type"]
                    $catalogSlug = $rootProps["curseforge_fabric_game_version_slug"]
                    if ($catalogType -ne $expectedVersion.Type -or $catalogSlug -ne $expectedVersion.Slug) {
                        $issues.Add("CurseForge tag '$catalogType' / '$catalogSlug' does not match Fabric Minecraft '$minecraftVersion'. Expected '$($expectedVersion.Type)' / '$($expectedVersion.Slug)'.")
                        continue
                    }
                } else {
                    if ($expectedVersion.Type -like "*-snapshots") {
                        $issues.Add("The NeoForge CurseForge tasks currently derive a stable tag for '$minecraftVersion'. Configure snapshot publishing before uploading.")
                        continue
                    }
                    $catalogType = $expectedVersion.Type
                    $catalogSlug = $expectedVersion.Slug
                }

                $matchingType = $curseForgeTypes | Where-Object { $_.slug -eq $catalogType } | Select-Object -First 1
                if (-not $matchingType) {
                    $issues.Add("CurseForge does not currently list game-version type '$catalogType' for $loaderName.")
                    continue
                }

                $matchingVersion = $curseForgeVersions | Where-Object {
                    $_.gameVersionTypeID -eq $matchingType.id -and $_.slug -eq $catalogSlug
                } | Select-Object -First 1

                if (-not $matchingVersion) {
                    $issues.Add("CurseForge does not currently list '$catalogType' / '$catalogSlug' for $loaderName.")
                } else {
                    $verified.Add("CurseForge lists $catalogType / $catalogSlug for $loaderName")
                }
            }

            $environmentType = $curseForgeTypes | Where-Object { $_.slug -eq "environment" } | Select-Object -First 1
            if (-not $environmentType) {
                $issues.Add("CurseForge does not currently expose the required environment catalog group.")
            } else {
                $environmentSlugs = @($curseForgeVersions | Where-Object { $_.gameVersionTypeID -eq $environmentType.id } | ForEach-Object { $_.slug })
                foreach ($requiredEnvironment in @("client", "server")) {
                    if ($environmentSlugs -notcontains $requiredEnvironment) {
                        $issues.Add("CurseForge does not currently expose environment '$requiredEnvironment'.")
                    }
                }
                if ($environmentSlugs -contains "client" -and $environmentSlugs -contains "server") {
                    $verified.Add("CurseForge lists the client and server environments")
                }
            }

            if ($loadersToCheck -contains "neoforge") {
                $neoForgeVersion = $rootProps["neoforge_version"]
                if ($curseForgeVersions | Where-Object { $_.name -eq $neoForgeVersion }) {
                    $verified.Add("CurseForge lists NeoForge $neoForgeVersion")
                } else {
                    $notes.Add("CurseForge does not list exact NeoForge build '$neoForgeVersion'; the upload still targets the NeoForge loader and Minecraft family.")
                }
            }
        } catch {
            $issues.Add("Could not validate the CurseForge catalog or token: $($_.Exception.Message)")
        }
    }
}

Write-Host "Publish preflight"
Write-Host "  Mod: $Mod"
Write-Host "  Loader: $Loader"
Write-Host "  Platform: $Platform"
Write-Host "  Mod name: $modName"
Write-Host "  Mod version: $modVersion"

if ($issues.Count -gt 0) {
    Write-Host ""
    Write-Host "Blocking issues:"
    foreach ($issue in $issues) {
        Write-Host "  - $issue"
    }

    if ($notes.Count -gt 0) {
        Write-Host ""
        Write-Host "Notes:"
        foreach ($note in $notes) {
            Write-Host "  - $note"
        }
    }

    exit 1
}

Write-Host ""
Write-Host "Ready checks passed:"
foreach ($item in $verified) {
    Write-Host "  - $item"
}

if ($notes.Count -gt 0) {
    Write-Host ""
    Write-Host "Notes:"
    foreach ($note in $notes) {
        Write-Host "  - $note"
    }
}

Write-Host ""
Write-Host "Publish tasks (not run):"
foreach ($loaderName in $loadersToCheck) {
    foreach ($platformName in $platformsToCheck) {
        $taskPath = Get-PublishTaskPath -ModId $Mod -LoaderName $loaderName -PlatformName $platformName
        Write-Host "  [$loaderName/$platformName] .\gradlew.bat $taskPath --console=plain --no-daemon"
    }
}

exit 0
