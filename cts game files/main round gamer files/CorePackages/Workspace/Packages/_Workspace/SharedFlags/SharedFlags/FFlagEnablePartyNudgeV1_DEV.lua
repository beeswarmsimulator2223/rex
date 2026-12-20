-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnablePartyNudgeV1_DEV
-- Decompile time: 1.11 ms

local GetFFlagIsSquadEnabled = require(script.Parent.GetFFlagIsSquadEnabled)
return game:DefineFastFlag("EnablePartyNudgeV1_DEV", false) and GetFFlagIsSquadEnabled()