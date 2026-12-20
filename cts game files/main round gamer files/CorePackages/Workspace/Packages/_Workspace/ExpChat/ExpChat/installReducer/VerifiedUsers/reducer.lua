-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.VerifiedUsers.reducer
-- Decompile time: 2.00 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = require(Parent.ExpChatShared).Actions
local PlayerAdded = Actions.PlayerAdded
local PlayerRemoved = Actions.PlayerRemoved
local createReducer = Rodux.createReducer
local v1 = {}

v1[PlayerAdded.name] = function(a1, a2) -- Line: 16; upvalues: Dictionary (val); types: a1: table
    if not a2.hasVerifiedBadge then
        return a1
    end

    local join = Dictionary.join
    local v1 = {}
    v1[a2.userId] = a2.hasVerifiedBadge

    return join(a1, v1)
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 25; upvalues: Dictionary (val); types: a1: table
    if a1[a2.userId] == nil then
        return a1
    end

    return Dictionary.removeKey(a1, a2.userId)
end

return createReducer(
    {},
    v1
)