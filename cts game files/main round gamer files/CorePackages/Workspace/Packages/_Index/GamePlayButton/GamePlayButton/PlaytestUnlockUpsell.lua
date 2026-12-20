-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlaytestUnlockUpsell
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local PlayabilityStatusEnum = (require(Parent.DiscoveryTypes)).PlayabilityStatusEnum
local FFlagLuaAppPlayButtonAmpAgeCheckFlow = (require(Parent.SharedFlags)).FFlagLuaAppPlayButtonAmpAgeCheckFlow
local u14 = {
    AgeVerification = "AgeVerification",
    UpdatePlaytestSettings = "UpdatePlaytestSettings",
    TrustedFriends = "TrustedFriends",
}

return {
    Type = u14,
    getType = function(a1)
        -- Line: 17
        -- upvalues: PlayabilityStatusEnum (val), FFlagLuaAppPlayButtonAmpAgeCheckFlow (val), u14 (val)
        -- types: a1: string?
        if a1 == PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser then
            return u14.AgeVerification
        end

        if FFlagLuaAppPlayButtonAmpAgeCheckFlow
            and a1 == PlayabilityStatusEnum.ContextualPlayabilityAgeCheckRequired then
            return u14.AgeVerification
        end

        if a1 ~= PlayabilityStatusEnum.ContextualPlayabilityPlaytestDisabled
            and a1 ~= PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval then
            if a1 == PlayabilityStatusEnum.ContextualPlayabilityTrustedFriendRequired then
                return u14.TrustedFriends
            end

            return nil
        end

        return u14.UpdatePlaytestSettings
    end,
}