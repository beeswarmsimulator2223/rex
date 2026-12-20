-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Navigation.GroupsNavigatorWithProviders
-- Decompile time: 7.70 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local GroupsPage = require(Groups.Components.GroupsPage)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local u21 = nil
local u22 = nil
local GroupsNavigator = if not FFlagEnableGroupOverviewPane then
    nil
else
    require(script.Parent.GroupsNavigator)
local GroupsRoutes = if not FFlagEnableGroupOverviewPane then
    nil
else
    require(script.Parent.GroupsRoutes)
local useIsCompactTouch = if not FFlagEnableGroupOverviewPane then
    nil
else
    require(Groups.Hooks.useIsCompactTouch)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local initializeGroupsAnalytics = require(Groups.Analytics.initializeGroupsAnalytics)
local GroupsAnalyticsContext = require(Groups.Analytics.GroupsAnalyticsContext)

local function GroupsWithContext(a1)
    -- Line: 27
    -- upvalues: useGroupsWrapperContext (val), FFlagEnableGroupSidebarSdui (val), u21 (ref), Groups (val), u22 (ref)
    -- upvalues: FFlagEnableGroupOverviewPane (val), useIsCompactTouch (val), React (val), GroupsRoutes (val)
    -- upvalues: initializeGroupsAnalytics (val), GroupsNavigator (val), GroupsPage (val), GroupsAnalyticsContext (val)
    local v1, v2
    local u2 = useGroupsWrapperContext()

    if FFlagEnableGroupSidebarSdui then
        u21 = u21 or require(Groups.Contexts.GroupSidebarProvider)
        u22 = u22 or require(Groups.Common.getGroupSduiPageConfig).isValidGroupId
    end

    if FFlagEnableGroupOverviewPane then
        local u21_2 = useIsCompactTouch()
        local u25 = React.useRef(nil)
        local useEffect = React.useEffect
        local v3 = {
            u2.groupId,
            u2.groupOverviewPaneSource,
            u2.expandedBranch,
            a1.navigation,
            u21_2,
        }

        useEffect(
            function() -- Line: 37; upvalues: u2 (val), u25 (val), a1 (val), u21_2 (val), GroupsRoutes (upval)
                if u2.groupId == nil then
                    u25.current = nil
                    return
                end

                if u2.expandedBranch then
                    return
                end

                if a1.navigation and u21_2 and u25.current ~= u2.groupId then
                    u25.current = u2.groupId
                    a1.navigation.navigate(
                        GroupsRoutes.GroupOverviewPane,
                        {groupId = u2.groupId, source = u2.groupOverviewPaneSource}
                    )
                end
            end,
            v3
        )
    end

    local useMemo = React.useMemo
    local v4 = {u2.userId}
    local v5 = useMemo(
        function() -- Line: 66; upvalues: initializeGroupsAnalytics (upval), u2 (val)
            local v1 = initializeGroupsAnalytics()
            v1.updateInfoForAllEvents({userId = u2.userId})

            return v1
        end,
        v4
    )

    if not FFlagEnableGroupSidebarSdui then
        v1 = nil
    else
        local useMemo_2 = React.useMemo
        local v6 = {u2.expandedBranch, u2.groupId}
        v1 = useMemo_2(
            function() -- Line: 78; upvalues: u22 (upval), u2 (val)
                if not u22(u2.groupId) then
                    return nil
                end

                local v1 = {[(("group:%*"):format(u2.groupId))] = true}

                if u2.expandedBranch == "posts" then
                    v1[(("forums:%*"):format(u2.groupId))] = true
                end

                return v1
            end,
            v6
        )
    end

    v4 = if not FFlagEnableGroupOverviewPane then
        {GroupsPage = React.createElement(GroupsPage, a1)}
    else
        {GroupsContent = React.createElement(GroupsNavigator, a1)}
    local createElement = React.createElement
    local Provider = GroupsAnalyticsContext.Provider

    if not FFlagEnableGroupSidebarSdui then
        v2 = v4
    else
        local createElement_2 = React.createElement
        local v7 = {
            resetKey = ("%*:%*:%*"):format(u2.userId, u2.groupId or "primary", u2.expandedBranch or ""),
            initialGroupId = if not u2.expandedBranch then u2.groupId else nil,
            initialExpanded = v1,
            revealGroupId = u2.groupId,
            enterFrom = u2.enterFrom,
        }
        v2 = createElement_2(u21, v7, v4)
    end

    return createElement(
        Provider,
        {value = v5},
        v2
    )
end

if not FFlagEnableGroupOverviewPane then
    return GroupsWithContext
end

local v1 = React.PureComponent:extend("GroupsNavigatorWithProviders")

function v1.render(a1) -- Line: 127; upvalues: React (val), GroupsWithContext (val)
    return React.createElement(GroupsWithContext, a1.props)
end

v1.router = GroupsNavigator.router

return v1