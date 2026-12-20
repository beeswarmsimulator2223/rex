-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatIntervention.ChatIntervention.Reducers.ChatInterventionReducer
-- Decompile time: 2.24 ms

local ChatIntervention = script:FindFirstAncestor("ChatIntervention")
local Parent = ChatIntervention.Parent
local Rodux = require(Parent.Rodux)
local Actions = ChatIntervention.Actions
local Dictionary = require(Parent.llama).Dictionary
local UpdateShowChatFeedbackModalAction = require(Actions.UpdateShowChatFeedbackModalAction)
local UpdateShowChatFeedbackPillAction = require(Actions.UpdateShowChatFeedbackPillAction)
local UpdateShowChatNudgeModalAction = require(Actions.UpdateShowChatNudgeModalAction)
local UpdateShowChatTimeoutModalAction = require(Actions.UpdateShowChatTimeoutModalAction)
local createReducer = Rodux.createReducer
local v1 = {}

v1[UpdateShowChatFeedbackModalAction.name] = function(a1, a2)
    -- Line: 35
    -- upvalues: Dictionary (val)
    -- types: a1: table
    return Dictionary.set(a1, "isShowChatFeedbackModal", a2.isShow)
end

v1[UpdateShowChatFeedbackPillAction.name] = function(a1, a2)
    -- Line: 39
    -- upvalues: Dictionary (val)
    -- types: a1: table
    return Dictionary.set(a1, "isShowChatFeedbackPill", a2.isShow)
end

v1[UpdateShowChatNudgeModalAction.name] = function(a1, a2) -- Line: 31; upvalues: Dictionary (val); types: a1: table
    return Dictionary.set(a1, "isShowChatNudgeModal", a2.isShow)
end

v1[UpdateShowChatTimeoutModalAction.name] = function(a1, a2)
    -- Line: 27
    -- upvalues: Dictionary (val)
    -- types: a1: table
    return Dictionary.set(a1, "isShowChatTimeoutModal", a2.isShow)
end

return createReducer(
    {
        isShowChatFeedbackModal = false,
        isShowChatFeedbackPill = false,
        isShowChatNudgeModal = false,
        isShowChatTimeoutModal = false,
    },
    v1
)