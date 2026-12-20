-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.Players.byUserId
-- Decompile time: 1.54 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChatShared.Actions
local PlayerAdded = require(Actions.PlayerAdded)
local PlayerRemoved = require(Actions.PlayerRemoved)
local createReducer = Rodux.createReducer
local v1 = {}

v1[PlayerAdded.name] = function(a1, a2) -- Line: 19; upvalues: Dictionary (val); types: a1: table
    local join = Dictionary.join
    local v1 = {}
    v1[a2.userId] = {userId = a2.userId, username = a2.username, displayName = a2.displayName}

    return join(a1, v1)
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 29; upvalues: Dictionary (val); types: a1: table
    return Dictionary.removeKey(a1, a2.userId)
end

return createReducer(
    {},
    v1
)