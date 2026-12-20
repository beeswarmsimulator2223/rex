-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Navigation.GroupsNavigator
-- Decompile time: 5.82 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local FFlagEnableCommunityVerificationModal = require(Parent.ProfilePlatform.FFlagEnableCommunityVerificationModal)
local constants = require(Groups.Common.constants)
local GroupOverviewPane = require(Groups.Components.GroupOverviewPane)
local u38 = nil
local GroupsPage = require(Groups.Components.GroupsPage)
local useGroupHeaderBackAction = require(Groups.Hooks.useGroupHeaderBackAction)
local GroupsRoutes = require(script.Parent.GroupsRoutes)
local useGroupOverviewRouteViewModel = require(script.Parent.useGroupOverviewRouteViewModel)
local getGroupsTransitionConfig = require(script.Parent.getGroupsTransitionConfig)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local v1 = {}
local v2 = {}
local GroupsPage_2 = GroupsRoutes.GroupsPage
local v3 = {
    screen = function(a1) -- Line: 35; upvalues: React (val), GroupsPage (val); types: a1: table
        return React.createElement(GroupsPage)
    end,
}
v2[GroupsPage_2] = v3
local v4 = {}
local GroupOverviewPane_2 = GroupsRoutes.GroupOverviewPane
v4[GroupOverviewPane_2] = {
    screen = if not FFlagEnableGroupHeader then
        function(a1) -- Line: 63; upvalues: React (val), GroupOverviewPane (val); types: a1: table
            return React.createElement(
                GroupOverviewPane,
                {navigation = a1.navigation}
            )
        end
    else
        function(a1)
            -- Line: 41
            -- upvalues: u38 (ref), Groups (val), useGroupOverviewRouteViewModel (val), React (val), constants (val)
            -- upvalues: GroupOverviewPane (val)
            -- types: a1: table
            u38 = u38 or require(Groups.Components.GroupPageFrame)
            local navigation = a1.navigation
            local v1 = navigation.getParam("groupId", nil)
            local v2 = navigation.getParam("source", nil)

            return React.createElement(
                u38,
                {
                    includeNavigationHeaderBar = true,
                    groupId = (useGroupOverviewRouteViewModel(v1)).groupId,
                    locationTab = constants.OVERVIEW_LOCATION_TAB,
                    enterFrom = v2,
                    onCloseActivated = navigation.goBack,
                },
                {
                    Pane = React.createElement(
                        GroupOverviewPane,
                        {groupId = v1, source = v2}
                    ),
                }
            )
        end,
    navigationOptions = {disableBackButton = false},
}
v1[1] = v2
v1[2] = v4

if FFlagEnableGroupHeader and FFlagEnableCommunityVerificationModal then
    v3 = {}
    v3[GroupsRoutes.CommunityVerificationModal] = {
        screen = function(a1)
            -- Line: 71
            -- upvalues: Navigation (val), useGroupHeaderBackAction (val), React (val), FocusRoot (val)
            -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), Parent (val)
            -- types: a1: table
            local navigation = a1.navigation
            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    ref = useGroupHeaderBackAction("CommunityVerificationModalBack", Navigation.useEarlyIsFocused(), navigation.goBack),
                },
                {
                    FocusRoot = React.createElement(
                        FocusRoot,
                        {
                            isAutoFocusRoot = true,
                            isIsolated = true,
                            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                        },
                        {
                            Alert = React.createElement(
                                require(Parent.ProfilePlatform.CommunityVerificationModal),
                                {disabledReason = navigation.getParam("disabledReason", nil)}
                            ),
                        }
                    ),
                }
            )
        end,
        navigationOptions = {overlayEnabled = true, transparent = true, overlayTransparency = 0.5, absorbInput = true},
    }

    table.insert(v1, v3)
end

return (RoactNavigation.createRobloxStackNavigator(
    v1,
    {
        keepVisitedScreensMounted = false,
        initialRouteName = GroupsRoutes.GroupsPage,
        backBehavior = RoactNavigation.BackBehavior.History,
        transitionConfig = if not FFlagEnableGroupSidebarSdui then nil else getGroupsTransitionConfig,
    }
))