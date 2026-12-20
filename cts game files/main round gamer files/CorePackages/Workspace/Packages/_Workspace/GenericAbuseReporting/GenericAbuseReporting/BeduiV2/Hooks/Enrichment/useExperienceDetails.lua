-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.Enrichment.useExperienceDetails
-- Decompile time: 0.51 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local DataHydration = require(Parent.DataHydration)
local SignalsReact = require(Parent.SignalsReact)

return function(a1) -- Line: 9; upvalues: SignalsReact (val), DataHydration (val); types: a1: string
    return (SignalsReact.useSignalState(DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(a1).data))
end