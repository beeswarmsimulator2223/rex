-- Script path: game:GetService("Chat").ClientChatModules.CommandModules.PlayEmote
-- Decompile time: 11.14 ms

local Chat = game:GetService("Chat")
local Players = game:GetService("Players")
local Util = require(script.Parent:WaitForChild("Util"))
local u24 = nil

pcall(function() -- Line: 8; upvalues: u24 (ref), Chat (val)
    u24 = require(Chat.ClientChatModules.ChatLocalization)
end)

if u24 == nil then
    u24 = {
        Get = function(a1, a2, a3) -- Line: 9
            return a3
        end,
    }
end

local LocalPlayer = Players.LocalPlayer
local success_2, err = pcall(function() -- Line: 14
    return UserSettings():IsUserFeatureEnabled("UserPlayEmoteChatTextUpdates")
end)
local u32 = success_2 and err
local u33 = {
    wave = true,
    point = true,
    dance = true,
    dance2 = true,
    dance3 = true,
    laugh = true,
    cheer = true,
}
local u35 = {
    ["InGame.Chat.Response.EmotesNotSupported"] = "You can't use Emotes here.",
    ["InGame.Chat.Response.EmotesWrongAvatarType"] = "Only R15 avatars can use Emotes.",
    ["InGame.Chat.ErrorMessageSwitchToR15"] = "Switch to your R15 avatar to play Emote.",
    ["InGame.Chat.Response.EmoteNotAvailable"] = "You can't use that Emote.",
    ["InGame.Chat.Response.EmotesTemporarilyUnavailable"] = "You can't use Emotes right now.",
    ["InGame.Chat.ErrorMessageAnimationPlaying"] = "You cannot play Emotes during this action.",
}
local u46 = Color3.fromRGB(245, 50, 50)

local function getEmoteName(a1) -- Line: 50
    if string.sub(a1, 1, 3) == "/e " then
        return (string.sub(a1, 4))
    end

    if string.sub(a1, 1, 7) == "/emote " then
        return (string.sub(a1, 8))
    end

    return nil
end

local function sendErrorMessage(a1, a2) -- Line: 60; upvalues: u24 (ref), u35 (val), u46 (val), Util (val)
    Util:SendSystemMessageToSelf(
        u24:Get(a2, u35[a2]),
        a1,
        {ChatColor = u46}
    )
end

local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.COMPLETED_MESSAGE_PROCESSOR

v1[Util.KEY_PROCESSOR_FUNCTION] = function(a1, a2, a3)
    -- Line: 69
    -- upvalues: u33 (val), LocalPlayer (val), u24 (ref), u35 (val), u46 (val), Util (val), u32 (ref)
    local Name, v1, v2

    if not (if string.sub(a1, 1, 3) ~= "/e " then
        if string.sub(a1, 1, 7) ~= "/emote " then nil else string.sub(a1, 8)
    else
        string.sub(a1, 4)) then
        return false
    end

    if u33[Name] then
        return true
    end

    local CurrentChannel = a2:GetCurrentChannel()

    if not CurrentChannel then
        return true
    end

    local Character = LocalPlayer.Character

    if not Character then
        v1 = u24:Get("InGame.Chat.Response.EmotesTemporarilyUnavailable", u35["InGame.Chat.Response.EmotesTemporarilyUnavailable"])
        Util:SendSystemMessageToSelf(
            v1,
            CurrentChannel,
            {ChatColor = u46}
        )

        return true
    end

    local Animate = Character:FindFirstChild("Animate")

    if not Animate then
        local v3 = u24:Get("InGame.Chat.Response.EmotesNotSupported", u35["InGame.Chat.Response.EmotesNotSupported"])
        Util:SendSystemMessageToSelf(
            v3,
            CurrentChannel,
            {ChatColor = u46}
        )

        return true
    end

    if not Animate:FindFirstChild("PlayEmote") then
        v1 = u24:Get("InGame.Chat.Response.EmotesNotSupported", u35["InGame.Chat.Response.EmotesNotSupported"])
        Util:SendSystemMessageToSelf(
            v1,
            CurrentChannel,
            {ChatColor = u46}
        )

        return true
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        local v4 = u24:Get("InGame.Chat.Response.EmotesTemporarilyUnavailable", u35["InGame.Chat.Response.EmotesTemporarilyUnavailable"])
        Util:SendSystemMessageToSelf(
            v4,
            CurrentChannel,
            {ChatColor = u46}
        )

        return true
    end

    if Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
        local v5 = if not u32 then
            u24:Get("InGame.Chat.Response.EmotesWrongAvatarType", u35["InGame.Chat.Response.EmotesWrongAvatarType"])
        else
            u24:Get("InGame.Chat.ErrorMessageSwitchToR15", u35["InGame.Chat.ErrorMessageSwitchToR15"])
        Util:SendSystemMessageToSelf(
            v5,
            CurrentChannel,
            {ChatColor = u46}
        )

        return true
    end

    local HumanoidDescription = Humanoid:FindFirstChildOfClass("HumanoidDescription")

    if not HumanoidDescription then
        v2 = u24:Get("InGame.Chat.Response.EmotesTemporarilyUnavailable", u35["InGame.Chat.Response.EmotesTemporarilyUnavailable"])
        Util:SendSystemMessageToSelf(
            v2,
            CurrentChannel,
            {ChatColor = u46}
        )

        return true
    end

    v2 = {}

    for k, v in pairs((HumanoidDescription:GetEmotes())) do
        v2[string.lower(k)] = k
    end

    local v6 = tonumber(Name)

    if v6 then
        for k2, i in pairs((HumanoidDescription:GetEquippedEmotes())) do
            if i.Slot == v6 then
                Name = i.Name
            end
        end
    end

    local u220 = v2[string.lower(Name)]

    if u220 then
        spawn(function()
            -- Line: 149
            -- upvalues: Humanoid (val), u220 (ref), CurrentChannel (val), u24 (upval), u35 (upval), u46 (upval)
            -- upvalues: Util (upval), u32 (upval)
            local v1
            local success, err = pcall(function() -- Line: 150; upvalues: Humanoid (upval), u220 (upval)
                return Humanoid:PlayEmote(u220)
            end)

            if not success then
                v1 = u24:Get("InGame.Chat.Response.EmotesNotSupported", u35["InGame.Chat.Response.EmotesNotSupported"])
                Util:SendSystemMessageToSelf(
                    v1,
                    CurrentChannel,
                    {ChatColor = u46}
                )

                return
            end

            if not err then
                if u32 then
                    v1 = u24:Get("InGame.Chat.ErrorMessageAnimationPlaying", u35["InGame.Chat.ErrorMessageAnimationPlaying"])
                    Util:SendSystemMessageToSelf(
                        v1,
                        CurrentChannel,
                        {ChatColor = u46}
                    )

                    return
                end

                v1 = u24:Get("InGame.Chat.Response.EmotesTemporarilyUnavailable", u35["InGame.Chat.Response.EmotesTemporarilyUnavailable"])
                Util:SendSystemMessageToSelf(
                    v1,
                    CurrentChannel,
                    {ChatColor = u46}
                )
            end
        end)
        return true
    end

    v6 = u24:Get("InGame.Chat.Response.EmoteNotAvailable", u35["InGame.Chat.Response.EmoteNotAvailable"])
    Util:SendSystemMessageToSelf(
        v6,
        CurrentChannel,
        {ChatColor = u46}
    )

    return true
end

return v1