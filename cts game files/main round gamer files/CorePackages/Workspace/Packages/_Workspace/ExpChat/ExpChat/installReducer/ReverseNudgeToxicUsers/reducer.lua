-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ReverseNudgeToxicUsers.reducer
-- Decompile time: 1.56 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local AddReverseNudgeToxicUser = require(Actions.AddReverseNudgeToxicUser)
local RemoveReverseNudgeToxicUser = require(Actions.RemoveReverseNudgeToxicUser)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddReverseNudgeToxicUser.name] = function(a1, a2) -- Line: 16; upvalues: Dictionary (val); types: a1: table
    local join = Dictionary.join
    local v1 = {}
    v1[a2.toxicUserId] = a2.reverseNudgeType

    return join(a1, v1)
end

v1[RemoveReverseNudgeToxicUser.name] = function(a1, a2) -- Line: 20; upvalues: Dictionary (val); types: a1: table
    return Dictionary.removeKey(a1, a2.toxicUserId)
end

return createReducer(
    {},
    v1
)