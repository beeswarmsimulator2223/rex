-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Actions.AddMessageWithTimeout
-- Decompile time: 1.57 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")

require(CorePackages.Packages.Cryo)

local Types = require(script.Parent.Parent.Types)
local maybeAssert = require(script.Parent.Parent.Helpers.maybeAssert)
local AddMessage = require(script.Parent.AddMessage)
local RemoveMessage = require(script.Parent.RemoveMessage)
local getSettingsForMessage = require(script.Parent.Parent.Helpers.getSettingsForMessage)
local u49 = game:DefineFastInt("BubbleChatAddMessageRolloutPercent", 100)

return function(a1)
    -- Line: 13
    -- upvalues: maybeAssert (val), Types (val), AddMessage (val), getSettingsForMessage (val), RemoveMessage (val)
    -- upvalues: RbxAnalyticsService (val), u49 (val)
    maybeAssert(Types.IMessage(a1))
    return function(a1_2)
        -- Line: 16
        -- upvalues: AddMessage (upval), a1 (val), getSettingsForMessage (upval), RemoveMessage (upval)
        -- upvalues: RbxAnalyticsService (upval), u49 (upval)
        a1_2:dispatch((AddMessage(a1)))

        local v1 = getSettingsForMessage(a1_2:getState().chatSettings, a1)
        local v2 = a1_2:getState().userMessages[a1.userId]
        local messages = a1_2:getState().messages
        local v3 = #v2 - v1.MaxBubbles

        for i = 1, v3 do
            a1_2:dispatch((RemoveMessage(messages[v2[i]])))
        end

        RbxAnalyticsService:ReportCounter("RoactBubbleChat-MessagesSent")

        v3 = u49

        if math.random(1, 100) <= v3 then
            RbxAnalyticsService:SendEventDeferred(
                "client",
                "bubbleChatMetric",
                "messageAdded",
                {placeId = game.PlaceId, senderUserId = a1.userId}
            )
        end

        wait(v1.BubbleDuration)
        a1_2:dispatch((RemoveMessage(a1)))
    end
end