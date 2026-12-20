-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.PlayEmote
-- Decompile time: 7.88 ms

local Chat = game:GetService("Chat")
local Players = game:GetService("Players")
local Util = require(script.Parent:WaitForChild("Util"))
local u24 = nil

pcall(function() -- Line: 13; upvalues: u24 (ref), Chat (val)
    u24 = require(Chat.ClientChatModules.ChatLocalization)
end)

if u24 == nil then
    u24 = {
        Get = function(a1, a2, a3) -- Line: 14
            return a3
        end,
    }
end

local LocalPlayer = Players.LocalPlayer
local u27 = {
    wave = true,
    point = true,
    dance = true,
    dance2 = true,
    dance3 = true,
    laugh = true,
    cheer = true,
}
local u29 = {
    ["InGame.Chat.Response.EmotesNotSupported"] = "You can't use Emotes here.",
    ["InGame.Chat.Response.EmotesWrongAvatarType"] = "Only R15 avatars can use Emotes.",
    ["InGame.Chat.ErrorMessageSwitchToR15"] = "Switch to your R15 avatar to play Emote.",
    ["InGame.Chat.Response.EmoteNotAvailable"] = "You can't use that Emote.",
    ["InGame.Chat.Response.EmotesTemporarilyUnavailable"] = "You can't use Emotes right now.",
    ["InGame.Chat.ErrorMessageAnimationPlaying"] = "You cannot play Emotes during this action.",
}
local u40 = Color3.fromRGB(245, 50, 50)

local function getEmoteName(a1) -- Line: 48
    if string.sub(a1, 1, 3) == "/e " then
        return (string.sub(a1, 4))
    end

    if string.sub(a1, 1, 7) == "/emote " then
        return (string.sub(a1, 8))
    end

    return nil
end

local function sendErrorMessage(a1, a2) -- Line: 58; upvalues: u24 (ref), u29 (val), u40 (val), Util (val)
    Util:SendSystemMessageToSelf(
        u24:Get(a2, u29[a2]),
        a1,
        {ChatColor = u40}
    )
end

local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.COMPLETED_MESSAGE_PROCESSOR

v1[Util.KEY_PROCESSOR_FUNCTION] = function(a1, a2, a3)
    -- Line: 67
    -- upvalues: u27 (val), LocalPlayer (val), u24 (ref), u29 (val), u40 (val), Util (val)
    local Name, v1, v2

    if not (if string.sub(a1, 1, 3) ~= "/e " then
        if string.sub(a1, 1, 7) ~= "/emote " then nil else string.sub(a1, 8)
    else
        string.sub(a1, 4)) then
        return false
    end

    if u27[Name] then
        return true
    end

    local CurrentChannel = a2:GetCurrentChannel()

    if not CurrentChannel then
        return true
    end

    local Character = LocalPlayer.Character

    if not Character then
        local v3 = u24:Get("InGame.Chat.Response.EmotesTemporarilyUnavailable", u29["InGame.Chat.Response.EmotesTemporarilyUnavailable"])
        Util:SendSystemMessageToSelf(
            v3,
            CurrentChannel,
            {ChatColor = u40}
        )

        return true
    end

    local Animate = Character:FindFirstChild("Animate")

    if not Animate then
        local v4 = u24:Get("InGame.Chat.Response.EmotesNotSupported", u29["InGame.Chat.Response.EmotesNotSupported"])
        Util:SendSystemMessageToSelf(
            v4,
            CurrentChannel,
            {ChatColor = u40}
        )

        return true
    end

    if not Animate:FindFirstChild("PlayEmote") then
        local v5 = u24:Get("InGame.Chat.Response.EmotesNotSupported", u29["InGame.Chat.Response.EmotesNotSupported"])
        Util:SendSystemMessageToSelf(
            v5,
            CurrentChannel,
            {ChatColor = u40}
        )

        return true
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        v2 = u24:Get("InGame.Chat.Response.EmotesTemporarilyUnavailable", u29["InGame.Chat.Response.EmotesTemporarilyUnavailable"])
        Util:SendSystemMessageToSelf(
            v2,
            CurrentChannel,
            {ChatColor = u40}
        )

        return true
    end

    if Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
        v2 = u24:Get("InGame.Chat.Response.EmotesWrongAvatarType", u29["InGame.Chat.Response.EmotesWrongAvatarType"])
        Util:SendSystemMessageToSelf(
            v2,
            CurrentChannel,
            {ChatColor = u40}
        )

        return true
    end

    local HumanoidDescription = Humanoid:FindFirstChildOfClass("HumanoidDescription")

    if not HumanoidDescription then
        v1 = u24:Get("InGame.Chat.Response.EmotesTemporarilyUnavailable", u29["InGame.Chat.Response.EmotesTemporarilyUnavailable"])
        Util:SendSystemMessageToSelf(
            v1,
            CurrentChannel,
            {ChatColor = u40}
        )

        return true
    end

    v1 = {}

    for k, v in pairs((HumanoidDescription:GetEmotes())) do
        v1[string.lower(k)] = k
    end

    local v6 = tonumber(Name)

    if v6 then
        for k2, i in pairs((HumanoidDescription:GetEquippedEmotes())) do
            if i.Slot == v6 then
                Name = i.Name
            end
        end
    end

    local u201 = v1[string.lower(Name)]

    if u201 then
        spawn(function()
            -- Line: 143
            -- upvalues: Humanoid (val), u201 (ref), CurrentChannel (val), u24 (upval), u29 (upval), u40 (upval)
            -- upvalues: Util (upval)
            local v1
            local success, err = pcall(function() -- Line: 144; upvalues: Humanoid (upval), u201 (upval)
                return Humanoid:PlayEmote(u201)
            end)

            if not success then
                v1 = u24:Get("InGame.Chat.Response.EmotesNotSupported", u29["InGame.Chat.Response.EmotesNotSupported"])
                Util:SendSystemMessageToSelf(
                    v1,
                    CurrentChannel,
                    {ChatColor = u40}
                )

                return
            end

            if not err then
                v1 = u24:Get("InGame.Chat.Response.EmotesTemporarilyUnavailable", u29["InGame.Chat.Response.EmotesTemporarilyUnavailable"])
                Util:SendSystemMessageToSelf(
                    v1,
                    CurrentChannel,
                    {ChatColor = u40}
                )
            end
        end)
        return true
    end

    local v7 = u24:Get("InGame.Chat.Response.EmoteNotAvailable", u29["InGame.Chat.Response.EmoteNotAvailable"])
    Util:SendSystemMessageToSelf(
        v7,
        CurrentChannel,
        {ChatColor = u40}
    )

    return true
end

return v1