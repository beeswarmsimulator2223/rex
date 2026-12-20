-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.navigators.createRobloxStackNavigator
-- Decompile time: 0.52 ms

local Parent = script.Parent.Parent
local createNavigator = require(script.Parent.createNavigator)
local StackRouter = require(Parent.routers.StackRouter)
local StackView = require(Parent.views.RobloxStackView.StackView)

return function(a1, a2) -- Line: 6; upvalues: StackRouter (val), createNavigator (val), StackView (val)
    return createNavigator(
        StackView,
        StackRouter(a1, a2),
        a2 or {}
    )
end