-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTabBarRodux.AppTabBarRodux.Thunks.SetTabBarVisibleFromChat
-- Decompile time: 1.25 ms

local AppTabBarRodux = script:FindFirstAncestor("AppTabBarRodux")
local Parent = AppTabBarRodux.Parent
local ArgCheck = require(Parent.ArgCheck)
local SetTabBarVisible = require(AppTabBarRodux.Actions.SetTabBarVisible)

return function(a1) -- Line: 7; upvalues: ArgCheck (val), SetTabBarVisible (val)
    ArgCheck.isType(a1, "boolean", "SetTabBarVisibleFromChat.isVisible")
    return function(a1_2) -- Line: 10; upvalues: a1 (val), SetTabBarVisible (upval)
        if a1_2:getState().TabBarVisible ~= a1 then
            a1_2:dispatch((SetTabBarVisible(a1)))
        end
    end
end