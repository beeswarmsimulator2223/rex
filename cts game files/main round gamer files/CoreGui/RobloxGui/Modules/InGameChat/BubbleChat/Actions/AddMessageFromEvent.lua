-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Actions.AddMessageFromEvent
-- Decompile time: 1.27 ms

local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local ExpChat = require(CorePackages.Workspace.Packages.ExpChat)
local Types = require(script.Parent.Parent.Types)
local maybeAssert = require(script.Parent.Parent.Helpers.maybeAssert)
local AddMessageWithTimeout = require(script.Parent.AddMessageWithTimeout)

return function(a1)
    -- Line: 17
    -- upvalues: maybeAssert (val), Types (val), Players (val), ExpChat (val), AddMessageWithTimeout (val)
    maybeAssert(Types.IMessageData(a1))
    return function(a1_2)
        -- Line: 20
        -- upvalues: Players (upval), a1 (val), ExpChat (upval), AddMessageWithTimeout (upval)
        local success, err = pcall(function() -- Line: 21; upvalues: Players (upval), a1 (upval)
            return Players:GetPlayerByUserId(a1.SpeakerUserId)
        end)

        if success and err then
            local Character = err.Character

            if Character then
                local v1 = {
                    id = tostring(a1.ID),
                    userId = tostring(a1.SpeakerUserId),
                    name = a1.FromSpeaker,
                    text = a1.Message or "",
                    timestamp = a1.Time,
                    adornee = Character,
                }
                ExpChat.Events.LegacyBubbleCreated(v1)

                return a1_2:dispatch((AddMessageWithTimeout(v1)))
            end
        end
    end
end