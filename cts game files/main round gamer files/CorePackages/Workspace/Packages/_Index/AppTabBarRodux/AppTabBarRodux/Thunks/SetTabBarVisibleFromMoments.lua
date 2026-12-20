-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTabBarRodux.AppTabBarRodux.Thunks.SetTabBarVisibleFromMoments
-- Decompile time: 1.06 ms

local AppTabBarRodux = script:FindFirstAncestor("AppTabBarRodux")
local Parent = AppTabBarRodux.Parent
local ArgCheck = require(Parent.ArgCheck)
local SetTabBarVisible = require(AppTabBarRodux.Actions.SetTabBarVisible)

return function(a1) -- Line: 9; upvalues: ArgCheck (val), SetTabBarVisible (val)
    ArgCheck.isType(a1, "boolean", "SetTabBarVisibleFromMoments.isVisible")
    return function(a1_2) -- Line: 12; upvalues: a1 (val), SetTabBarVisible (upval)
        if a1_2:getState().TabBarVisible ~= a1 then
            a1_2:dispatch((SetTabBarVisible(a1)))
        end
    end
end