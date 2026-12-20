-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupsPage.GroupsPage
-- Decompile time: 6.22 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local useEffectOnce = require(Parent.RoactUtils).Hooks.useEffectOnce
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local u22 = nil
local useIsCompactTouch = if not FFlagEnableGroupOverviewPane then
    nil
else
    require(Groups.Hooks.useIsCompactTouch)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local GroupOverviewPane = if not FFlagEnableGroupOverviewPane then
    nil
else
    require(Groups.Components.GroupOverviewPane)
local GroupsList = require(Groups.Components.GroupsList)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useGroupsListData = (require(Groups.Hooks)).useGroupsListData
local useGroupsAnalytics = require(Groups.Hooks.useGroupsAnalytics)
local EventNames = require(Groups.Analytics.EventNames)

return function(a1)
    -- Line: 37
    -- upvalues: FFlagEnableGroupSidebarSdui (val), u22 (ref), Groups (val), React (val), useGroupsWrapperContext (val)
    -- upvalues: useTokens (val), useGroupsListData (val), useGroupsAnalytics (val), FFlagEnableGroupOverviewPane (val)
    -- upvalues: useIsCompactTouch (val), useEffectOnce (val), EventNames (val), GroupsList (val), View (val)
    -- upvalues: GroupOverviewPane (val), FullscreenPageWithSafeArea (val)
    -- types: a1: table
    if FFlagEnableGroupSidebarSdui then
        u22 = u22 or require(Groups.Components.GroupSidebarPage)
        return React.createElement(u22)
    end

    local v1 = useGroupsWrapperContext()
    local v2 = useTokens()
    local v3 = useGroupsListData(v1.userId)
    local u21 = useGroupsAnalytics()
    local v4 = false

    if FFlagEnableGroupOverviewPane then
        v4 = useIsCompactTouch()
    end

    local v5 = not v3.isLoading and not v3.loadFailure
    useEffectOnce(
        function() -- Line: 52; upvalues: u21 (val), EventNames (upval)
            u21.fireAnalyticsEvent(EventNames.GroupsListPageExposure)
        end,
        v5
    )

    local v6 = React.createElement(
        GroupsList,
        {
            layoutOrder = 1,
            groupsList = v3.groupsList,
            canCreateGroup = v3.canCreateGroup,
            isLoading = v3.isLoading,
            loadFailure = v3.loadFailure,
        }
    )

    return React.createElement(
        FullscreenPageWithSafeArea,
        {
            includeStatusBar = true,
            BackgroundColor3 = v2.Color.Surface.Surface_0.Color3,
            BackgroundTransparency = v2.Color.Surface.Surface_0.Transparency,
        },
        {
            GroupsPageContent = if not FFlagEnableGroupOverviewPane or v4 then
                React.createElement(
                    View,
                    {
                        tag = "col size-full-full padding-x-xlarge padding-y-xxlarge",
                        testId = "GroupsPage.SinglePane",
                    },
                    {Content = v6}
                )
            else
                React.createElement(
                    View,
                    {testId = "GroupsPage.DesktopLayout", tag = "row size-full-full"},
                    {
                        Sidebar = React.createElement(
                            View,
                            {
                                LayoutOrder = 1,
                                tag = "col padding-xlarge",
                                testId = "GroupsPage.Sidebar",
                                Size = UDim2.new(0, 327, 1, 0),
                            },
                            {GroupsList = v6}
                        ),
                        Divider = React.createElement(
                            View,
                            {
                                LayoutOrder = 2,
                                testId = "GroupsPage.Divider",
                                Size = UDim2.new(0, 1, 1, 0),
                                backgroundStyle = v2.Color.Surface.Surface_300,
                            }
                        ),
                        MainPage = React.createElement(
                            View,
                            {
                                LayoutOrder = 3,
                                tag = "fill size-0-full clip",
                                testId = "GroupsPage.Overview",
                            },
                            {
                                GroupOverviewPane = React.createElement(
                                    GroupOverviewPane,
                                    {
                                        groupId = v1.groupId,
                                        source = v1.groupOverviewPaneSource,
                                    }
                                ),
                            }
                        ),
                    }
                ),
        }
    )
end