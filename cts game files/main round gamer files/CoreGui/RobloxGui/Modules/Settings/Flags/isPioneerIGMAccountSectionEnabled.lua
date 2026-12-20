-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.isPioneerIGMAccountSectionEnabled
-- Decompile time: 0.62 ms

local CorePackages = game:GetService("CorePackages")
local FFlagEnablePioneerIGMAccountSection = require(script.Parent.FFlagEnablePioneerIGMAccountSection)
local isPioneerLaunch = (require(CorePackages.Workspace.Packages.PioneerUtils)).isPioneerLaunch

return function(a1)
    -- Line: 6
    -- upvalues: FFlagEnablePioneerIGMAccountSection (val), isPioneerLaunch (val)
    -- types: a1: function?
    return FFlagEnablePioneerIGMAccountSection and (a1 or isPioneerLaunch)()
end