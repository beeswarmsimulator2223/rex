-- Script path: game:GetService("Chat").ClientChatModules.MessageCreatorModules.SystemMessage
-- Decompile time: 4.38 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local u23 = require(script.Parent:WaitForChild("Util"))
local u24 = nil

pcall(function() -- Line: 6; upvalues: u24 (ref)
    u24 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

function CreateSystemMessageLabel(a1, a2) -- Line: 8; upvalues: u24 (ref), ChatSettings (val), u23 (val)
    local v1, v2, v3
    local Message = a1.Message

    if u24 and u24.LocalizeFormattedMessage then
        Message = u24:LocalizeFormattedMessage(Message)
    end

    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local ChatColor = ExtraData.ChatColor or ChatSettings.DefaultMessageColor
    local v4 = ExtraData.ChannelColor or ChatColor
    local u48, u49 = u23:CreateBaseMessage(Message, Font, TextSize, ChatColor)
    u49.AutoLocalize = true
    local v5 = nil

    if a2 ~= a1.OriginalChannel then
        v1 = if not u24 then
            if not u24 or a1.OriginalChannel ~= "Team" then
                string.format("{%s}", a1.OriginalChannel)
            else
                string.format("{%s}", (u24:Get("InGame.Chat.Label.TeamMessagePrefix", "System")))
        else
            if a1.OriginalChannel == "System" then
                string.format("{%s}", (u24:Get("InGame.Chat.Label.SystemMessagePrefix", "System")))
            else
                if not u24 or a1.OriginalChannel ~= "Team" then
                    string.format("{%s}", a1.OriginalChannel)
                else
                    string.format("{%s}", (u24:Get("InGame.Chat.Label.TeamMessagePrefix", "System")))
        v5 = u23:AddChannelButtonToBaseMessage(u49, v4, v1, a1.OriginalChannel)
        u49.Text = (string.rep(" ", (u23:GetNumberOfSpaces(v1, Font, TextSize)) + 1)) .. Message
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

    v7[u23.KEY_GET_HEIGHT] = function(a1) -- Line: 39; upvalues: u23 (upval), u49 (val), u48 (val)
        return u23:GetMessageHeight(u49, u48, a1)
    end

    v7[u23.KEY_FADE_IN] = v1
    v7[u23.KEY_FADE_OUT] = v2
    v7[u23.KEY_UPDATE_ANIMATION] = v3

    return v7
end

local v1 = {}
v1[u23.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeSystem
v1[u23.KEY_CREATOR_FUNCTION] = CreateSystemMessageLabel

return v1