-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.Players.byUsername
-- Decompile time: 1.72 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChatShared.Actions
local PlayerAdded = require(Actions.PlayerAdded)
local PlayerRemoved = require(Actions.PlayerRemoved)
local createReducer = Rodux.createReducer
local v1 = {}

v1[PlayerAdded.name] = function(a1, a2) -- Line: 15; upvalues: Dictionary (val); types: a1: table
    local v1 = string.lower(a2.username)
    local join = Dictionary.join
    local v2 = {}
    v2[v1] = a2.userId

    return join(a1, v2)
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 22; upvalues: Dictionary (val); types: a1: table
    return Dictionary.filter(
        a1,
        function(a1) -- Line: 23; upvalues: a2 (val)
            return a1 ~= a2.userId
        end
    )
end

return createReducer(
    {},
    v1
)