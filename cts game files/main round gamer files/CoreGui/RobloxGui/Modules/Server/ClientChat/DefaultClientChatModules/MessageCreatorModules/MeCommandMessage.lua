-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.MessageCreatorModules.MeCommandMessage
-- Decompile time: 3.27 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local Util = require(script.Parent:WaitForChild("Util"))

function CreateMeCommandMessageLabel(a1, a2) -- Line: 11; upvalues: ChatSettings (val), Util (val)
    local Message = a1.Message
    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or Enum.Font.SourceSansItalic
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local v1 = Color3.new(1, 1, 1)
    local v2 = ExtraData.ChannelColor or v1
    local u61 = 0
    local u31, u32 = Util:CreateBaseMessage("", Font, TextSize, v1)
    local v3 = nil

    if a2 ~= a1.OriginalChannel then
        local v4 = string.format("{%s}", a1.OriginalChannel)
        v3 = Util:AddChannelButtonToBaseMessage(u32, v2, v4, a1.OriginalChannel)
        u61 = Util:GetNumberOfSpaces(v4, Font, TextSize) + 1
    end

    local function UpdateTextFunction(a1_2) -- Line: 29; upvalues: a1 (val), u32 (val), Util (upval), u61 (ref)
        if a1.IsFiltered then
            u32.Text = (Util:CreateLeadingSpaces(u61))
                .. Util:SanitizeForRichText(a1_2.FromSpeaker .. " " .. (string.sub(a1_2.Message, 5)))
            return
        end

        local MessageLengthUtf8 = a1_2.MessageLengthUtf8 or a1_2.MessageLength
        local v1 = utf8.len(utf8.nfcnormalize(a1_2.FromSpeaker)) + MessageLengthUtf8 - 4
        u32.Text = (Util:CreateLeadingSpaces(u61)) .. string.rep("_", v1)
    end

    UpdateTextFunction(a1)

    local v5 = {
        [u32] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    if v3 then
        v5[v3] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    local v6, v7, v8 = Util:CreateFadeFunctions(v5)
    local v9 = {
        [Util.KEY_BASE_FRAME] = u31,
        [Util.KEY_BASE_MESSAGE] = u32,
        [Util.KEY_UPDATE_TEXT_FUNC] = UpdateTextFunction,
    }

    v9[Util.KEY_GET_HEIGHT] = function(a1) -- Line: 41; upvalues: Util (upval), u32 (val), u31 (val)
        return Util:GetMessageHeight(u32, u31, a1)
    end

    v9[Util.KEY_FADE_IN] = v6
    v9[Util.KEY_FADE_OUT] = v7
    v9[Util.KEY_UPDATE_ANIMATION] = v8

    return v9
end

local v1 = {}
v1[Util.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeMeCommand
v1[Util.KEY_CREATOR_FUNCTION] = CreateMeCommandMessageLabel

return v1