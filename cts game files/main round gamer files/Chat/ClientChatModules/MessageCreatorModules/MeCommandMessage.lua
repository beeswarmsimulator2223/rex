-- Script path: game:GetService("Chat").ClientChatModules.MessageCreatorModules.MeCommandMessage
-- Decompile time: 4.29 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local u23 = require(script.Parent:WaitForChild("Util"))

function CreateMeCommandMessageLabel(a1, a2) -- Line: 6; upvalues: ChatSettings (val), u23 (val)
    local Message = a1.Message
    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or Enum.Font.SourceSansItalic
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local v1 = Color3.new(1, 1, 1)
    local v2 = ExtraData.ChannelColor or v1
    local u62 = 0
    local u31, u32 = u23:CreateBaseMessage("", Font, TextSize, v1)
    v1 = nil

    if a2 ~= a1.OriginalChannel then
        local v3 = string.format("{%s}", a1.OriginalChannel)
        v1 = u23:AddChannelButtonToBaseMessage(u32, v2, v3, a1.OriginalChannel)
        u62 = u23:GetNumberOfSpaces(v3, Font, TextSize) + 1
    end

    local function UpdateTextFunction(a1_2) -- Line: 24; upvalues: a1 (val), u32 (val), u62 (ref)
        if a1.IsFiltered then
            u32.Text = (string.rep(" ", u62))
                .. a1_2.FromSpeaker .. " " .. string.sub(a1_2.Message, 5)
            return
        end

        local MessageLengthUtf8 = a1_2.MessageLengthUtf8 or a1_2.MessageLength
        local v1 = utf8.len(utf8.nfcnormalize(a1_2.FromSpeaker)) + MessageLengthUtf8 - 4
        u32.Text = (string.rep(" ", u62)) .. string.rep("_", v1)
    end

    UpdateTextFunction(a1)

    local v4 = {
        [u32] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    if v1 then
        v4[v1] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    local v5, v6, v7 = u23:CreateFadeFunctions(v4)
    local v8 = {
        [u23.KEY_BASE_FRAME] = u31,
        [u23.KEY_BASE_MESSAGE] = u32,
        [u23.KEY_UPDATE_TEXT_FUNC] = UpdateTextFunction,
    }

    v8[u23.KEY_GET_HEIGHT] = function(a1) -- Line: 36; upvalues: u23 (upval), u32 (val), u31 (val)
        return u23:GetMessageHeight(u32, u31, a1)
    end

    v8[u23.KEY_FADE_IN] = v5
    v8[u23.KEY_FADE_OUT] = v6
    v8[u23.KEY_UPDATE_ANIMATION] = v7

    return v8
end

local v1 = {}
v1[u23.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeMeCommand
v1[u23.KEY_CREATOR_FUNCTION] = CreateMeCommandMessageLabel

return v1