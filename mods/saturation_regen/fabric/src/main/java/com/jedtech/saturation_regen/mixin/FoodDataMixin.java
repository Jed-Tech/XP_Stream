package com.jedtech.saturation_regen.mixin;

import com.jedtech.saturation_regen.SaturationRegenConfig;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.food.FoodData;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.Constant;
import org.spongepowered.asm.mixin.injection.ModifyConstant;

/**
 * Minecraft 26.3 {@link FoodData#tick(ServerPlayer)}: exhaustion drain; then if {@code naturalRegen && saturation > 0
 * && hurt && food >= 20}, fast sat-based heal every 10 ticks; else if {@code naturalRegen && food >= 18 && hurt}, slow
 * heal every 80 ticks (+6 exhaustion each); ...
 * <p>
 * We replace the {@code >= 20} comparison constant so that {@code food > penalty && food < 20} can use the
 * <strong>fast</strong> branch (same 10-tick cadence as full hunger when saturation is available). Hunger at or below
 * the penalty stays on the slow path via an impossible threshold ({@code 21}). Hunger {@code >= 20} keeps vanilla
 * {@code 20}.
 */
@Mixin(FoodData.class)
public abstract class FoodDataMixin {

    @ModifyConstant(method = "tick", constant = @Constant(intValue = 20))
    private int saturationRegen$replaceFullFoodBarThresholdForSaturationRegen(int original, ServerPlayer player) {
        FoodData self = (FoodData) (Object) this;
        int food = self.getFoodLevel();
        int penalty = SaturationRegenConfig.get().getRegenHungerPenaltyLevel();
        if (food >= 20) {
            return 20;
        }
        if (food > penalty && food < 20) {
            return penalty + 1;
        }
        return 21;
    }
}
