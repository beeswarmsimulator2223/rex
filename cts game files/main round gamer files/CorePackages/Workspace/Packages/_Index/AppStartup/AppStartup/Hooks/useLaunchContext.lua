-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.Hooks.useLaunchContext
-- Decompile time: 0.73 ms

local AppStartup = script:FindFirstAncestor("AppStartup")
local Parent = AppStartup.Parent
local RoactUtils = require(Parent.RoactUtils)

require(AppStartup.Enums)

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

return function() -- Line: 7; upvalues: useSelector (val)
    return useSelector(function(a1) -- Line: 8
        return a1.LaunchContext
    end)
end