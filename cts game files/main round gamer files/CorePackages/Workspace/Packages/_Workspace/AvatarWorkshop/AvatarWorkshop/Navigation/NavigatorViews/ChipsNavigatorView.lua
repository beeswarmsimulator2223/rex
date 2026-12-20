-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.NavigatorViews.ChipsNavigatorView
-- Decompile time: 2.84 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Localization = require(Parent.Localization)
local RoactNavigation = require(Parent.RoactNavigation)
local React = require(Parent.React)

require(AvatarWorkshop.Navigation.NavigationTypes)

local ChipsLayout = require(AvatarWorkshop.Components.Layouts.ChipsLayout)
local getActiveRoute = require(AvatarWorkshop.Navigation.getActiveRoute)
local ScreenTitles = require(AvatarWorkshop.Constants.ScreenTitles)
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 17
    -- upvalues: getActiveRoute (val), useLocalization (val), ScreenTitles (val), React (val), ChipsLayout (val)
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

    return React.createElement(
        ChipsLayout,
        {
            chips = v3,
            activeChipId = v1.key,
            onChipActivated = React.useCallback(
                function(a1_2) -- Line: 27; upvalues: routes (val), a1 (val)
                    for i, j in routes do
                        if j.key == a1_2 then
                            a1.navigation.navigate(j.routeName)
                            return
                        end
                    end
                end,
                {a1.navigation, routes}
            ),
        },
        {Content = React.createElement(RoactNavigation.RobloxSwitchView, a1)}
    )
end