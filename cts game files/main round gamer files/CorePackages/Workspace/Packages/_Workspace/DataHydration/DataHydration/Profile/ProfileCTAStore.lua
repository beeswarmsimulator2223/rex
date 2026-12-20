-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Profile.ProfileCTAStore
-- Decompile time: 0.91 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Signals = require(Parent.Signals)
local createProfileCTAStore = require(script.Parent.createProfileCTAStore)
local u26 = if not require(Parent.SharedFlags).FFlagJoinabilityCTARefactor then
    Signals.createComputed(createProfileCTAStore)
else
    Signals.createComputed(function() -- Line: 15; upvalues: createProfileCTAStore (val)
        return createProfileCTAStore()
    end)

return {
    get = function() -- Line: 25; upvalues: u26 (ref)
        return u26(false)
    end,
}