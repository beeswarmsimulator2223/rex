-- Script path: game:GetService("Chat").ClientChatModules.MessageCreatorModules.WhisperMessage
-- Decompile time: 7.32 ms

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local u36 = require(script.Parent:WaitForChild("Util"))
local u37 = nil

pcall(function() -- Line: 14; upvalues: u37 (ref)
    u37 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

function CreateMessageLabel(a1, a2) -- Line: 16; upvalues: ChatSettings (val), u36 (val), LocalPlayer (ref), u37 (ref)
    local FromSpeaker = a1.FromSpeaker
    local SpeakerDisplayName = a1.SpeakerDisplayName
    local Message = a1.Message
    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local NameColor = ExtraData.NameColor or ChatSettings.DefaultNameColor
    local ChatColor = ExtraData.ChatColor or ChatSettings.DefaultMessageColor
    local v1 = ExtraData.ChannelColor or ChatColor
    local v2 = if not ChatSettings.PlayerDisplayNamesEnabled then
        string.format("[%s]:", FromSpeaker)
    else
        if not a1.SpeakerDisplayName then
            string.format("[%s]:", FromSpeaker)
        else
            string.format("[%s]:", SpeakerDisplayName)

    u36:GetStringTextBounds(v2, Font, TextSize)

    local u195 = u36:GetNumberOfSpaces(v2, Font, TextSize) + 1
    local u94, u95 = u36:CreateBaseMessage("", Font, TextSize, ChatColor)
    local v3 = u36:AddNameButtonToBaseMessage(u95, NameColor, v2, FromSpeaker)
    v2 = nil

    if a2 ~= a1.OriginalChannel then
        local OriginalChannel = a1.OriginalChannel

        if a1.FromSpeaker ~= LocalPlayer.Name then
            OriginalChannel = string.format("From %s", a1.FromSpeaker)
        end

        if u37.tryLocalize then
            OriginalChannel = u37:tryLocalize(OriginalChannel)
        end

        local v4 = string.format("{%s}", OriginalChannel)
        v3.Position = UDim2.new(0, (u36:AddChannelButtonToBaseMessage(u95, v1, v4, a1.OriginalChannel)).Size.X.Offset + u36:GetStringTextBounds(" ", Font, TextSize).X, 0, 0)
        u195 = u195 + u36:GetNumberOfSpaces(v4, Font, TextSize) + 1
    end

    local function UpdateTextFunction(a1_2) -- Line: 60; upvalues: a1 (val), u95 (val), u195 (ref)
        if a1.IsFiltered then
            u95.Text = (string.rep(" ", u195)) .. a1_2.Message
            return
        end

        local MessageLengthUtf8 = a1_2.MessageLengthUtf8 or a1_2.MessageLength
        u95.Text = (string.rep(" ", u195)) .. string.rep("_", MessageLengthUtf8)
    end

    UpdateTextFunction(a1)

    local v5 = {
        [v3] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
        [u95] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    if v2 then
        v5[v2] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    local v6, v7, v8 = u36:CreateFadeFunctions(v5)
    local v9 = {
        [u36.KEY_BASE_FRAME] = u94,
        [u36.KEY_BASE_MESSAGE] = u95,
        [u36.KEY_UPDATE_TEXT_FUNC] = UpdateTextFunction,
    }

    v9[u36.KEY_GET_HEIGHT] = function(a1) -- Line: 71; upvalues: u36 (upval), u95 (val), u94 (val)
        return u36:GetMessageHeight(u95, u94, a1)
    end

    v9[u36.KEY_FADE_IN] = v6
    v9[u36.KEY_FADE_OUT] = v7
    v9[u36.KEY_UPDATE_ANIMATION] = v8

    return v9
end

local v1 = {}
v1[u36.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeWhisper
v1[u36.KEY_CREATOR_FUNCTION] = CreateMessageLabel

return v1