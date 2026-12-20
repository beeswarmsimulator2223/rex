-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildHomeTabs.BuildHomeTabsView
-- Decompile time: 12.78 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local FFlagBuildExperienceFoundationTabs = require(BuildExperience.Flags.FFlagBuildExperienceFoundationTabs)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local FFlagSubTabSizeSmall = require(Parent.SharedFlags).FFlagSubTabSizeSmall
local BuildTabStrip = require(BuildExperience.Components.BuildTabStrip.BuildTabStrip)
local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)

require(script.Parent.useBuildHomeTabsViewModel)

local View = Foundation.View
local createNextOrder = ReactUtils.createNextOrder
local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB

local function isPageShown(a1, a2, a3) -- Line: 41; types: a1: number, a2: number, a3: boolean
    return a3 or (math.abs(a1 - a2)) < 1
end

local function renderInspirationPage(a1, a2)
    -- Line: 45
    -- upvalues: BUILD_HOME_TAB (val), React (val), View (val)
    -- types: a1: table
    local Inspiration = BUILD_HOME_TAB.Inspiration
    local u5 = a1.tabOrder[Inspiration]

    return React.createElement(
        View,
        {
            tag = "size-full",
            Position = a1.pageOffset:map(function(a1) -- Line: 49; upvalues: u5 (val); types: a1: number
                return UDim2.fromScale(u5 - a1, 0)
            end),
            testId = ("BuildHomeTabs.%*Page"):format(Inspiration),
        },
        {
            Content = React.createElement(
                View,
                {
                    tag = "size-full",
                    Visible = a1.pageOffset:map(function(a1_2)
                        -- Line: 56
                        -- upvalues: u5 (val), a1 (val), Inspiration (val)
                        -- types: a1_2: number
                        return a1.activeTab == Inspiration or (math.abs(u5 - a1_2)) < 1
                    end),
                    testId = ("BuildHomeTabs.%*Content"):format(Inspiration),
                },
                {Content = a2}
            ),
        }
    )
end

return function(a1)
    -- Line: 67
    -- upvalues: createNextOrder (val), React (val), View (val), FFlagBuildUpdatedSearchUXForGA (val)
    -- upvalues: FFlagBuildExperienceFoundationTabs (val), Foundation (val), FFlagSubTabSizeSmall (val)
    -- upvalues: BuildTabStrip (val), BUILD_HOME_TAB (val), FFlagBuildInspirationTab (val), renderInspirationPage (val)
    -- types: a1: table
    local Small, Tabs, createElement_2, createElement_3, createElement_4, v1, v2, v3, v4, v5, v6
    local tabOrder = a1.tabOrder
    local pageOffset = a1.pageOffset
    local v7 = createNextOrder()
    local createElement = React.createElement
    local v8 = {tag = "col fill size-full", testId = "BuildHomeTabs", LayoutOrder = a1.LayoutOrder}
    local v9 = {}

    if FFlagBuildUpdatedSearchUXForGA then
        createElement_2 = React.createElement
        v1 = {tag = "composition-layout-detail size-full-0 auto-y", LayoutOrder = v7()}
        v2 = {}
        createElement_3 = React.createElement
        v3 = {}

        if not FFlagBuildExperienceFoundationTabs then
            v4 = React.createElement(
                BuildTabStrip,
                {
                    testId = "BuildHomeTabs.Tabs",
                    activeTabId = a1.activeTab,
                    activeOffset = pageOffset,
                    onActivated = a1.onTabActivated,
                    tabs = a1.tabs,
                }
            )
        else
            createElement_4 = React.createElement
            Tabs = Foundation.Tabs
            v5 = {
                testId = "BuildHomeTabs.Tabs",
                activeTabId = a1.activeTab,
                onActivated = a1.onTabActivated,
                tabs = a1.tabs,
            }
            Small = if not FFlagSubTabSizeSmall then
                Foundation.Enums.InputSize.Medium
            else
                Foundation.Enums.InputSize.Small
            v5.size = Small
            v5.fillBehavior = a1.tabsFillBehavior
            v4 = createElement_4(Tabs, v5)
        end

        v3.Tabs = v4
        v2.TabsBody = createElement_3(
            View,
            {tag = "composition-content-body col size-full-0 auto-y"},
            v3
        )
        v6 = createElement_2(View, v1, v2)
    elseif not a1.showTabs then
        v6 = nil
    else
        createElement_2 = React.createElement
        v1 = {tag = "composition-layout-detail size-full-0 auto-y", LayoutOrder = v7()}
        v2 = {}
        createElement_3 = React.createElement
        v3 = {}

        if not FFlagBuildExperienceFoundationTabs then
            v4 = React.createElement(
                BuildTabStrip,
                {
                    testId = "BuildHomeTabs.Tabs",
                    activeTabId = a1.activeTab,
                    activeOffset = pageOffset,
                    onActivated = a1.onTabActivated,
                    tabs = a1.tabs,
                }
            )
        else
            createElement_4 = React.createElement
            Tabs = Foundation.Tabs
            v5 = {
                testId = "BuildHomeTabs.Tabs",
                activeTabId = a1.activeTab,
                onActivated = a1.onTabActivated,
                tabs = a1.tabs,
            }
            Small = if not FFlagSubTabSizeSmall then
                Foundation.Enums.InputSize.Medium
            else
                Foundation.Enums.InputSize.Small
            v5.size = Small
            v5.fillBehavior = a1.tabsFillBehavior
            v4 = createElement_4(Tabs, v5)
        end

        v3.Tabs = v4
        v2.TabsBody = createElement_3(
            View,
            {tag = "composition-content-body col size-full-0 auto-y"},
            v3
        )
        v6 = createElement_2(View, v1, v2)
    end

    v9.TabsLayout = v6
    local createElement_6 = React.createElement
    v1 = {tag = "fill size-full clip", testId = "BuildHomeTabs.Panes"}
    v1.LayoutOrder = v7()
    v2 = {}
    v2.GamesPage = React.createElement(
        View,
        {
            tag = "size-full",
            testId = "BuildHomeTabs.GamesPage",
            Position = pageOffset:map(function(a1)
                -- Line: 118
                -- upvalues: tabOrder (val), BUILD_HOME_TAB (upval)
                -- types: a1: number
                return UDim2.fromScale(tabOrder[BUILD_HOME_TAB.Games] - a1, 0)
            end),
        },
        {
            Content = React.createElement(
                View,
                {
                    tag = "size-full",
                    testId = "BuildHomeTabs.GamesContent",
                    Visible = pageOffset:map(function(a1_2)
                        -- Line: 125
                        -- upvalues: tabOrder (val), BUILD_HOME_TAB (upval), a1 (val)
                        -- types: a1_2: number
                        local v1 = tabOrder[BUILD_HOME_TAB.Games]
                        return a1.activeTab == BUILD_HOME_TAB.Games
                            or (math.abs(v1 - a1_2)) < 1
                    end),
                },
                {Content = a1.gamesContent}
            ),
        }
    )
    v2.PreviewsPage = React.createElement(
        View,
        {
            tag = "size-full",
            testId = "BuildHomeTabs.PreviewsPage",
            Position = pageOffset:map(function(a1)
                -- Line: 140
                -- upvalues: tabOrder (val), BUILD_HOME_TAB (upval)
                -- types: a1: number
                return UDim2.fromScale(tabOrder[BUILD_HOME_TAB.Previews] - a1, 0)
            end),
        },
        {
            Content = React.createElement(
                View,
                {
                    tag = "size-full",
                    testId = "BuildHomeTabs.PreviewsContent",
                    Visible = pageOffset:map(function(a1_2)
                        -- Line: 147
                        -- upvalues: tabOrder (val), BUILD_HOME_TAB (upval), a1 (val)
                        -- types: a1_2: number
                        local v1 = tabOrder[BUILD_HOME_TAB.Previews]
                        return a1.activeTab == BUILD_HOME_TAB.Previews
                            or (math.abs(v1 - a1_2)) < 1
                    end),
                },
                {Content = a1.previewsContent}
            ),
        }
    )
    v2.InspirationPage = if not FFlagBuildInspirationTab then
        nil
    else
        if not a1.inspirationContent then
            nil
        else
            if tabOrder[BUILD_HOME_TAB.Inspiration] == nil then
                nil
            else
                renderInspirationPage(a1, a1.inspirationContent)
    v9.Panes = createElement_6(View, v1, v2)

    return createElement(View, v8, v9)
end