-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.MessageCreatorModules.SetCoreMessage
-- Decompile time: 1.92 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local Util = require(script.Parent:WaitForChild("Util"))

function CreateSetCoreMessageLabel(a1, a2) -- Line: 11; upvalues: ChatSettings (val), Util (val)
    local Message = a1.Message
    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local Color = ExtraData.Color or ChatSettings.DefaultMessageColor
    local u34, u35 = Util:CreateBaseMessage(Message, Font, TextSize, Color)
    local v1, v2, v3 = Util:CreateFadeFunctions({
        [u35] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    })
    local v4 = {
        [Util.KEY_BASE_FRAME] = u34,
        [Util.KEY_BASE_MESSAGE] = u35,
        [Util.KEY_UPDATE_TEXT_FUNC] = nil,
    }

    v4[Util.KEY_GET_HEIGHT] = function(a1) -- Line: 20; upvalues: Util (upval), u35 (val), u34 (val)
        return Util:GetMessageHeight(u35, u34, a1)
    end

    v4[Util.KEY_FADE_IN] = v1
    v4[Util.KEY_FADE_OUT] = v2
    v4[Util.KEY_UPDATE_ANIMATION] = v3

    return v4
end

local v1 = {}
v1[Util.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeSetCore
v1[Util.KEY_CREATOR_FUNCTION] = CreateSetCoreMessageLabel

return v1