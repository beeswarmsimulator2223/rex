-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.Players
-- Decompile time: 1.25 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions
local AddPlayer = require(Actions.AddPlayer)
local RemovePlayer = require(Actions.RemovePlayer)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddPlayer.name] = function(a1, a2) -- Line: 11; upvalues: Cryo (val)
    return Cryo.List.join(
        a1,
        {a2.player}
    )
end

v1[RemovePlayer.name] = function(a1, a2) -- Line: 15; upvalues: Cryo (val)
    return Cryo.List.filter(
        a1,
        function(a1) -- Line: 16; upvalues: a2 (val)
            return a1 ~= a2.player
        end
    )
end

return (createReducer(
    {},
    v1
))