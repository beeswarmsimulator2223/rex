-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.MessageCreatorModules.WelcomeMessage
-- Decompile time: 3.51 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local Util = require(script.Parent:WaitForChild("Util"))

pcall(function() -- Line: 12
    ChatLocalization = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

function CreateWelcomeMessageLabel(a1, a2) -- Line: 14; upvalues: ChatSettings (val), Util (val)
    local v1, v2, v3, v4
    local Message = a1.Message

    if ChatLocalization and ChatLocalization.LocalizeFormattedMessage then
        Message = ChatLocalization:LocalizeFormattedMessage(Message)
    end

    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local FontSize = ExtraData.FontSize or ChatSettings.ChatWindowTextSize
    local ChatColor = ExtraData.ChatColor or ChatSettings.DefaultMessageColor
    local v5 = ExtraData.ChannelColor or ChatColor
    local u48, u49 = Util:CreateBaseMessage(Message, Font, FontSize, ChatColor)
    local v6 = nil

    if a2 ~= a1.OriginalChannel then
        local OriginalChannel = a1.OriginalChannel

        if ChatLocalization.tryLocalize then
            OriginalChannel = ChatLocalization:tryLocalize(a1.OriginalChannel)
        end

        v1 = string.format("{%s}", OriginalChannel)
        v6 = Util:AddChannelButtonToBaseMessage(u49, v5, v1, a1.OriginalChannel)
        v2 = (Util:GetNumberOfSpaces(v1, Font, FontSize)) + 1
        u49.Text = (Util:CreateLeadingSpaces(v2)) .. Util:SanitizeForRichText(Message)
    end

    v1 = {
        [u49] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    if v6 then
        v1[v6] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    v2, v3, v4 = Util:CreateFadeFunctions(v1)
    local v7 = {
        [Util.KEY_BASE_FRAME] = u48,
        [Util.KEY_BASE_MESSAGE] = u49,
        [Util.KEY_UPDATE_TEXT_FUNC] = nil,
    }

    v7[Util.KEY_GET_HEIGHT] = function(a1) -- Line: 39; upvalues: Util (upval), u49 (val), u48 (val)
        return Util:GetMessageHeight(u49, u48, a1)
    end

    v7[Util.KEY_FADE_IN] = v2
    v7[Util.KEY_FADE_OUT] = v3
    v7[Util.KEY_UPDATE_ANIMATION] = v4

    return v7
end

local v1 = {}
v1[Util.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeWelcome
v1[Util.KEY_CREATOR_FUNCTION] = CreateWelcomeMessageLabel

return v1