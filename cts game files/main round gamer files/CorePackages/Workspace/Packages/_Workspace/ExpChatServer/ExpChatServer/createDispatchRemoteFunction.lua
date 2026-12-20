-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatServer.ExpChatServer.createDispatchRemoteFunction
-- Decompile time: 8.64 ms

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local Parent = script:FindFirstAncestor("ExpChatServer").Parent
local List = require(Parent.llama).List
local ExpChatShared = require(Parent.ExpChatShared)
local markTextChannelAsDefault = ExpChatShared.markTextChannelAsDefault
local FFlagExpChatWhisperSetDirectChatRequester = require(Parent.SharedFlags).FFlagExpChatWhisperSetDirectChatRequester
local u35 = ExpChatShared.Logger:new("ExpChat/" .. script.Name)

local function canUsersTalkToEachOther(a1, a2)
    -- Line: 14
    -- upvalues: TextChatService (val), u35 (val)
    -- types: a1: number, a2: number
    if a1 == a2 then
        return false
    end

    local success, err = pcall(function() -- Line: 18; upvalues: TextChatService (upval), a1 (val), a2 (val)
        return TextChatService:CanUsersWhisperAsync(a1, a2)
    end)
    local v1 = success and err

    u35:debug("CanUsersChat: {}", (tostring(v1)))

    return v1
end

local function whisperChannelAlreadyExists(a1, a2)
    -- Line: 28
    -- upvalues: TextChatService (val)
    -- types: a1: number, a2: number
    local format = string.format
    local v1 = a2 < a1 and a1 or a2
    local v2 = format("RBXWhisper:%d_%d", a1 < a2 and a1 or a2, v1)

    return (TextChatService:FindFirstChild("TextChannels") or TextChatService):FindFirstChild(v2)
end

local function createWhisperChannel(a1, a2, a3)
    -- Line: 35
    -- upvalues: TextChatService (val), markTextChannelAsDefault (val), FFlagExpChatWhisperSetDirectChatRequester (val)
    -- upvalues: List (val)
    -- types: a1: userdata, a2: number, a3: number
    local format = string.format
    local v1 = a3 < a2 and a2 or a3
    local v2 = format("RBXWhisper:%d_%d", a2 < a3 and a2 or a3, v1)
    local TextChannels = TextChatService:FindFirstChild("TextChannels") or TextChatService
    local TextChannel = Instance.new("TextChannel")
    TextChannel.Name = v2

    markTextChannelAsDefault(TextChannel)

    TextChannel.Parent = TextChannels

    if not FFlagExpChatWhisperSetDirectChatRequester then
        TextChannel:AddUserAsync(a2)
    else
        TextChannel:SetDirectChatRequester(a1)
    end

    TextChannel:AddUserAsync(a3)

    TextChannel.ChildRemoved:Connect(function(a1) -- Line: 56; upvalues: List (upval), TextChannel (val)
        if (List.count(
            TextChannel:GetChildren(),
            function(a1) -- Line: 57
                return a1:IsA("TextSource")
            end
        ))
            < 2 then
            TextChannel:Destroy()
        end
    end)

    return TextChannel
end

local function createInstance(a1, a2, a3) -- Line: 69; types: a1: string, a2: string, a3: userdata
    local v1 = Instance.new(a1)
    v1.Name = a2
    v1.Parent = a3

    return v1
end

return function()
    -- Line: 76
    -- upvalues: RobloxReplicatedStorage (val), u35 (val), TextChatService (val), createWhisperChannel (val)
    local ExperienceChat = RobloxReplicatedStorage:FindFirstChild("ExperienceChat")

    if not ExperienceChat then
        ExperienceChat = Instance.new("Folder")
        ExperienceChat.Name = "ExperienceChat"
        ExperienceChat.Parent = RobloxReplicatedStorage
    end

    local WhisperChat = ExperienceChat:FindFirstChild("WhisperChat")

    if not WhisperChat then
        WhisperChat = Instance.new("RemoteFunction")
        WhisperChat.Name = "WhisperChat"
        WhisperChat.Parent = ExperienceChat
    end

    if WhisperChat:IsA("RemoteFunction") then
        function WhisperChat.OnServerInvoke(a1, a2)
            -- Line: 85
            -- upvalues: u35 (upval), TextChatService (upval), createWhisperChannel (upval)
            -- types: a1: userdata
            u35:trace("WhisperChat remote invoked with: {}", (tostring(a2)))

            local u12 = tonumber(a2)
            local UserId = a1.UserId

            if u12 then
                local format = string.format
                local v1 = u12 < UserId and UserId or u12
                local v2 = format("RBXWhisper:%d_%d", UserId < u12 and UserId or u12, v1)
                local v3 = (TextChatService:FindFirstChild("TextChannels") or TextChatService):FindFirstChild(v2)

                if v3 then
                    u35:trace("Whisper TextChannel already exists")
                    return v3
                end

                if UserId ~= u12 then
                    local success, err = pcall(function()
                        -- Line: 18
                        -- upvalues: TextChatService (upval), UserId (val), u12 (val)
                        return TextChatService:CanUsersWhisperAsync(UserId, u12)
                    end)
                    v1 = success and err

                    u35:debug("CanUsersChat: {}", (tostring(v1)))

                    v2 = v1
                else
                    v2 = false
                end

                if v2 then
                    u35:trace("Creating whisper TextChannel")
                    return (createWhisperChannel(a1, UserId, u12))
                end
            end

            return nil
        end
    end

    return WhisperChat
end