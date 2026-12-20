-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnablePrivatePartyAcceptInvite
-- Decompile time: 0.83 ms

local GetFFlagIsSquadEnabled = require(script.Parent.GetFFlagIsSquadEnabled)
return game:GetEngineFeature("PrivatePartyJoin")
    and GetFFlagIsSquadEnabled() and game:DefineFastFlag("EnablePrivatePartyAcceptInvite", false)