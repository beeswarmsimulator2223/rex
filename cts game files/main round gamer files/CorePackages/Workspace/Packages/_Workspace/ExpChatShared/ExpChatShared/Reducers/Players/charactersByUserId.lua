-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.Players.charactersByUserId
-- Decompile time: 1.51 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChatShared.Actions
local CharacterAdded = require(Actions.CharacterAdded)
local PlayerRemoved = require(Actions.PlayerRemoved)
local createReducer = Rodux.createReducer
local v1 = {}

v1[CharacterAdded.name] = function(a1, a2) -- Line: 15; upvalues: Dictionary (val); types: a1: table
    local join = Dictionary.join
    local v1 = {}
    v1[a2.userId] = a2.character

    return join(a1, v1)
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 21; upvalues: Dictionary (val); types: a1: table
    return Dictionary.removeKey(a1, a2.userId)
end

return createReducer(
    {},
    v1
)