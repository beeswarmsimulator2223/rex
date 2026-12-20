-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.navigators.createSwitchNavigator
-- Decompile time: 0.63 ms

local Parent = script.Parent.Parent
local createNavigator = require(script.Parent.createNavigator)
local SwitchRouter = require(Parent.routers.SwitchRouter)
local SwitchView = require(Parent.views.SwitchView.SwitchView)

return function(a1, a2) -- Line: 7; upvalues: SwitchRouter (val), createNavigator (val), SwitchView (val)
    if a2 == nil then
        a2 = {}
    end

    return createNavigator(SwitchView, SwitchRouter(a1, a2), a2)
end