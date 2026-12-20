-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.sendBubbleChatRenderedTelemetry
-- Decompile time: 1.77 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local TextChatService = game:GetService("TextChatService")

require(ExpChat.MessageEffects.MessageEffect)

local shouldSendHighFrequencyTelemetry = require(ExpChat.shouldSendHighFrequencyTelemetry)
local getFFlagExpChatUseUpdatedMessageRendered = require(ExpChat.Flags.getFFlagExpChatUseUpdatedMessageRendered)
local u25 = require(ExpChat.Flags.getFIntExpChatMessageRenderUserThrottlePermyriad)()
local EngineFeatureExpChatGlobalChatEngineTelemetryEnabled = require(ExpChat.Flags.EngineFeatureExpChatGlobalChatEngineTelemetryEnabled)
local EngineFeatureTextChatReportEmojiTelemetryEnabled = require(ExpChat.Flags.EngineFeatureTextChatReportEmojiTelemetryEnabled)

return function(a1, a2)
    -- Line: 15
    -- upvalues: getFFlagExpChatUseUpdatedMessageRendered (val), shouldSendHighFrequencyTelemetry (val), u25 (val)
    -- upvalues: EngineFeatureExpChatGlobalChatEngineTelemetryEnabled (val)
    -- upvalues: EngineFeatureTextChatReportEmojiTelemetryEnabled (val), TextChatService (val)
    -- types: a1: userdata, a2: table
    if getFFlagExpChatUseUpdatedMessageRendered() and shouldSendHighFrequencyTelemetry(u25) then
        if not EngineFeatureExpChatGlobalChatEngineTelemetryEnabled then
            TextChatService:SendExpChatMessageClientRendered(a1, "bubble_chat")
            return
        end

        if EngineFeatureTextChatReportEmojiTelemetryEnabled then
            TextChatService:SendExpChatMessageClientRendered(a1, "bubble_chat", -1, "", a2)
            return
        end

        TextChatService:SendExpChatMessageClientRendered(a1, "bubble_chat", -1)
    end
end