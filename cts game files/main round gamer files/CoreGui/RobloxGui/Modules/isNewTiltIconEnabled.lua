-- Script path: game:GetService("CoreGui").RobloxGui.Modules.isNewTiltIconEnabled
-- Decompile time: 0.84 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled

return function() -- Line: 7; upvalues: Enabled (val), isNewInGameMenuEnabled (val)
    return Enabled() and not isNewInGameMenuEnabled()
end