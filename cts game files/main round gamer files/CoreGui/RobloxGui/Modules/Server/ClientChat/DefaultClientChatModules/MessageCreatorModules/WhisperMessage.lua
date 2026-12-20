-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.MessageCreatorModules.WhisperMessage
-- Decompile time: 6.36 ms

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local Util = require(script.Parent:WaitForChild("Util"))
local u38 = utf8.char(57344)
local u39 = nil

pcall(function() -- Line: 22; upvalues: u39 (ref)
    u39 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

function IsPlayerVerified(a1) -- Line: 24; upvalues: Players (val)
    local PlayerByUserId = Players:GetPlayerByUserId(a1)

    if not PlayerByUserId then
        return false
    end

    local success, err = pcall(function() -- Line: 31; upvalues: PlayerByUserId (val)
        return PlayerByUserId.HasVerifiedBadge
    end)

    if success then
        return err
    end

    return false
end

function AppendVerifiedBadge(a1) -- Line: 38; upvalues: u38 (val)
    return a1 .. u38
end

function CreateMessageLabel(a1, a2)
    -- Line: 42
    -- upvalues: ChatSettings (val), Util (val), LocalPlayer (ref), u39 (ref)
    local FromSpeaker = a1.FromSpeaker
    local SpeakerDisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
        FromSpeaker
    else
        if not a1.SpeakerDisplayName then FromSpeaker else a1.SpeakerDisplayName
    local SpeakerUserId = a1.SpeakerUserId

    if IsPlayerVerified(SpeakerUserId) then
        SpeakerDisplayName = AppendVerifiedBadge(SpeakerDisplayName)
    end

    local Message = a1.Message
    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local NameColor = ExtraData.NameColor or ChatSettings.DefaultNameColor
    local ChatColor = ExtraData.ChatColor or ChatSettings.DefaultMessageColor
    local v1 = ExtraData.ChannelColor or ChatColor
    local v2 = string.format("[%s]:", SpeakerDisplayName)

    Util:GetStringTextBounds(v2, Font, TextSize)

    local u189 = Util:GetNumberOfSpaces(v2, Font, TextSize) + 1
    local u84, u85 = Util:CreateBaseMessage("", Font, TextSize, ChatColor)
    local v3 = Util:AddNameButtonToBaseMessage(u85, NameColor, v2, FromSpeaker)
    local v4 = nil

    if a2 ~= a1.OriginalChannel then
        local OriginalChannel = a1.OriginalChannel

        if a1.FromSpeaker ~= LocalPlayer.Name then
            OriginalChannel = string.format("From %s", a1.FromSpeaker)
        end

        if u39.tryLocalize then
            OriginalChannel = u39:tryLocalize(OriginalChannel)
        end

        local v5 = string.format("{%s}", OriginalChannel)
        v3.Position = UDim2.new(0, (Util:AddChannelButtonToBaseMessage(u85, v1, v5, a1.OriginalChannel)).Size.X.Offset + Util:GetStringTextBounds(" ", Font, TextSize).X, 0, 0)
        u189 = u189 + Util:GetNumberOfSpaces(v5, Font, TextSize) + 1
    end

    local function UpdateTextFunction(a1_2) -- Line: 92; upvalues: a1 (val), u85 (val), Util (upval), u189 (ref)
        if a1.IsFiltered then
            u85.Text = (Util:CreateLeadingSpaces(u189)) .. Util:SanitizeForRichText(a1_2.Message)
            return
        end

        local MessageLengthUtf8 = a1_2.MessageLengthUtf8 or a1_2.MessageLength
        u85.Text = (Util:CreateLeadingSpaces(u189)) .. string.rep("_", MessageLengthUtf8)
    end

    UpdateTextFunction(a1)

    local v6 = {
        [v3] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
        [u85] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    if v4 then
        v6[v4] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    local v7, v8, v9 = Util:CreateFadeFunctions(v6)
    local v10 = {
        [Util.KEY_BASE_FRAME] = u84,
        [Util.KEY_BASE_MESSAGE] = u85,
        [Util.KEY_UPDATE_TEXT_FUNC] = UpdateTextFunction,
    }

    v10[Util.KEY_GET_HEIGHT] = function(a1) -- Line: 103; upvalues: Util (upval), u85 (val), u84 (val)
        return Util:GetMessageHeight(u85, u84, a1)
    end

    v10[Util.KEY_FADE_IN] = v7
    v10[Util.KEY_FADE_OUT] = v8
    v10[Util.KEY_UPDATE_ANIMATION] = v9

    return v10
end

local v1 = {}
v1[Util.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeWhisper
v1[Util.KEY_CREATOR_FUNCTION] = CreateMessageLabel

return v1