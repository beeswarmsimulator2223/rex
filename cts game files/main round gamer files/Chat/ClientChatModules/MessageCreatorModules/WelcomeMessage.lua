-- Script path: game:GetService("Chat").ClientChatModules.MessageCreatorModules.WelcomeMessage
-- Decompile time: 3.30 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local u23 = require(script.Parent:WaitForChild("Util"))

pcall(function() -- Line: 7
    ChatLocalization = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

function CreateWelcomeMessageLabel(a1, a2) -- Line: 9; upvalues: ChatSettings (val), u23 (val)
    local v1, v2, v3
    local Message = a1.Message

    if ChatLocalization and ChatLocalization.LocalizeFormattedMessage then
        Message = ChatLocalization:LocalizeFormattedMessage(Message)
    end

    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local FontSize = ExtraData.FontSize or ChatSettings.ChatWindowTextSize
    local ChatColor = ExtraData.ChatColor or ChatSettings.DefaultMessageColor
    local v4 = ExtraData.ChannelColor or ChatColor
    local u48, u49 = u23:CreateBaseMessage(Message, Font, FontSize, ChatColor)
    local v5 = nil

    if a2 ~= a1.OriginalChannel then
        local OriginalChannel_2 = a1.OriginalChannel

        if ChatLocalization.tryLocalize then
            OriginalChannel_2 = ChatLocalization:tryLocalize(a1.OriginalChannel)
        end

        v1 = string.format("{%s}", OriginalChannel_2)
        v5 = u23:AddChannelButtonToBaseMessage(u49, v4, v1, a1.OriginalChannel)
        u49.Text = (string.rep(" ", (u23:GetNumberOfSpaces(v1, Font, FontSize)) + 1)) .. Message
    end

    local v6 = {
        [u49] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    if v5 then
        v6[v5] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    v1, v2, v3 = u23:CreateFadeFunctions(v6)
    local v7 = {
        [u23.KEY_BASE_FRAME] = u48,
        [u23.KEY_BASE_MESSAGE] = u49,
        [u23.KEY_UPDATE_TEXT_FUNC] = nil,
    }

    v7[u23.KEY_GET_HEIGHT] = function(a1) -- Line: 34; upvalues: u23 (upval), u49 (val), u48 (val)
        return u23:GetMessageHeight(u49, u48, a1)
    end

    v7[u23.KEY_FADE_IN] = v1
    v7[u23.KEY_FADE_OUT] = v2
    v7[u23.KEY_UPDATE_ANIMATION] = v3

    return v7
end

local v1 = {}
v1[u23.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeWelcome
v1[u23.KEY_CREATOR_FUNCTION] = CreateWelcomeMessageLabel

return v1