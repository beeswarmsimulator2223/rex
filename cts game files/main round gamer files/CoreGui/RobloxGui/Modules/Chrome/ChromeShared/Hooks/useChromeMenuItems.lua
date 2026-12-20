-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useChromeMenuItems
-- Decompile time: 0.55 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local Service = require(ChromeShared.Service)

require(CorePackages.Workspace.Packages.Chrome)

local useObservableValue = require(ChromeShared.Hooks.useObservableValue)

return function() -- Line: 10; upvalues: useObservableValue (val), Service (val)
    return useObservableValue(Service:menuList()) or {}
end