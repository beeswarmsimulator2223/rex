-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Connect.isConnectUnibarEnabled
-- Decompile time: 0.86 ms

local CorePackages = game:GetService("CorePackages")
local isConnectDropdownEnabled = require(script.Parent.isConnectDropdownEnabled)
local GetFFlagIsSquadEnabled = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagIsSquadEnabled

return function() -- Line: 6; upvalues: isConnectDropdownEnabled (val), GetFFlagIsSquadEnabled (val)
    return isConnectDropdownEnabled() and GetFFlagIsSquadEnabled()
end