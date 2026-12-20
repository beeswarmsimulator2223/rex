-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.useGoalLockedActions
-- Decompile time: 13.53 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView

require(Parent.DataHydration.CreatorAgentChat)

local GoalLockedActionId = require(BuildExperience.Analytics.Goals.GoalLockedActionId)
require(BuildExperience.Analytics.Goals.GoalTypes)
require(BuildExperience.Chat.chatTypes)

local FFlagBuildAdsManagerUniverseUrl = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local adCampaignEligibilityUtils = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils)
local adCampaignScheduleUtils = require(BuildExperience.Components.Ads.adCampaignScheduleUtils)
local AdCampaignCreatedToast = require(BuildExperience.Components.Ads.AdCampaignCreatedToast)
local CreateAdCampaignSheetContainer = require(BuildExperience.Components.Ads.CreateAdCampaignSheet.CreateAdCampaignSheetContainer)
local getAdsManagerUrl = require(BuildExperience.Components.Ads.getAdsManagerUrl).getAdsManagerUrl
local useCreateAdCampaign = require(BuildExperience.Components.Ads.useCreateAdCampaign)
local useGetAdCampaignEligibility = require(BuildExperience.Components.Ads.useGetAdCampaignEligibility)
local useGetAdCampaigns = require(BuildExperience.Components.Ads.useGetAdCampaigns)
local ExperienceShareOverlays = require(BuildExperience.Components.ShareAudience.ExperienceShareOverlays)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local BuildNavigationParams = require(BuildExperience.utils.BuildNavigationParams)
local useExperienceShareFlow = require(BuildExperience.utils.useExperienceShareFlow)
local u123 = UrlBuilder_3.fromString("create:dashboard/creations/experiences/{universeId}/monetization/developer-products")

local function useCreateAdAction(a1)
    -- Line: 48
    -- upvalues: useLocalization (val), LocalizationStrings (val), useOpenWebView (val)
    -- upvalues: useGetAdCampaignEligibility (val), FFlagEnablePaidAds (val), useCreateAdCampaign (val), React (val)
    -- upvalues: adCampaignEligibilityUtils (val), useGetAdCampaigns (val), adCampaignScheduleUtils (val)
    -- upvalues: getAdsManagerUrl (val), FFlagBuildAdsFundedNotCreatedError (val), CreateAdCampaignSheetContainer (val)
    -- upvalues: FFlagBuildAdsManagerUniverseUrl (val), FFlagBuildExperienceAdsAndRobuxTelemetry (val)
    -- upvalues: AdCampaignCreatedToast (val)
    -- types: a1: number
    local u314
    local v1 = useLocalization({
        adsManager = LocalizationStrings.ADS_STATS_ADS_MANAGER,
        createSuccess = LocalizationStrings.ADS_STATS_CREATE_SUCCESS,
    })
    local u9 = useOpenWebView()
    local adsManager = v1.adsManager
    local u17, u18 = useGetAdCampaignEligibility(if not FFlagEnablePaidAds then nil else a1)
    local v2 = useCreateAdCampaign(a1)
    local clearCreateError = v2.clearCreateError
    local dismissCreateError = v2.dismissCreateError
    local createCampaign = v2.createCampaign
    local isCreatePending = v2.isCreatePending
    local hasCreateError = v2.hasCreateError
    local v3, u32 = React.useState(false)
    local v4, u37 = React.useState(false)
    local v5, u42 = React.useState(nil)
    local u46, u47 = React.useState(false)
    local u51 = React.useRef(nil)
    local u55 = adCampaignEligibilityUtils.canCreateCampaign(u17)
    local v6, v7 = useGetAdCampaigns()
    local v8 = false

    if v7 == "Ready" then
        v8 = adCampaignScheduleUtils.hasActiveCampaign(v6, a1, DateTime.now().UnixTimestampMillis)
    end

    local u69 = not v8
    local v9 = {u46, u55, u9, a1, adsManager, clearCreateError, hasCreateError, u17}
    local u95 = React.useCallback(
        function()
            -- Line: 80
            -- upvalues: u46 (val), FFlagEnablePaidAds (upval), u55 (val), u9 (val), getAdsManagerUrl (upval), a1 (val)
            -- upvalues: adsManager (val), u37 (val), u42 (val), hasCreateError (val)
            -- upvalues: adCampaignEligibilityUtils (upval), u17 (val), u32 (val)
            if u46 then
                return
            end

            if FFlagEnablePaidAds and u55 then
                u37(false)

                u42(function(a1)
                    -- Line: 92
                    -- upvalues: hasCreateError (upval), adCampaignEligibilityUtils (upval), u17 (upval)
                    if hasCreateError and a1 ~= nil then
                        return a1
                    end

                    return adCampaignEligibilityUtils.campaignSheetTerms(u17, DateTime.now().UnixTimestampMillis)
                end)

                u32(true)

                return
            end

            u9(getAdsManagerUrl(a1), adsManager)
        end,
        v9
    )
    local v10 = {clearCreateError, dismissCreateError}
    local v11 = React.useCallback(
        function()
            -- Line: 112
            -- upvalues: u32 (val), FFlagBuildAdsFundedNotCreatedError (upval), dismissCreateError (val)
            -- upvalues: clearCreateError (val)
            u32(false)

            if FFlagBuildAdsFundedNotCreatedError then
                dismissCreateError()
                return
            end

            clearCreateError()
        end,
        v10
    )
    local v12 = {u17, createCampaign}
    v9 = React.useCallback(
        function(a1) -- Line: 121; upvalues: u51 (val), u17 (val), createCampaign (val)
            u51.current = u17
            createCampaign(a1)
        end,
        v12
    )
    local u116 = React.useRef(false)
    local v13 = {isCreatePending, hasCreateError}

    React.useEffect(
        function()
            -- Line: 127
            -- upvalues: u116 (val), isCreatePending (val), hasCreateError (val), u32 (val), u37 (val), u47 (val)
            -- upvalues: u51 (val)
            local current = u116.current
            u116.current = isCreatePending

            if current and not isCreatePending and not hasCreateError then
                u32(false)
                u37(true)
                u47(u51.current ~= nil)
            end
        end,
        v13
    )

    v13 = {u46, u18, u17}
    React.useEffect(
        function() -- Line: 137; upvalues: u18 (val), u17 (val), u51 (val), u46 (val), u47 (val)
            local v1 = false

            if u18 == "Ready" then
                v1 = false

                if u17 ~= nil then
                    v1 = u17 ~= u51.current
                end
            end

            if u46 then
                if v1 or u18 == "Failed" then
                    u51.current = nil
                    u47(false)
                end
            end
        end,
        v13
    )

    v13 = {a1}
    React.useEffect(
        function() -- Line: 147; upvalues: u51 (val), u47 (val), u42 (val)
            u51.current = nil
            u47(false)
            u42(nil)
        end,
        v13
    )

    v12 = React.useCallback(
        function() -- Line: 153; upvalues: u37 (val)
            u37(false)
        end,
        {}
    )
    local runStartMs = if v5 == nil then nil else v5.runStartMs
    local durationDays = if v5 == nil then nil else v5.durationDays

    if not FFlagEnablePaidAds then
        u314 = nil
    else
        local createElement = React.createElement
        local Fragment = React.Fragment
        local v14 = {}
        local createElement_2 = React.createElement
        local v15 = {
            waitForCreateResult = true,
            useLocalRunDates = true,
            universeId = if FFlagBuildAdsManagerUniverseUrl then
                a1
            else
                if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else a1,
            isOpen = v3,
            onClose = v11,
            onCreate = v9,
            isCreatePending = isCreatePending or u46,
            hasCreateError = hasCreateError,
            createErrorKind = v2.createErrorKind,
            campaignDurationDays = durationDays,
        }
        v15.estimatedPriceRobux = if v5 == nil then nil else v5.estimatedPriceRobux
        v15.campaignOffers = if v5 == nil then nil else v5.campaignOffers
        v15.runStartTimeMs = runStartMs
        v15.runEndTimeMs = if runStartMs == nil then
            nil
        else
            if durationDays == nil then
                nil
            else
                adCampaignScheduleUtils.campaignEndMs(runStartMs, durationDays)
        v14.Sheet = createElement_2(CreateAdCampaignSheetContainer, v15)
        v14.Toast = if not v4 then
            nil
        else
            React.createElement(
                AdCampaignCreatedToast,
                {
                    testId = "GoalAdCampaignCreatedToast",
                    onClose = v12,
                    title = v1.createSuccess,
                }
            )
        u314 = createElement(Fragment, nil, v14)
    end

    local u327 = v7 == "NotReady"

    return React.useMemo(
        function() -- Line: 193; upvalues: u95 (val), u69 (val), u327 (val), u314 (val)
            return {onActivate = u95, isEligible = u69, isLoading = u327, overlay = u314}
        end,
        {u95, u314, u69, u327}
    )
end

local function useSellItemsAction(a1, a2, a3)
    -- Line: 198
    -- upvalues: useLocalization (val), LocalizationStrings (val), useOpenWebView (val), React (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), u123 (val)
    -- types: a1: number
    local v1 = useLocalization({creatorHub = LocalizationStrings.GAME_CONFIGURATION_CREATOR_HUB})
    local u9 = useOpenWebView()
    local creatorHub = v1.creatorHub
    local v2 = {a1, a2, a3, u9, creatorHub}
    local u20 = React.useCallback(
        function()
            -- Line: 207
            -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval), a2 (val), a3 (val), u9 (val), u123 (upval)
            -- upvalues: a1 (val), creatorHub (val)
            if FFlagBuildExperienceMonetizationNativeUI and a2 ~= nil and a3 ~= nil then
                a2.navigate(
                    "BuildMonetization",
                    {target = a3}
                )
                return
            end

            u9(
                u123({universeId = a1}),
                creatorHub
            )
        end,
        v2
    )

    return React.useMemo(
        function() -- Line: 215; upvalues: u20 (val)
            return {isEligible = true, onActivate = u20}
        end,
        {u20}
    )
end

local function useShareWithFriendsAction(a1, a2)
    -- Line: 220
    -- upvalues: useExperienceShareFlow (val), React (val), ExperienceShareOverlays (val)
    -- types: a1: number, a2: number?
    local v1 = useExperienceShareFlow(a1, a2)
    local onShare = v1.onShare
    local u16 = React.createElement(
        ExperienceShareOverlays,
        {
            activeDialog = v1.activeDialog,
            hasShareError = v1.hasShareError,
            onCancel = v1.onCancelDialog,
            onConfirmFriends = v1.onConfirmFriends,
            onConfirmPlaytesters = v1.onConfirmPlaytesters,
        }
    )

    return React.useMemo(
        function() -- Line: 232; upvalues: onShare (val), u16 (val)
            return {isEligible = true, onActivate = onShare, overlay = u16}
        end,
        {onShare, u16}
    )
end

return function(a1)
    -- Line: 237
    -- upvalues: Navigation (val), BuildNavigationParams (val), useCreateAdAction (val), useSellItemsAction (val)
    -- upvalues: useShareWithFriendsAction (val), React (val), GoalLockedActionId (val)
    -- types: a1: number
    local v1
    local v2 = Navigation.useNavigation()
    local u12 = useCreateAdAction(a1)
    local u19 = useSellItemsAction(a1, v2, if v2 == nil then nil else BuildNavigationParams.getTarget(v2))
    local u27 = useShareWithFriendsAction(a1, if v1 == nil then nil else v1.placeId)
    local v3 = {u12, u19, u27}

    return {
        actions = React.useMemo(
            function() -- Line: 245; upvalues: GoalLockedActionId (upval), u12 (val), u19 (val), u27 (val)
                return {
                    [GoalLockedActionId.CreateAd] = u12,
                    [GoalLockedActionId.SellItems] = u19,
                    [GoalLockedActionId.ShareWithFriends] = u27,
                }
            end,
            v3
        ),
    }
end