-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.MessageCreatorModules.SystemMessage
-- Decompile time: 3.97 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local Util = require(script.Parent:WaitForChild("Util"))
local u23 = nil

pcall(function() -- Line: 12; upvalues: u23 (ref)
    u23 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

function CreateSystemMessageLabel(a1, a2) -- Line: 14; upvalues: u23 (ref), ChatSettings (val), Util (val)
    local v1
    local Message = a1.Message

    if u23 and u23.LocalizeFormattedMessage then
        Message = u23:LocalizeFormattedMessage(Message)
    end

    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local ChatColor = ExtraData.ChatColor or ChatSettings.DefaultMessageColor
    local v2 = ExtraData.ChannelColor or ChatColor
    local u48, u49 = Util:CreateBaseMessage(Message, Font, TextSize, ChatColor)
    u49.AutoLocalize = true
    local v3 = nil

    if a2 ~= a1.OriginalChannel then
        local v4 = if not u23 then
            if not u23 or a1.OriginalChannel ~= "Team" then
                string.format("{%s}", a1.OriginalChannel)
            else
                string.format("{%s}", (u23:Get("InGame.Chat.Label.TeamMessagePrefix", "System")))
        else
            if a1.OriginalChannel == "System" then
                string.format("{%s}", (u23:Get("InGame.Chat.Label.SystemMessagePrefix", "System")))
            else
                if not u23 or a1.OriginalChannel ~= "Team" then
                    string.format("{%s}", a1.OriginalChannel)
                else
                    string.format("{%s}", (u23:Get("InGame.Chat.Label.TeamMessagePrefix", "System")))
        v3 = Util:AddChannelButtonToBaseMessage(u49, v2, v4, a1.OriginalChannel)
        v1 = (Util:GetNumberOfSpaces(v4, Font, TextSize)) + 1
        u49.Text = (Util:CreateLeadingSpaces(v1)) .. Util:SanitizeForRichText(Message)
    end

    v1 = {
        [u49] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    if v3 then
        v1[v3] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    local v5, v6, v7 = Util:CreateFadeFunctions(v1)
    local v8 = {
        [Util.KEY_BASE_FRAME] = u48,
        [Util.KEY_BASE_MESSAGE] = u49,
        [Util.KEY_UPDATE_TEXT_FUNC] = nil,
    }

    v8[Util.KEY_GET_HEIGHT] = function(a1) -- Line: 45; upvalues: Util (upval), u49 (val), u48 (val)
        return Util:GetMessageHeight(u49, u48, a1)
    end

    v8[Util.KEY_FADE_IN] = v5
    v8[Util.KEY_FADE_OUT] = v6
    v8[Util.KEY_UPDATE_ANIMATION] = v7

    return v8
end

local v1 = {}
v1[Util.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeSystem
v1[Util.KEY_CREATOR_FUNCTION] = CreateSystemMessageLabel

return v1