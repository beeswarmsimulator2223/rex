-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.Players.byDisplayName
-- Decompile time: 2.17 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local List = require(Parent.llama).List
local Actions = ExpChatShared.Actions
local PlayerAdded = require(Actions.PlayerAdded)
local PlayerRemoved = require(Actions.PlayerRemoved)
local createReducer = Rodux.createReducer
local v1 = {}

v1[PlayerAdded.name] = function(a1, a2) -- Line: 16; upvalues: Dictionary (val), List (val); types: a1: table
    local v1 = string.lower(a2.displayName)
    local join = Dictionary.join
    local v2 = {}
    v2[v1] = (List.append(
        a1[v1] or {},
        a2.userId
    ))

    return join(a1, v2)
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 23; upvalues: Dictionary (val), List (val); types: a1: table
    return Dictionary.map(
        a1,
        function(a1) -- Line: 24; upvalues: List (upval), a2 (val)
            return List.removeValue(a1, a2.userId)
        end
    )
end

return createReducer(
    {},
    v1
)