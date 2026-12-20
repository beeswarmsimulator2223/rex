-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupSidebarPage.GroupSidebarPageView
-- Decompile time: 6.63 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AppBlox = require(Parent.AppBlox)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local FFlagSduiPageEntryUseSharedHooks = require(Parent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local getSidebarEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier)
local GroupOverviewPane = require(Groups.Components.GroupOverviewPane)
local GroupPageFrame = if not FFlagEnableGroupHeader then
    nil
else
    require(Groups.Components.GroupPageFrame)
local constants = require(Groups.Common.constants)
local GroupSidebarSkeleton = require(script.Parent.GroupSidebarSkeleton)
local GroupSidebarHeaderBar = require(script.Parent.GroupSidebarHeaderBar)

local function sidebarEntry(a1, a2, a3)
    -- Line: 44
    -- upvalues: React (val), SduiSharedUtilities (val), AppPage (val), FFlagSduiPageEntryUseSharedHooks (val)
    -- types: a1: table, a2: string?
    local createElement = React.createElement
    local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
    local v1 = {
        includeNavigationHeaderBar = false,
        disableRootPadding = true,
        appPage = AppPage.Groups,
        routeName = a1.routeName,
        configKey = a1.configKey,
    }
    v1.identifier = if a2 == nil then
        a2
    else
        if not FFlagSduiPageEntryUseSharedHooks then ("%*_%*"):format(a1.configKey, a2) else a2
    v1.pageTimer = a1.pageTimer
    v1.refresh = a1.refresh
    v1.loadingSlot = a3

    return createElement(SduiPageEntryPoint, v1)
end

local function communityPage(a1, a2)
    -- Line: 61
    -- upvalues: React (val), GroupPageFrame (val), constants (val), GroupOverviewPane (val)
    -- types: a1: table, a2: string
    local v1 = {}
    v1[a2] = (React.createElement(
        GroupPageFrame,
        {
            groupId = a2,
            locationTab = constants.OVERVIEW_LOCATION_TAB,
            enterFrom = a1.enterFrom,
        },
        {
            Content = React.createElement(
                GroupOverviewPane,
                {source = "communitySidebar", groupId = a2}
            ),
        }
    ))

    return React.createElement(React.Fragment, nil, v1)
end

return React.memo(function(a1)
    -- Line: 77
    -- upvalues: Foundation (val), React (val), Signals (val), getSidebarEntryIdentifier (val), SignalsReact (val)
    -- upvalues: GroupSidebarHeaderBar (val), sidebarEntry (val), GroupSidebarSkeleton (val)
    -- upvalues: FFlagEnableGroupHeader (val), communityPage (val), GroupOverviewPane (val), AppBlox (val)
    -- types: a1: table
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local showOverview = a1.showOverview
    local selectedId = a1.selectedId
    local useMemo = React.useMemo
    local v3 = {a1.configKey}
    local v4 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 81; upvalues: Signals (upval), getSidebarEntryIdentifier (upval), a1 (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 82
                    -- upvalues: getSidebarEntryIdentifier (upval), a1 (upval)
                    return getSidebarEntryIdentifier(a1.configKey, a1_2)
                end)
            end,
            v3
        ))
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {testId = "GroupSidebarPage.Sidebar", LayoutOrder = 1, tag = "col bg-surface-0"}
    local v6 = if not showOverview then
        UDim2.fromScale(1, 1)
    else
        UDim2.new(0, a1.sidebarWidth, 1, 0)
    v5.Size = v6
    v3 = createElement(
        View,
        v5,
        {
            Header = React.createElement(
                GroupSidebarHeaderBar,
                {
                    LayoutOrder = 1,
                    title = a1.title,
                    createLabel = a1.createLabel,
                    canCreate = a1.canCreate,
                    onBack = a1.onClose,
                    onCreate = a1.onCreate,
                    isCompactTouch = a1.isCompactTouch,
                }
            ),
            Content = React.createElement(
                Foundation.View,
                {tag = "fill size-full-0", LayoutOrder = 2},
                {
                    Entry = sidebarEntry(a1, v4, React.createElement(GroupSidebarSkeleton)),
                }
            ),
        }
    )

    if not showOverview then
        v1 = nil
    else
        v1 = React.createElement(
            Foundation.View,
            {LayoutOrder = 3, tag = "fill size-0-full clip", testId = "GroupSidebarPage.Overview"},
            {
                Content = if not selectedId or selectedId == "" then
                    nil
                else
                    if not FFlagEnableGroupHeader then
                        React.createElement(
                            GroupOverviewPane,
                            {source = "communitySidebar", groupId = selectedId}
                        )
                    else
                        communityPage(a1, selectedId),
            }
        )
    end

    return React.createElement(
        AppBlox.FullscreenPageWithSafeArea,
        {
            includeStatusBar = true,
            BackgroundColor3 = v2.Color.Surface.Surface_0.Color3,
            BackgroundTransparency = v2.Color.Surface.Surface_0.Transparency,
        },
        {
            Layout = React.createElement(
                Foundation.View,
                {tag = "size-full", testId = "GroupSidebarPage"},
                {
                    Content = if not showOverview then
                        v3
                    else
                        React.createElement(
                            Foundation.View,
                            {tag = "row size-full"},
                            {
                                Sidebar = v3,
                                Divider = React.createElement(
                                    Foundation.Divider,
                                    {
                                        LayoutOrder = 2,
                                        testId = "GroupSidebarPage.Divider",
                                        orientation = Foundation.Enums.Orientation.Vertical,
                                    }
                                ),
                                Overview = v1,
                            }
                        ),
                }
            ),
        }
    )
end)