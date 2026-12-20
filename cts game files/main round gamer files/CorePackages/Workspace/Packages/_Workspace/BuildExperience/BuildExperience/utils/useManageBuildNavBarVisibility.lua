-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useManageBuildNavBarVisibility
-- Decompile time: 2.28 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local AppNavBar = require(Parent.AppNavBar)
local AppTabBarRodux = require(Parent.AppTabBarRodux)
local useStore = (require(Parent.RoactUtils)).Hooks.RoactRodux.useStore
local SetTabBarVisible = AppTabBarRodux.Actions.SetTabBarVisible

return function(a1, a2)
    -- Line: 16
    -- upvalues: useStore (val), Navigation (val), AppNavBar (val), React (val), SetTabBarVisible (val)
    -- types: a2: string
    local u3 = useStore()
    local u6 = Navigation.useNavigationFocus()
    local state = a1.state
    local u20 = true

    if AppNavBar.useNavBarPlacement() == AppNavBar.Placement.Bottom then
        u20 = state.routes[state.index].routeName == a2
    end

    local v1 = {u3, u6, u20}
    React.useEffect(
        function() -- Line: 23; upvalues: u6 (val), u3 (val), u20 (val), AppNavBar (upval), SetTabBarVisible (upval)
            if u6 and u3:getState().TabBarVisible ~= u20 then
                AppNavBar.AppNavTelemetry.logVisibilityStart(u20)
                u3:dispatch((SetTabBarVisible(u20)))
            end
        end,
        v1
    )
end