-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen
-- Decompile time: 0.41 ms

local u0 = false
return {
    beginOutsideTrialIndicator = function() -- Line: 5; upvalues: u0 (ref)
        u0 = true
    end,
    finishOutsideTrialIndicator = function() -- Line: 9; upvalues: u0 (ref)
        u0 = false
    end,
    isOutsideTrialIndicator = function() -- Line: 13; upvalues: u0 (ref)
        return u0
    end,
}