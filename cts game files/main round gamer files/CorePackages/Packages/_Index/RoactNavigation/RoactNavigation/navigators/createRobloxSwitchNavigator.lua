-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.navigators.createRobloxSwitchNavigator
-- Decompile time: 0.63 ms

local Parent = script.Parent.Parent
local createNavigator = require(script.Parent.createNavigator)
local SwitchRouter = require(Parent.routers.SwitchRouter)
local RobloxSwitchView = require(Parent.views.RobloxSwitchView)

return function(a1, a2) -- Line: 21; upvalues: SwitchRouter (val), createNavigator (val), RobloxSwitchView (val)
    return createNavigator(
        RobloxSwitchView,
        SwitchRouter(a1, a2),
        a2 or {}
    )
end