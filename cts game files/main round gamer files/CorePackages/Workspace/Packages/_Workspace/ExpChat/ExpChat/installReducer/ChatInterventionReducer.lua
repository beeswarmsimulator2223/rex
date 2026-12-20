-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatInterventionReducer
-- Decompile time: 1.28 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = (require(Parent.llama)).Dictionary
local Actions = ExpChat.Actions
local ChatTimeoutUpdated = require(Actions.ChatTimeoutUpdated)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ChatTimeoutUpdated.name] = function(a1, a2) -- Line: 24; upvalues: Dictionary (val); types: a1: table
    return Dictionary.join(
        a1,
        {timeoutData = {endTimestamp = a2.endTimestamp, isEnforced = a2.isEnforced}}
    )
end

return createReducer(
    {timeoutData = {endTimestamp = 0, isEnforced = false}},
    v1
)