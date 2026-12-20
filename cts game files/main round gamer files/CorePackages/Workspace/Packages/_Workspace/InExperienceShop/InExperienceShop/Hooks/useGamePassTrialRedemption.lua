-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Hooks.useGamePassTrialRedemption
-- Decompile time: 3.82 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagLuaAppEnableGamePassFreeTrials = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local FFlagEnableFreeTrialTopBarChip = require(InExperienceShop.Flags.FFlagEnableFreeTrialTopBarChip)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)

require(InExperienceShop.Types)

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: SignalsReact (val), getInExperienceShopStore (val), FFlagLuaAppEnableGamePassFreeTrials (val)
    -- upvalues: React (val), FFlagEnableFreeTrialTopBarChip (val)
    -- types: a1: string, a3: string?
    local u6 = SignalsReact.useSignalState(getInExperienceShopStore)
    local v1 = SignalsReact.useSignalState(function(a1_2)
        -- Line: 30
        -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (upval), u6 (val), a1 (val)
        if not FFlagLuaAppEnableGamePassFreeTrials then
            return false
        end

        return (u6.getTrialRedemptionInFlight(a1_2))[a1] == true
    end)
    local v2 = SignalsReact.useSignalState(function(a1)
        -- Line: 37
        -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (upval), u6 (val)
        if not FFlagLuaAppEnableGamePassFreeTrials then
            return false
        end

        return next(u6.getTrialRedemptionInFlight(a1)) ~= nil
    end)
    local useCallback = React.useCallback
    local v3 = {
        a1,
        a2,
        if not FFlagEnableFreeTrialTopBarChip then nil else a3,
        u6.redeemGamePassTrial,
    }

    return {
        isActionLoading = v1,
        isActionDisabled = v2,
        onTryActivated = useCallback(
            function()
                -- Line: 45
                -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (upval), u6 (val), a1 (val), a2 (val)
                -- upvalues: FFlagEnableFreeTrialTopBarChip (upval), a3 (val)
                if FFlagLuaAppEnableGamePassFreeTrials then
                    u6.redeemGamePassTrial(a1, a2, if not FFlagEnableFreeTrialTopBarChip then nil else a3)
                end
            end,
            v3
        ),
    }
end