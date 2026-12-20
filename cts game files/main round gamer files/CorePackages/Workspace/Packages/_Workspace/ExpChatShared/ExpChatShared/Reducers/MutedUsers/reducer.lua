-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.MutedUsers.reducer
-- Decompile time: 1.32 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local Set = require(Parent.llama).Set
local Actions = ExpChatShared.Actions
local UserMuted = require(Actions.UserMuted)
local UserUnmuted = require(Actions.UserUnmuted)
local createReducer = Rodux.createReducer
local v1 = {}

v1[UserMuted.name] = function(a1, a2) -- Line: 16; upvalues: Set (val); types: a1: table
    return Set.add(a1, a2.userId)
end

v1[UserUnmuted.name] = function(a1, a2) -- Line: 20; upvalues: Set (val); types: a1: table
    return Set.subtract(a1, a2.userId)
end

return createReducer(
    {},
    v1
)