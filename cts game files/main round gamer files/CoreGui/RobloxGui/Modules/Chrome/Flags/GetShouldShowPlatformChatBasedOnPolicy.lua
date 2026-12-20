-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Flags.GetShouldShowPlatformChatBasedOnPolicy
-- Decompile time: 0.61 ms

local CorePackages = game:GetService("CorePackages")
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)

return function() -- Line: 5; upvalues: UniversalAppPolicy (val)
    return (UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTab())
end