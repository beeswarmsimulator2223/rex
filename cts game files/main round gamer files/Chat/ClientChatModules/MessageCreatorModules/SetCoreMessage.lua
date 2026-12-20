-- Script path: game:GetService("Chat").ClientChatModules.MessageCreatorModules.SetCoreMessage
-- Decompile time: 2.42 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local u23 = require(script.Parent:WaitForChild("Util"))

function CreateSetCoreMessageLabel(a1, a2) -- Line: 6; upvalues: ChatSettings (val), u23 (val)
    local Message = a1.Message
    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local Color = ExtraData.Color or ChatSettings.DefaultMessageColor
    local u34, u35 = u23:CreateBaseMessage(Message, Font, TextSize, Color)
    local v1, v2, v3 = u23:CreateFadeFunctions({
        [u35] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    })
    local v4 = {
        [u23.KEY_BASE_FRAME] = u34,
        [u23.KEY_BASE_MESSAGE] = u35,
        [u23.KEY_UPDATE_TEXT_FUNC] = nil,
    }

    v4[u23.KEY_GET_HEIGHT] = function(a1) -- Line: 15; upvalues: u23 (upval), u35 (val), u34 (val)
        return u23:GetMessageHeight(u35, u34, a1)
    end

    v4[u23.KEY_FADE_IN] = v1
    v4[u23.KEY_FADE_OUT] = v2
    v4[u23.KEY_UPDATE_ANIMATION] = v3

    return v4
end

local v1 = {}
v1[u23.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeSetCore
v1[u23.KEY_CREATOR_FUNCTION] = CreateSetCoreMessageLabel

return v1