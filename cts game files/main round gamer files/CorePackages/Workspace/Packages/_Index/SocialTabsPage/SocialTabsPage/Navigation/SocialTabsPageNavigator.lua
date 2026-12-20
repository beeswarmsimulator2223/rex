-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Navigation.SocialTabsPageNavigator
-- Decompile time: 3.00 ms

local SocialTabsPage_2 = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage_2.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useNavigationProps = require(Parent.RobloxAppNavigation).useNavigationProps
local SocialTabsPage = require(SocialTabsPage_2.Components.SocialTabsPage)
local SocialTabsPageRouter = require(script.Parent.SocialTabsPageRouter)
local useProfileDockedPanelWidth = require(Parent.ProfilePlatformCommon).Hooks.useProfileDockedPanelWidth
local useIsProfileSplitDetail = require(Parent.ProfilePlatformCommon).Hooks.useIsProfileSplitDetail
local useStatusBarHeight = require(Parent.RobloxAppHooks).useStatusBarHeight
local FFlagSocialTabsPageSplitPaneLayout = require(Parent.SharedFlags).FFlagSocialTabsPageSplitPaneLayout
local u48 = RoactNavigation.createRobloxSwitchNavigator(
    SocialTabsPageRouter,
    {
        resetOnBlur = false,
        keepVisitedScreensMounted = true,
        backBehavior = RoactNavigation.BackBehavior.None,
    }
)

local function SocialTabsPageNavigatorComponent(a1)
    -- Line: 26
    -- upvalues: useNavigationProps (val), useProfileDockedPanelWidth (val), FFlagSocialTabsPageSplitPaneLayout (val)
    -- upvalues: useIsProfileSplitDetail (val), useStatusBarHeight (val), React (val), u48 (val), SocialTabsPage (val)
    -- types: a1: table
    local navigation = a1.navigation
    local v1 = useNavigationProps(function(a1, a2) -- Line: 29
        return {
            profileId = a2.profileId,
            title = a2.title,
            initialTabId = a2.initialTabId,
            tabConfig = a2.tabConfig,
            dockToProfilePanel = a2.dockToProfilePanel,
        }
    end)
    local v2 = useProfileDockedPanelWidth(v1.dockToProfilePanel)
    local v3 = if not FFlagSocialTabsPageSplitPaneLayout then false else useIsProfileSplitDetail()
    local v4 = if not FFlagSocialTabsPageSplitPaneLayout then 0 else useStatusBarHeight()
    local v5 = {navigation}
    local v6 = React.useCallback(
        function() -- Line: 43; upvalues: React (upval), u48 (upval), navigation (val)
            return React.createElement(
                u48,
                {navigation = navigation}
            )
        end,
        v5
    )
    local createElement = React.createElement
    local v7 = {
        renderNavigator = v6,
        tabConfig = v1.tabConfig,
        profileId = v1.profileId,
        title = v1.title,
        initialTabId = v1.initialTabId,
        pageWidth = v2,
    }
    v7.fillContainer = if not FFlagSocialTabsPageSplitPaneLayout then nil else if not v3 then nil else true
    v7.topInset = if not FFlagSocialTabsPageSplitPaneLayout then nil else if not v3 then nil else v4
    v7.hideBackButton = if not FFlagSocialTabsPageSplitPaneLayout then nil else if not v3 then nil else true

    return createElement(SocialTabsPage, v7)
end

local v1 = React.PureComponent:extend("SocialTabsPageNavigatorClassWrapper")

function v1.render(a1) -- Line: 64; upvalues: React (val), SocialTabsPageNavigatorComponent (val)
    return React.createElement(SocialTabsPageNavigatorComponent, a1.props)
end

v1.router = u48.router

return v1