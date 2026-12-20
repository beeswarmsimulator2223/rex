-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagIsSquadEnabled
-- Decompile time: 1.47 ms

local u5 = game:DefineFastFlag("LuaAppEnableSquadPage4", false)
local u11 = game:DefineFastFlag("ForceEnableSquad", false)
local u17 = game:DefineFastFlag("SquadEnabled", false)

return function() -- Line: 5; upvalues: u17 (val), u5 (val), u11 (val)
    return u17 or u5 and u11
end