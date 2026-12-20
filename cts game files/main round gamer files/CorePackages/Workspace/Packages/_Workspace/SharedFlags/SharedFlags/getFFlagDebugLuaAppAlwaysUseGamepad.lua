-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.getFFlagDebugLuaAppAlwaysUseGamepad
-- Decompile time: 7.55 ms

local RunService = game:GetService("RunService")
local Parent = (script:FindFirstAncestor("SharedFlags")).Parent
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface

game:DefineFastFlag("DebugLuaAppAlwaysUseGamepad", false)
game:DefineFastInt("DebugLuaAppForceGamepad", 0)

return function() -- Line: 12; upvalues: RunService (val), isTenFootInterface (val)
    return not (not game:GetFastFlag("DebugLuaAppAlwaysUseGamepad") or not RunService:IsStudio())
        and isTenFootInterface()
        or 0 < (game:GetFastInt("DebugLuaAppForceGamepad"))
end