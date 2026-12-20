-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.isVideoEligibleForPlayability
-- Decompile time: 1.96 ms

local Parent = script:FindFirstAncestor("VideoUtils").Parent
local Cryo = require(Parent.Cryo)
local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local FFlagLuaAppUsePrevalidatedVideoGamePlayability = (require(Parent.SharedFlags)).FFlagLuaAppUsePrevalidatedVideoGamePlayability
local u17 = {
    PlayabilityStatusEnum.UnderReview,
    PlayabilityStatusEnum.UniverseRootPlaceIsPrivate,
    PlayabilityStatusEnum.InsufficientPermissionFriendsOnly,
    PlayabilityStatusEnum.InsufficientPermissionGroupOnly,
    PlayabilityStatusEnum.GameUnapproved,
    PlayabilityStatusEnum.AccountRestricted,
    PlayabilityStatusEnum.ComplianceBlocked,
    PlayabilityStatusEnum.ContextualPlayabilityRegionalCompliance,
    PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls,
    PlayabilityStatusEnum.ContextualPlayabilityAgeGated,
    PlayabilityStatusEnum.ContextualPlayabilityUnrated,
    PlayabilityStatusEnum.ContextualPlayabilityAgeGatedByDescriptor,
    PlayabilityStatusEnum.ContextualPlayabilityExperienceBlockedParentalControls,
    PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval,
    PlayabilityStatusEnum.ContextualPlayabilityAgeCheckRequired,
    PlayabilityStatusEnum.ContextualPlayabilityCoreGated,
    PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser,
}

return function(a1, a2, a3)
    -- Line: 38
    -- upvalues: FFlagLuaAppUsePrevalidatedVideoGamePlayability (val), Cryo (val), u17 (val)
    -- types: a1: boolean, a2: table?, a3: boolean?
    if FFlagLuaAppUsePrevalidatedVideoGamePlayability and a3 then
        return true
    end

    if a1 and a2 ~= nil then
        if a2.isPlayable == true then
            return true
        end

        if Cryo.List.find(u17, a2.playabilityStatus) ~= nil then
            return false
        end

        return true
    end

    return false
end