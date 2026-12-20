-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.FriendJoinNotifier
-- Decompile time: 4.40 ms

local Chat = game:GetService("Chat")
local Players = game:GetService("Players")

game:GetService("FriendService")

local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))

require(ClientChatModules:WaitForChild("ChatConstants"))

local u36 = false
local success, err = pcall(function() -- Line: 16
    return UserSettings():IsUserFeatureEnabled("UserHandleFriendJoinNotifierOnClient")
end)

if success then
    u36 = err
end

local u41 = nil
pcall(function() -- Line: 26; upvalues: u41 (ref)
    u41 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u41 == nil then
    u41 = {}
end

if not u41.FormatMessageToSend or not u41.LocalizeFormattedMessage then
    function u41.FormatMessageToSend(a1, a2, a3) -- Line: 29
        return a3
    end
end

local u52 = {ChatColor = Color3.fromRGB(255, 255, 255)}

return function(a1) -- Line: 35; upvalues: u36 (ref), ChatSettings (val), u41 (ref), u52 (val), Players (val)
    local function ShowFriendJoinNotification() -- Line: 37; upvalues: u36 (upval), ChatSettings (upval)
        if u36 == false and ChatSettings.ShowFriendJoinNotification ~= nil then
            return ChatSettings.ShowFriendJoinNotification
        end

        return false
    end

    local function SendFriendJoinNotification(a1_2, a2)
        -- Line: 46
        -- upvalues: a1 (val), ChatSettings (upval), u41 (upval), u52 (upval)
        local Speaker = a1:GetSpeaker(a1_2.Name)

        if Speaker then
            local Name_2 = a2.Name

            if ChatSettings.PlayerDisplayNamesEnabled then
                Name_2 = a2.DisplayName
            end

            Speaker:SendSystemMessage(u41:FormatMessageToSend("GameChat_FriendChatNotifier_JoinMessage", string.format("Your friend %s has joined the game.", Name_2), "RBX_NAME", Name_2), "System", u52)
        end
    end

    local function TrySendFriendNotification(a1, a2) -- Line: 62; upvalues: SendFriendJoinNotification (val)
        if a1 ~= a2 then
            coroutine.wrap(function() -- Line: 64; upvalues: a1 (val), a2 (val), SendFriendJoinNotification (upval)
                if a1:IsFriendsWith(a2.UserId) then
                    SendFriendJoinNotification(a1, a2)
                end
            end)()
        end
    end

    if if u36 ~= false then
        false
    else
        if ChatSettings.ShowFriendJoinNotification == nil then
            false
        else
            ChatSettings.ShowFriendJoinNotification then
        Players.PlayerAdded:connect(function(a1)
            -- Line: 73
            -- upvalues: Players (upval), SendFriendJoinNotification (val)
            local Players_2 = Players:GetPlayers()
            local v1 = #Players_2

            for i = 1, v1 do
                local u12 = Players_2[i]

                if u12 ~= a1 then
                    coroutine.wrap(function()
                        -- Line: 64
                        -- upvalues: u12 (val), a1 (val), SendFriendJoinNotification (upval)
                        if u12:IsFriendsWith(a1.UserId) then
                            SendFriendJoinNotification(u12, a1)
                        end
                    end)()
                end
            end
        end)
    end
end