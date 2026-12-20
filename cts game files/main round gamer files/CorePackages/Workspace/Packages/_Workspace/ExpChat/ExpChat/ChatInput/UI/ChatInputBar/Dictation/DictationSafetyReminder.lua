-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationSafetyReminder
-- Decompile time: 0.99 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local dictationSafetyReminderSignal = require(Parent.InterventionShared.dictationSafetyReminderSignal)
local FFlagExpChatDictationGrafanaMetrics = require(ExpChat.Flags.FFlagExpChatDictationGrafanaMetrics)
local DictationAnalytics = require(script.Parent.DictationAnalytics)

return require(script.Parent.createDictationSafetyReminder)({
    onTriggered = function()
        -- Line: 14
        -- upvalues: DictationAnalytics (val), FFlagExpChatDictationGrafanaMetrics (val)
        -- upvalues: dictationSafetyReminderSignal (val)
        local fire = DictationAnalytics.fire
        local SafetyReminderTriggered = DictationAnalytics.Events.SafetyReminderTriggered
        local v1 = {}
        v1[DictationAnalytics.Properties.SttMode] = DictationAnalytics.Modes.Continuous

        fire(SafetyReminderTriggered, v1)

        if FFlagExpChatDictationGrafanaMetrics then
            DictationAnalytics.reportSafetyReminderCounter()
        end

        dictationSafetyReminderSignal:fire()
    end,
})