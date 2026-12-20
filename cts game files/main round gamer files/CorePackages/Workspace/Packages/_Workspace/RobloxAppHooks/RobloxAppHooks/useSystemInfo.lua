-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useSystemInfo
-- Decompile time: 0.90 ms

local RobloxAppHooks = script:FindFirstAncestor("RobloxAppHooks")
local Parent = RobloxAppHooks.Parent
local AppSystemInfo = require(Parent.RoactServiceTags).AppSystemInfo
local useRoactService = require(RobloxAppHooks.useRoactService)

return function() -- Line: 6; upvalues: useRoactService (val), AppSystemInfo (val)
    return useRoactService(AppSystemInfo)
end