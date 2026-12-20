-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.usePlayButtonContextualMessage
-- Decompile time: 4.04 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local PlayButtonStates = require(GamePlayButton.PlayButtonStates)

require(Parent.PlayabilityRodux)

local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local LaunchErrorLocalizationKeys = require(Parent.GameLaunch).LaunchErrorLocalizationKeys
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GameHydrationReact = require(Parent.GameHydrationReact)
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local useGameProductInfoSelector = (require(Parent.GameProductInfoRodux)).useGameProductInfoSelector
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ExperienceDetailsNoticeType = (require(Parent.DiscoveryTypes)).ExperienceDetailsNoticeType

local function u54(a1, a2, a3)
    -- Line: 22
    -- upvalues: PlayabilityStatusEnum (val), getAppFeaturePolicies (val), LaunchErrorLocalizationKeys (val)
    if not a2 then
        return nil
    end

    if a1 ~= nil then
        local v1

        if a2.playabilityStatus ~= PlayabilityStatusEnum.PurchaseRequired
            and a2.playabilityStatus ~= PlayabilityStatusEnum.FiatPurchaseRequired then
            if a2.playabilityStatus == PlayabilityStatusEnum.DeviceRestricted then
                v1 = getAppFeaturePolicies().getPlatformDisplayName() or ""

                if v1 ~= "" then
                    return "Feature.ExperienceDetails.UnplayableError.DeviceRestrictedCustom", {device = v1}
                end
            end

            return LaunchErrorLocalizationKeys[a2.playabilityStatus]
        end

        if a3 ~= nil and a3.isForSale ~= false then
            if a2.playabilityStatus == PlayabilityStatusEnum.DeviceRestricted then
                v1 = getAppFeaturePolicies().getPlatformDisplayName() or ""

                if v1 ~= "" then
                    return "Feature.ExperienceDetails.UnplayableError.DeviceRestrictedCustom", {device = v1}
                end
            end

            return LaunchErrorLocalizationKeys[a2.playabilityStatus]
        end
    end

    return "Feature.ExperienceDetails.UnplayableError.UnplayableOther"
end

local function v1(a1, a2, a3) -- Line: 59; upvalues: u54 (val)
    local v1, v2 = u54(a1, a2, a3)

    if v1 == nil then
        return nil
    end

    if not v2 then
        return v1
    end

    local v3 = table.clone(v2)
    v3[1] = v1

    return v3
end

return function(a1, a2, a3)
    -- Line: 78
    -- upvalues: useAppPolicy (val), useSelector (val), GameHydrationReact (val), useGameProductInfoSelector (val)
    -- upvalues: useLocalization (val), PlayButtonStates (val), u54 (val), ExperienceDetailsNoticeType (val)
    -- upvalues: FFlagEnableGameJoinEarlyAccess (val), PlayabilityStatusEnum (val)
    -- types: a2: string
    local v1
    local v2 = useAppPolicy(function(a1) -- Line: 79
        return {experienceDetailsNoticeType = a1.getExperienceDetailsNoticeType()}
    end)
    local v3 = useSelector(function(a1_2) -- Line: 85; upvalues: a1 (val)
        return a1_2.PlayabilityStatus
            and a1_2.PlayabilityStatus[a1]
                and a1_2.PlayabilityStatus[a1].unplayableDisplayText
            or nil
    end)
    local v4 = useSelector(function(a1_2) -- Line: 92; upvalues: a1 (val)
        return a1_2.GameDetails[a1]
    end)
    local v5 = GameHydrationReact.useGameInfo(a1)
    local rootPlaceId = v4 and v4.rootPlaceId or v5 and v5.rootPlaceId or nil
    local v6 = useGameProductInfoSelector(a1)
    local v7 = {agreeToNotice = "Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice"}

    if a2 ~= PlayButtonStates.UnplayableOther then
        v1 = nil
    else
        local v8, v9 = u54(rootPlaceId, a3, v6)

        if v8 == nil then
            v1 = nil
        elseif not v9 then
            v1 = v8
        else
            local v10 = table.clone(v9)
            v10[1] = v8
            v1 = v10
        end
    end

    v7.unplayableOtherFallback = v1
    local v11 = useLocalization(v7)

    if a2 ~= PlayButtonStates.Playable
        and a2 ~= PlayButtonStates.PlayableWithParty
        and a2 ~= PlayButtonStates.WaitingForParty then
        if FFlagEnableGameJoinEarlyAccess
            and a3 ~= nil
            and a3.playabilityStatus == PlayabilityStatusEnum.PlusSubscriptionRequired then
            return nil
        end

        if v3 and v3 ~= "" then
            return v3
        end

        if a2 == PlayButtonStates.UnplayableOther then
            return v11.unplayableOtherFallback
        end

        return nil
    end

    if v2.experienceDetailsNoticeType == ExperienceDetailsNoticeType.InExperiencePurchase then
        return v11.agreeToNotice
    end

    if FFlagEnableGameJoinEarlyAccess
        and a3 ~= nil
        and a3.playabilityStatus == PlayabilityStatusEnum.PlusSubscriptionRequired then
        return nil
    end

    if v3 and v3 ~= "" then
        return v3
    end

    if a2 == PlayButtonStates.UnplayableOther then
        return v11.unplayableOtherFallback
    end

    return nil
end