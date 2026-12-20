-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Service
-- Decompile time: 0.55 ms

local CorePackages = game:GetService("CorePackages")
local Chrome = script:FindFirstAncestor("Chrome")

assert((require(CorePackages.Workspace.Packages.Chrome)).Enabled(), "Chrome.Service should not be initialized when Chrome is not enabled")

return (require(Chrome.ChromeShared.Service))