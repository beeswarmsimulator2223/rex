-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Components.DevStoreSeeAllPage
-- Decompile time: 4.51 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent

require(Parent.Navigation)

local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FFlagSplitPaneDevStoreSeeAllSupportRegion = require(Parent.SharedFlags).FFlagSplitPaneDevStoreSeeAllSupportRegion
local PaneHostContext = if not FFlagSplitPaneDevStoreSeeAllSupportRegion then
    nil
else
    require(Parent.SplitPane).PaneHostContext
local fetchDevStoreSeeAllPageIfNeeded = require(ExperienceStoreServerDrivenUi.Api.fetchDevStoreSeeAllPageIfNeeded)
local FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint = require(ExperienceStoreServerDrivenUi.Flags.FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint)
local useAppPolicy = if not FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint then
    nil
else
    require(Parent.UniversalAppPolicy).useAppPolicy
local PersonalizedRecommendationsHeaderMenu = if not FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint then
    nil
else
    require(ExperienceStoreServerDrivenUi.Components.PersonalizedRecommendationsHeaderMenu)
local getDevStoreSeeAllPageKey = require(ExperienceStoreServerDrivenUi.Utils.getDevStoreSeeAllPageKey)

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 47; types: a1: table, a2: string
    return a1[a2] or a1.navigation and a1.navigation.getParam(a2)
end

return React.memo(function(a1)
    -- Line: 51
    -- upvalues: getDevStoreSeeAllPageKey (val), useLocalization (val)
    -- upvalues: FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint (val), useAppPolicy (val)
    -- upvalues: FFlagSplitPaneDevStoreSeeAllSupportRegion (val), React (val), PaneHostContext (val)
    -- upvalues: SduiLoadTimer (val), FFlagSduiErrorPaths (val), getSduiClientPageScope (val)
    -- upvalues: fetchDevStoreSeeAllPageIfNeeded (val), SduiPageEntryPoint (val)
    -- upvalues: PersonalizedRecommendationsHeaderMenu (val), CompositionTags (val)
    -- types: a1: table
    local v1
    local universeId = a1.universeId

    if not universeId then
        universeId = a1.navigation

        if universeId then
            universeId = a1.navigation.getParam("universeId")
        end
    end

    local u10 = getDevStoreSeeAllPageKey(universeId)
    local v2 = useLocalization({pageTitle = "Feature.GameDetails.Label.Store"})
    local v3 = if not FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint then
        false
    else
        useAppPolicy(function(a1) -- Line: 58
            return a1.getShowInContextPersonalizedRecommendationsExperienceDetailsStore()
        end)
    local v4 = if not FFlagSplitPaneDevStoreSeeAllSupportRegion then
        nil
    else
        React.useContext(PaneHostContext)
    local pageTimer = a1.pageTimer

    if not pageTimer then
        pageTimer = a1.navigation

        if pageTimer then
            pageTimer = a1.navigation.getParam("pageTimer")
        end
    end

    local v5 = {u10, pageTimer}
    local u44 = React.useMemo(
        function() -- Line: 65; upvalues: pageTimer (val), SduiLoadTimer (upval)
            return pageTimer or SduiLoadTimer.createLoadTimer("DevStoreSeeAll")
        end,
        v5
    )

    if FFlagSduiErrorPaths then
        v1 = {u10, u44, universeId}
        React.useMemo(
            function() -- Line: 71; upvalues: universeId (val), getSduiClientPageScope (upval), u10 (val)
                if not universeId then
                    return nil
                end

                local v1 = getSduiClientPageScope(u10)
                v1.set(
                    "devStoreSectionsFired",
                    {}
                )

                return v1
            end,
            v1
        )
    end

    v1 = {universeId, u44}
    React.useEffect(
        function() -- Line: 81; upvalues: universeId (val), fetchDevStoreSeeAllPageIfNeeded (upval), u44 (val)
            if universeId then
                fetchDevStoreSeeAllPageIfNeeded(universeId, u44)
            end
        end,
        v1
    )

    v1 = {universeId}
    local v6 = React.useCallback(
        function()
            -- Line: 87
            -- upvalues: universeId (val), SduiLoadTimer (upval), fetchDevStoreSeeAllPageIfNeeded (upval)
            if universeId then
                local DevStoreSeeAll = SduiLoadTimer.createLoadTimer("DevStoreSeeAll")
                DevStoreSeeAll.start("refresh")
                fetchDevStoreSeeAllPageIfNeeded(universeId, DevStoreSeeAll, true)
            end
        end,
        v1
    )

    if universeId == nil then
        return nil
    end

    local createElement = React.createElement
    local v7 = {
        appPage = "DevStoreSeeAll",
        includeNavigationHeaderBar = true,
        configKey = u10,
        pageTimer = u44,
    }
    v7.navButtonType = if not FFlagSplitPaneDevStoreSeeAllSupportRegion then
        nil
    else
        if v4 == nil then nil else if not v4.isHostCloseVisible then nil else "none"
    v7.pageTitle = v2.pageTitle
    v7.refresh = v6
    v7.renderUtilities = if not FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint then
        nil
    else
        if not v3 then
            nil
        else
            function() -- Line: 114; upvalues: React (upval), PersonalizedRecommendationsHeaderMenu (upval)
                return React.createElement(PersonalizedRecommendationsHeaderMenu)
            end
    v7.contentTag = CompositionTags.ContentRegion.Body
    v7.layoutTag = CompositionTags.Layout.Detail

    return createElement(SduiPageEntryPoint, v7)
end)