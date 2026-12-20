-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildHomeTabs.useBuildHomeTabsViewModel
-- Decompile time: 8.71 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(Parent.DataHydration.CreatorAgentChat)

local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
local GetBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore)
local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)

require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useBuildHomeTabsPageLayout = require(script.Parent.useBuildHomeTabsPageLayout)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local useLocalization = Localization.Hooks.useLocalization
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

return function(a1)
    -- Line: 45
    -- upvalues: GetBuildHomeTabStore (val), FFlagBuildUpdatedSearchUXForGA (val), GetSearchQueryStore (val)
    -- upvalues: useLocalization (val), LocalizationStrings (val), FFlagBuildInspirationTab (val)
    -- upvalues: FFlagBuildExperienceUnreadService (val), React (val), BUILD_HOME_TAB (val)
    -- upvalues: StatusIndicatorVariant (val), FFlagBuildExperienceHomeTelemetry (val), sendBuildExperienceEvent (val)
    -- upvalues: useBuildHomeTabsPageLayout (val)
    -- types: a1: table
    local v1, v2
    local tabStore = a1.tabStore

    if not tabStore then
        tabStore = GetBuildHomeTabStore()
    end

    local v3 = tabStore.useTab()

    if not FFlagBuildUpdatedSearchUXForGA then
        local searchQueryStore = a1.searchQueryStore or GetSearchQueryStore()
        v1 = searchQueryStore.useIsSearchActive()
    else
        v1 = nil
    end

    local u29 = useLocalization({
        games = LocalizationStrings.BUILD_HOME_TAB_GAMES,
        previews = LocalizationStrings.BUILD_HOME_TAB_PREVIEWS,
        inspiration = if not FFlagBuildInspirationTab then nil else LocalizationStrings.BUILD_HOME_TAB_INSPIRATION,
    })
    local v4 = {
        u29.games,
        u29.previews,
        u29.inspiration or false,
        if not FFlagBuildExperienceUnreadService then nil else a1.unreadSummary or false,
    }
    local v5 = React.useMemo(
        function()
            -- Line: 64
            -- upvalues: BUILD_HOME_TAB (upval), u29 (val), FFlagBuildExperienceUnreadService (upval), a1 (val)
            -- upvalues: StatusIndicatorVariant (upval), FFlagBuildInspirationTab (upval)
            local v1 = {
                {id = BUILD_HOME_TAB.Games, text = u29.games},
                {id = BUILD_HOME_TAB.Previews, text = u29.previews},
            }

            if FFlagBuildExperienceUnreadService and a1.unreadSummary ~= nil then
                if a1.unreadSummary.hasUnreadGames then
                    v1[1].indicator = {variant = StatusIndicatorVariant.Emphasis}
                end

                if a1.unreadSummary.hasUnreadPlaytests then
                    v1[2].indicator = {variant = StatusIndicatorVariant.Emphasis}
                end
            end

            if FFlagBuildInspirationTab then
                table.insert(
                    v1,
                    {id = BUILD_HOME_TAB.Inspiration, text = u29.inspiration}
                )
            end

            return v1
        end,
        v4
    )
    local v6 = {tabStore}
    local v7 = React.useCallback(
        function(a1)
            -- Line: 84
            -- upvalues: BUILD_HOME_TAB (upval), FFlagBuildInspirationTab (upval)
            -- upvalues: FFlagBuildExperienceHomeTelemetry (upval), sendBuildExperienceEvent (upval), tabStore (val)
            if a1 ~= BUILD_HOME_TAB.Games
                and a1 ~= BUILD_HOME_TAB.Previews
                and a1 ~= BUILD_HOME_TAB.Inspiration then
                return
            end

            if a1 == BUILD_HOME_TAB.Inspiration and not FFlagBuildInspirationTab then
                return
            end

            if FFlagBuildExperienceHomeTelemetry then
                sendBuildExperienceEvent(
                    "TAB_CLICK",
                    {},
                    {context = "build_home", tab = tostring(a1)}
                )
            end

            tabStore.setTab(a1)
        end,
        v6
    )
    local Games = if FFlagBuildUpdatedSearchUXForGA then
        v3
    else
        if not (if not FFlagBuildUpdatedSearchUXForGA then not v1 else nil) then
            BUILD_HOME_TAB.Games
        else
            v3
    local v8 = useBuildHomeTabsPageLayout({
        tabs = v5,
        activeTab = Games,
        showTabs = if not FFlagBuildUpdatedSearchUXForGA then v2 else nil,
    })

    if FFlagBuildExperienceHomeTelemetry then
        local u104

        if not FFlagBuildUpdatedSearchUXForGA then
            u104 = v2

            if u104 then
                u104 = a1.isFocused ~= false
            end
        else
            u104 = a1.isFocused ~= false
        end

        local v9 = {Games, u104}
        React.useEffect(
            function() -- Line: 123; upvalues: u104 (val), Games (val), sendBuildExperienceEvent (upval)
                if not u104 then
                    return
                end

                sendBuildExperienceEvent(
                    "TAB_IMPRESSION",
                    {},
                    {context = "build_home", tab = Games}
                )
            end,
            v9
        )
    end

    return {
        showTabs = if not FFlagBuildUpdatedSearchUXForGA then v2 else nil,
        activeTab = Games,
        tabs = v5,
        onTabActivated = v7,
        pageOffset = v8.pageOffset,
        tabOrder = v8.tabOrder,
    }
end