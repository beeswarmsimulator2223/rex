-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PioneerUtils.PioneerUtils.isPioneerLaunch
-- Decompile time: 0.96 ms

local Parent = (script:FindFirstAncestor("PioneerUtils")).Parent
local FFlagDebugEnablePioneerUX = require(Parent.SharedFlags).FFlagDebugEnablePioneerUX
local PioneerInfo = require(script.Parent.PioneerInfo)
local u20 = game:DefineFastFlag("EnablePioneerUX", false)

return function() -- Line: 13; upvalues: FFlagDebugEnablePioneerUX (val), u20 (val), PioneerInfo (val)
    return FFlagDebugEnablePioneerUX or u20 and PioneerInfo.isPioneerApp()
end