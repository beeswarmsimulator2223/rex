-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.SurveyEventPublisher
-- Decompile time: 1.04 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)
local WebViewEventType = require(Parent_2.Enums.WebViewEventType)
local u14 = {}
u14.mid = MessageBus.getMessageId("Game", "openSurvey")
u14.validateParams = t.strictInterface({eventType = t.valueOf(WebViewEventType), customProps = t.optional(t.table)})

return {
    publishSurveyEvent = function(a1) -- Line: 30; upvalues: MessageBus (val), u14 (val)
        MessageBus.publish(
            u14,
            {eventType = a1}
        )
    end,
    OPEN_SURVEY_EVENT_DESCRIPTOR = u14,
}