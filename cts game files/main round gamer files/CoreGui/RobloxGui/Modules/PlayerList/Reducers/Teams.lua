-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.Teams
-- Decompile time: 1.56 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions
local AddTeam = require(Actions.AddTeam)
local RemoveTeam = require(Actions.RemoveTeam)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddTeam.name] = function(a1, a2) -- Line: 11; upvalues: Cryo (val)
    return Cryo.List.join(
        a1,
        {a2.team}
    )
end

v1[RemoveTeam.name] = function(a1, a2) -- Line: 15; upvalues: Cryo (val)
    return Cryo.List.filter(
        a1,
        function(a1) -- Line: 16; upvalues: a2 (val)
            return a1 ~= a2.team
        end
    )
end

return (createReducer(
    {},
    v1
))