-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTabBarRodux.AppTabBarRodux.Reducers.TabBarVisible
-- Decompile time: 0.48 ms

local AppTabBarRodux = script:FindFirstAncestor("AppTabBarRodux")
local SetTabBarVisible = require(AppTabBarRodux.Actions.SetTabBarVisible)

return function(a1, a2) -- Line: 6; upvalues: SetTabBarVisible (val); types: a1: boolean?
    if a1 == nil then
        a1 = false
    end

    if a2.type == SetTabBarVisible.name then
        a1 = a2.isVisible
    end

    return a1
end