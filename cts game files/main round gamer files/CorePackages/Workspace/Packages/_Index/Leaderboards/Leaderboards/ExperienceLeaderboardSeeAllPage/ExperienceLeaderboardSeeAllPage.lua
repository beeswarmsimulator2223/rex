-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Leaderboards.Leaderboards.ExperienceLeaderboardSeeAllPage.ExperienceLeaderboardSeeAllPage
-- Decompile time: 3.73 ms

local Leaderboards = script:FindFirstAncestor("Leaderboards")
local Parent = Leaderboards.Parent

require(Parent.Navigation)

local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FFlagSplitPaneLeaderboardSeeAllSupportRegion = require(Parent.SharedFlags).FFlagSplitPaneLeaderboardSeeAllSupportRegion
local PaneHostContext = if not FFlagSplitPaneLeaderboardSeeAllSupportRegion then
    nil
else
    require(Parent.SplitPane).PaneHostContext
local fetchExperienceLeaderboardSeeAllPageIfNeeded = require(Leaderboards.ExperienceLeaderboardSeeAllPage.fetchExperienceLeaderboardSeeAllPageIfNeeded)
local getExperienceLeaderboardSeeAllPageKey = require(Leaderboards.ExperienceLeaderboardSeeAllPage.getExperienceLeaderboardSeeAllPageKey)

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 42; types: a1: table, a2: string
    return a1[a2] or a1.navigation and a1.navigation.getParam(a2)
end

return React.memo(function(a1)
    -- Line: 46
    -- upvalues: getExperienceLeaderboardSeeAllPageKey (val), usePageScopeRef (val), useLocalization (val)
    -- upvalues: FFlagSplitPaneLeaderboardSeeAllSupportRegion (val), React (val), PaneHostContext (val)
    -- upvalues: SduiLoadTimer (val), fetchExperienceLeaderboardSeeAllPageIfNeeded (val), SduiPageEntryPoint (val)
    -- upvalues: CompositionTags (val)
    -- types: a1: table
    local universeId = a1.universeId

    if not universeId then
        universeId = a1.navigation

        if universeId then
            universeId = a1.navigation.getParam("universeId")
        end
    end

    local initialTab = a1.initialTab

    if not initialTab then
        initialTab = a1.navigation

        if initialTab then
            initialTab = a1.navigation.getParam("initialTab")
        end
    end

    local v1 = getExperienceLeaderboardSeeAllPageKey(universeId)
    usePageScopeRef(v1)

    local v2 = useLocalization({pageTitle = "Feature.Leaderboards.Heading.Leaderboard"})
    local v3 = if not FFlagSplitPaneLeaderboardSeeAllSupportRegion then
        nil
    else
        React.useContext(PaneHostContext)
    local v4 = {v1}
    local u39 = React.useMemo(
        function() -- Line: 56; upvalues: a1 (val), SduiLoadTimer (upval)
            return a1.pageTimer or a1.navigation and a1.navigation.getParam("pageTimer")
                or SduiLoadTimer.createLoadTimer("ExperienceLeaderboardSeeAll")
        end,
        v4
    )
    local v5 = {universeId, initialTab, u39}

    React.useEffect(
        function()
            -- Line: 61
            -- upvalues: universeId (val), fetchExperienceLeaderboardSeeAllPageIfNeeded (upval), initialTab (val)
            -- upvalues: u39 (val)
            if universeId then
                fetchExperienceLeaderboardSeeAllPageIfNeeded(universeId, initialTab, u39)
            end
        end,
        v5
    )

    v5 = {universeId, initialTab}
    local v6 = React.useCallback(
        function()
            -- Line: 67
            -- upvalues: universeId (val), SduiLoadTimer (upval), fetchExperienceLeaderboardSeeAllPageIfNeeded (upval)
            -- upvalues: initialTab (val)
            if universeId then
                local ExperienceLeaderboardSeeAll = SduiLoadTimer.createLoadTimer("ExperienceLeaderboardSeeAll")
                ExperienceLeaderboardSeeAll.start("refresh")
                fetchExperienceLeaderboardSeeAllPageIfNeeded(universeId, initialTab, ExperienceLeaderboardSeeAll, true)
            end
        end,
        v5
    )

    if universeId == nil then
        return nil
    end

    local createElement = React.createElement
    local v7 = {
        appPage = "ExperienceLeaderboardSeeAll",
        includeNavigationHeaderBar = true,
        configKey = v1,
        pageTimer = u39,
    }
    v7.navButtonType = if not FFlagSplitPaneLeaderboardSeeAllSupportRegion then
        nil
    else
        if v3 == nil then nil else if not v3.isHostCloseVisible then nil else "none"
    v7.pageTitle = v2.pageTitle
    v7.refresh = v6
    v7.layoutTag = CompositionTags.Layout.Detail
    v7.contentTag = CompositionTags.ContentRegion.Body

    return createElement(SduiPageEntryPoint, v7)
end)