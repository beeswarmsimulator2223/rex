-- Script path: game:GetService("Chat").ChatModules.FriendJoinNotifier
-- Decompile time: 4.15 ms

local Chat = game:GetService("Chat")
local Players = game:GetService("Players")

game:GetService("FriendService")

local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local u25 = require(ClientChatModules:WaitForChild("ChatSettings"))

require(ClientChatModules:WaitForChild("ChatConstants"))

local u36 = nil
pcall(function() -- Line: 10; upvalues: u36 (ref)
    u36 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u36 == nil then
    u36 = {}
end

if not u36.FormatMessageToSend or not u36.LocalizeFormattedMessage then
    function u36.FormatMessageToSend(a1, a2, a3) -- Line: 13
        return a3
    end
end

local u48 = {}
u48.ChatColor = Color3.fromRGB(255, 255, 255)

return function(a1) -- Line: 19; upvalues: u25 (val), u36 (ref), u48 (val), Players (val)
    local function ShowFriendJoinNotification() -- Line: 21; upvalues: u25 (upval)
        if u25.ShowFriendJoinNotification ~= nil then
            return u25.ShowFriendJoinNotification
        end

        return false
    end

    local function SendFriendJoinNotification(a1_2, a2)
        -- Line: 28
        -- upvalues: a1 (val), u25 (upval), u36 (upval), u48 (upval)
        local Speaker = a1:GetSpeaker(a1_2.Name)

        if Speaker then
            local Name_2 = a2.Name

            if u25.PlayerDisplayNamesEnabled then
                Name_2 = a2.DisplayName
            end

            Speaker:SendSystemMessage(u36:FormatMessageToSend("GameChat_FriendChatNotifier_JoinMessage", string.format("Your friend %s has joined the game.", Name_2), "RBX_NAME", Name_2), "System", u48)
        end
    end

    local function TrySendFriendNotification(a1, a2) -- Line: 44; upvalues: SendFriendJoinNotification (val)
        if a1 ~= a2 then
            coroutine.wrap(function() -- Line: 46; upvalues: a1 (val), a2 (val), SendFriendJoinNotification (upval)
                if a1:IsFriendsWith(a2.UserId) then
                    SendFriendJoinNotification(a1, a2)
                end
            end)()
        end
    end

    if if u25.ShowFriendJoinNotification == nil then false else u25.ShowFriendJoinNotification then
        Players.PlayerAdded:connect(function(a1)
            -- Line: 55
            -- upvalues: Players (upval), SendFriendJoinNotification (val)
            local Players_2 = Players:GetPlayers()
            local v1 = #Players_2

            for i = 1, v1 do
                local u12 = Players_2[i]

                if u12 ~= a1 then
                    coroutine.wrap(function()
                        -- Line: 46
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