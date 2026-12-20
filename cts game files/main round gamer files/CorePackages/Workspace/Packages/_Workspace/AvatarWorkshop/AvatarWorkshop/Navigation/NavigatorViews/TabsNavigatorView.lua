-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.NavigatorViews.TabsNavigatorView
-- Decompile time: 3.04 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.Foundation)

local Localization = require(Parent.Localization)
local RoactNavigation = require(Parent.RoactNavigation)
local React = require(Parent.React)

require(AvatarWorkshop.Navigation.NavigationTypes)

local TabsLayout = require(AvatarWorkshop.Components.Layouts.TabsLayout)
local getActiveRoute = require(AvatarWorkshop.Navigation.getActiveRoute)
local ScreenTitles = require(AvatarWorkshop.Constants.ScreenTitles)
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 18
    -- upvalues: getActiveRoute (val), useLocalization (val), ScreenTitles (val), React (val), TabsLayout (val)
    -- upvalues: RoactNavigation (val)
    local v1 = getActiveRoute(a1.navigation)
    local routes = a1.navigation.state.routes
    local v2 = useLocalization(ScreenTitles)
    local v3 = {}

    for i, j in routes do
        table.insert(
            v3,
            {id = j.key, text = v2[j.routeName]}
        )
    end

    local useCallback = React.useCallback
    local v4 = {a1.navigation, routes}
    local v5 = useCallback(
        function(a1_2) -- Line: 28; upvalues: routes (val), a1 (val)
            for i, j in routes do
                if j.key == a1_2 then
                    a1.navigation.navigate(j.routeName)
                    return
                end
            end
        end,
        v4
    )
    local key = a1.navigation.state.key

    return React.createElement(
        TabsLayout,
        {
            tabs = v3,
            activeTabId = v1.key,
            onTabActivated = v5,
            testId = if not key then "--avatar-workshop-tabs" else ("--avatar-workshop-tabs-%*"):format(key),
        },
        {Content = React.createElement(RoactNavigation.RobloxSwitchView, a1)}
    )
end