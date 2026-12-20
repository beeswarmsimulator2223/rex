-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.useAdsManagerMenuButtonViewModel
-- Decompile time: 7.22 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(Parent.DataHydration.AdCampaigns)
require(Parent.DataHydration.CampaignStats)

local getAdsManagerUrl = require(script.Parent.getAdsManagerUrl)
require(script.Parent.AdsManagerMenuButtonView)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useOpenWebViewWithResumeRefresh = require(BuildExperience.utils.useOpenWebViewWithResumeRefresh)
local useRefreshAdsData = require(script.Parent.useRefreshAdsData)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildAdsManagerUniverseUrl = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local useScaledValue = Foundation.Hooks.useScaledValue
local u70 = game:DefineFastInt("BuildAdsManagerMenuWidth", 162)

return function(a1)
    -- Line: 42
    -- upvalues: React (val), useScaledValue (val), u70 (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: useRefreshAdsData (val), FFlagBuildAdsManagerUniverseUrl (val), getAdsManagerUrl (val)
    -- upvalues: useOpenWebViewWithResumeRefresh (val), FFlagBuildExperienceAdsAndRobuxTelemetry (val)
    -- upvalues: sendBuildExperienceEvent (val), IconName (val), InputSize (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local v2 = useScaledValue(u70)
    local adsManager = useLocalization({adsManager = LocalizationStrings.ADS_STATS_ADS_MANAGER}).adsManager
    local universeId = a1.universeId
    local v3 = useRefreshAdsData(
        universeId,
        {
            adCampaignsStore = a1.adCampaignsStore,
            campaignStatsStore = a1.campaignStatsStore,
        }
    )
    local u43 = if not FFlagBuildAdsManagerUniverseUrl then
        useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getDefaultAdsManagerUrl(), adsManager, v3, a1.appLifecycleObserverService)
    else
        useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getAdsManagerUrl(universeId), adsManager, v3, a1.appLifecycleObserverService)
    local v4 = {u43, if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else universeId}
    local u60 = React.useCallback(
        function()
            -- Line: 69
            -- upvalues: u5 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval), sendBuildExperienceEvent (upval)
            -- upvalues: universeId (val), u43 (ref)
            u5(false)

            if FFlagBuildExperienceAdsAndRobuxTelemetry then
                sendBuildExperienceEvent(
                    "ADS_MANAGER_OPEN_CLICK",
                    {universeId = universeId},
                    {
                        context = "get_users_menu",
                        isInExperience = if game.GameId ~= 0 then "true" else "false",
                    }
                )
            end

            u43()
        end,
        v4
    )
    local v5 = {u60}
    local v6 = React.useCallback(
        function(a1) -- Line: 80; upvalues: u60 (val)
            if a1 == "ads-manager" then
                u60()
            end
        end,
        v5
    )
    v4 = React.useCallback(
        function() -- Line: 86; upvalues: u5 (val)
            u5(function(a1) -- Line: 87
                return not a1
            end)
        end,
        {}
    )
    v5 = React.useCallback(
        function() -- Line: 92; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )
    local v7 = {adsManager}
    local v8 = React.useMemo(
        function() -- Line: 96; upvalues: adsManager (val), IconName (upval)
            return {
                {
                    id = "ads-manager",
                    text = adsManager,
                    trailing = {iconName = IconName.ArrowUpRightFromSquare},
                },
            }
        end,
        v7
    )

    return {
        layoutOrder = a1.layoutOrder,
        testId = a1.testId or "AdsManagerMenuButton",
        buttonSize = InputSize.Large,
        isMenuOpen = v1,
        menuSize = InputSize.Large,
        menuWidth = v2,
        menuItems = v8,
        onToggleMenu = v4,
        onCloseMenu = v5,
        onItemActivated = v6,
    }
end