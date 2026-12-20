-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Connect.isConnectDropdownEnabled
-- Decompile time: 0.66 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GetFFlagEnableAppChatInExperience = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableAppChatInExperience
local GetShouldShowPlatformChatBasedOnPolicy = require(Chrome.Flags.GetShouldShowPlatformChatBasedOnPolicy)

return function()
    -- Line: 9
    -- upvalues: GetFFlagEnableAppChatInExperience (val), GetShouldShowPlatformChatBasedOnPolicy (val)
    return GetFFlagEnableAppChatInExperience() and GetShouldShowPlatformChatBasedOnPolicy()
end