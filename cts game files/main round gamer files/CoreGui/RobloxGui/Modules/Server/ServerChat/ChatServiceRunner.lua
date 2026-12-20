-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.ChatServiceRunner
-- Decompile time: 21.92 ms

local err, success_2
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local _script = script
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Chat = game:GetService("Chat")
local ChatService = require(_script:WaitForChild("ChatService"))
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local u37 = nil

pcall(function() -- Line: 20; upvalues: u37 (ref), Chat (val)
    u37 = require(Chat.ClientChatModules.ChatLocalization)
end)

u37 = u37 or {}
local u47 = ChatSettings.MaxChannelNameCheckLength or 50
local MaximumMessageLength = ChatSettings.MaximumMessageLength

if not u37.FormatMessageToSend or not u37.LocalizeFormattedMessage then
    function u37.FormatMessageToSend(a1, a2, a3) -- Line: 28
        return a3
    end
end

local u53 = {}
local DefaultChatSystemChatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")

if not DefaultChatSystemChatEvents then
    DefaultChatSystemChatEvents = Instance.new("Folder")
    DefaultChatSystemChatEvents.Name = "DefaultChatSystemChatEvents"
    DefaultChatSystemChatEvents.Archivable = false
    DefaultChatSystemChatEvents.Parent = ReplicatedStorage
end

local function validateMessageLength(a1) -- Line: 43; upvalues: MaximumMessageLength (val)
    local v1 = a1:len()

    if MaximumMessageLength * 6 < v1
        or utf8.len(a1) == nil
        or MaximumMessageLength < (utf8.len(utf8.nfcnormalize(a1))) then
        return false
    end

    return true
end

local function validateChannelNameLength(a1) -- Line: 59; upvalues: u47 (val)
    local v1 = a1:len()

    if u47 * 6 < v1
        or utf8.len(a1) == nil
        or u47 < (utf8.len(utf8.nfcnormalize(a1))) then
        return false
    end

    return true
end

local function emptyFunction() -- Line: 77
end

local function GetObjectWithNameAndType(a1, a2, a3) -- Line: 81
    for k, v in pairs(a1:GetChildren()) do
        if v:IsA(a3) and v.Name == a2 then
            return v
        end
    end

    return nil
end

local function CreateIfDoesntExist(a1, a2, a3) -- Line: 91; upvalues: GetObjectWithNameAndType (val), u53 (val)
    local v1 = GetObjectWithNameAndType(a1, a2, a3)

    if not v1 then
        v1 = Instance.new(a3)
        v1.Name = a2
        v1.Parent = a1
    end

    u53[a2] = v1

    return v1
end

local function CreateEventIfItDoesntExist(a1, a2)
    -- Line: 104
    -- upvalues: GetObjectWithNameAndType (val), u53 (val), emptyFunction (val)
    local v1 = GetObjectWithNameAndType(a1, a2, "RemoteEvent")

    if not v1 then
        v1 = Instance.new("RemoteEvent")
        v1.Name = a2
        v1.Parent = a1
    end

    u53[a2] = v1
    v1.OnServerEvent:Connect(emptyFunction)

    return v1
end

local v1 = DefaultChatSystemChatEvents
local v2 = GetObjectWithNameAndType(v1, "OnNewMessage", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "OnNewMessage"
    v2.Parent = v1
end

u53.OnNewMessage = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "OnMessageDoneFiltering", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "OnMessageDoneFiltering"
    v2.Parent = v1
end

u53.OnMessageDoneFiltering = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "OnNewSystemMessage", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "OnNewSystemMessage"
    v2.Parent = v1
end

u53.OnNewSystemMessage = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "OnChannelJoined", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "OnChannelJoined"
    v2.Parent = v1
end

u53.OnChannelJoined = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "OnChannelLeft", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "OnChannelLeft"
    v2.Parent = v1
end

u53.OnChannelLeft = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "OnMuted", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "OnMuted"
    v2.Parent = v1
end

u53.OnMuted = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "OnUnmuted", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "OnUnmuted"
    v2.Parent = v1
end

u53.OnUnmuted = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "OnMainChannelSet", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "OnMainChannelSet"
    v2.Parent = v1
end

u53.OnMainChannelSet = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "ChannelNameColorUpdated", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "ChannelNameColorUpdated"
    v2.Parent = v1
end

u53.ChannelNameColorUpdated = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "SayMessageRequest", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "SayMessageRequest"
    v2.Parent = v1
end

u53.SayMessageRequest = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "SetBlockedUserIdsRequest", "RemoteEvent")

if not v2 then
    v2 = Instance.new("RemoteEvent")
    v2.Name = "SetBlockedUserIdsRequest"
    v2.Parent = v1
end

u53.SetBlockedUserIdsRequest = v2
v2.OnServerEvent:Connect(emptyFunction)

v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "GetInitDataRequest", "RemoteFunction")

if not v2 then
    v2 = Instance.new("RemoteFunction")
    v2.Name = "GetInitDataRequest"
    v2.Parent = v1
end

u53.GetInitDataRequest = v2
v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "MutePlayerRequest", "RemoteFunction")

if not v2 then
    v2 = Instance.new("RemoteFunction")
    v2.Name = "MutePlayerRequest"
    v2.Parent = v1
end

u53.MutePlayerRequest = v2
v1 = DefaultChatSystemChatEvents
v2 = GetObjectWithNameAndType(v1, "UnMutePlayerRequest", "RemoteFunction")

if not v2 then
    v2 = Instance.new("RemoteFunction")
    v2.Name = "UnMutePlayerRequest"
    v2.Parent = v1
end

u53.UnMutePlayerRequest = v2
local u355 = u53

local function CreatePlayerSpeakerObject(a1) -- Line: 128; upvalues: ChatService (val), u355 (ref)
    local Name

    if ChatService:GetSpeaker(a1.Name) then
        ChatService:RemoveSpeaker(a1.Name)
    end

    local u19 = ChatService:InternalAddSpeakerWithPlayerObject(a1.Name, a1, false)

    for k, v in pairs(ChatService:GetAutoJoinChannelList()) do
        Name = v.Name
        u19:JoinChannel(Name)
    end

    u19:InternalAssignEventFolder(u355)

    u19.ChannelJoined:connect(function(a1_2, a2)
        -- Line: 145
        -- upvalues: ChatService (upval), u19 (ref), u355 (upval), a1 (val)
        local v1 = nil
        local ChannelNameColor = nil
        local Channel = ChatService:GetChannel(a1_2)

        if Channel then
            v1 = Channel:GetHistoryLogForSpeaker(u19)
            ChannelNameColor = Channel.ChannelNameColor
        end

        u355.OnChannelJoined:FireClient(a1, a1_2, a2, v1, ChannelNameColor)
    end)

    u19.Muted:connect(function(a1_2, a2, a3) -- Line: 157; upvalues: u355 (upval), a1 (val)
        u355.OnMuted:FireClient(a1, a1_2, a2, a3)
    end)

    u19.Unmuted:connect(function(a1_2) -- Line: 161; upvalues: u355 (upval), a1 (val)
        u355.OnUnmuted:FireClient(a1, a1_2)
    end)

    ChatService:InternalFireSpeakerAdded(u19.Name)
end

u355.SayMessageRequest.OnServerEvent:connect(function(a1, a2, a3)
    -- Line: 168
    -- upvalues: validateMessageLength (val), validateChannelNameLength (val), ChatService (val)
    if type(a2) ~= "string"
        or not validateMessageLength(a2)
        or type(a3) ~= "string"
        or not validateChannelNameLength(a3) then
        return
    end

    local Speaker = ChatService:GetSpeaker(a1.Name)

    if Speaker then
        return Speaker:SayMessage(a2, a3)
    end

    return nil
end)

function u355.MutePlayerRequest.OnServerInvoke(a1, a2) -- Line: 189; upvalues: ChatService (val)
    if type(a2) ~= "string" then
        return
    end

    local Speaker = ChatService:GetSpeaker(a1.Name)

    if Speaker then
        local Speaker_2 = ChatService:GetSpeaker(a2)

        if Speaker_2 then
            Speaker:AddMutedSpeaker(Speaker_2.Name)
            return true
        end
    end

    return false
end

function u355.UnMutePlayerRequest.OnServerInvoke(a1, a2) -- Line: 205; upvalues: ChatService (val)
    if type(a2) ~= "string" then
        return
    end

    local Speaker = ChatService:GetSpeaker(a1.Name)

    if Speaker then
        local Speaker_2 = ChatService:GetSpeaker(a2)

        if Speaker_2 then
            Speaker:RemoveMutedSpeaker(Speaker_2.Name)
            return true
        end
    end

    return false
end

local u413 = {}

Players.PlayerAdded:connect(function(a1) -- Line: 224; upvalues: u413 (val), ChatService (val)
    local Speaker, v1
    local v2 = a1

    for k, v in pairs(u413) do
        Speaker = ChatService:GetSpeaker(k.Name)

        if Speaker then
            v1 = #v

            for i = 1, v1 do
                if v[i] == v2.UserId then
                    Speaker:AddMutedSpeaker(v2.Name)
                end
            end
        end
    end
end)

Players.PlayerRemoving:connect(function(a1) -- Line: 238; upvalues: u413 (val)
    u413[a1] = nil
end)

u355.SetBlockedUserIdsRequest.OnServerEvent:Connect(function(a1, a2)
    -- Line: 242
    -- upvalues: ChatService (val), Players (val), u413 (val)
    if type(a2) ~= "table" then
        return
    end

    local v1 = {}
    local Speaker = ChatService:GetSpeaker(a1.Name)

    if Speaker then
        local PlayerByUserId
        local v2 = a2

        for i = 1, (math.min(#a2, 50)) do
            if type(v2[i]) == "number" then
                table.insert(v1, v2[i])

                PlayerByUserId = Players:GetPlayerByUserId(v2[i])

                if PlayerByUserId then
                    Speaker:AddMutedSpeaker(PlayerByUserId.Name)
                end
            end
        end

        u413[a1] = v1
    end
end)

function u355.GetInitDataRequest.OnServerInvoke(a1)
    -- Line: 268
    -- upvalues: ChatService (val), CreatePlayerSpeakerObject (val)
    local Channel, HistoryLogForSpeaker, Speaker_2, WelcomeMessageForSpeaker, v1
    local Speaker = ChatService:GetSpeaker(a1.Name)

    if not Speaker or not Speaker:GetPlayer() then
        CreatePlayerSpeakerObject(a1)

        Speaker = ChatService:GetSpeaker(a1.Name)
    end

    local v2 = {Channels = {}, SpeakerExtraData = {}}

    for k, v in pairs(Speaker:GetChannelList()) do
        Channel = ChatService:GetChannel(v)

        if Channel then
            v1 = {}
            WelcomeMessageForSpeaker = Channel:GetWelcomeMessageForSpeaker(Speaker)
            HistoryLogForSpeaker = Channel:GetHistoryLogForSpeaker(Speaker)
            v1[1] = v
            v1[2] = WelcomeMessageForSpeaker
            v1[3] = HistoryLogForSpeaker
            v1[4] = Channel.ChannelNameColor

            table.insert(v2.Channels, v1)
        end
    end

    for k2, i in pairs(ChatService:GetSpeakerList()) do
        Speaker_2 = ChatService:GetSpeaker(i)
        v2.SpeakerExtraData[i] = Speaker_2.ExtraData
    end

    return v2
end

local function DoJoinCommand(a1, a2, a3) -- Line: 302; upvalues: ChatService (val), u37 (ref)
    local Speaker = ChatService:GetSpeaker(a1)
    local Channel = ChatService:GetChannel(a2)

    if Speaker then
        if Channel then
            if not Channel.Joinable then
                Speaker:SendSystemMessage(u37:FormatMessageToSend("GameChat_ChatServiceRunner_YouCannotJoinChannel", "You cannot join channel '" .. a2 .. "'.", "RBX_NAME", a2), a3)
                return
            end

            if not Speaker:IsInChannel(Channel.Name) then
                Speaker:JoinChannel(Channel.Name)
                return
            end

            Speaker:SetMainChannel(Channel.Name)
            Speaker:SendSystemMessage(u37:FormatMessageToSend("GameChat_SwitchChannel_NowInChannel", string.format("You are now chatting in channel: '%s'", Channel.Name), "RBX_NAME", Channel.Name), Channel.Name)

            return
        end

        Speaker:SendSystemMessage(u37:FormatMessageToSend("GameChat_ChatServiceRunner_ChannelDoesNotExist", "Channel '" .. a2 .. "' does not exist.", "RBX_NAME", a2), a3)
    end
end

local function DoLeaveCommand(a1, a2, a3) -- Line: 339; upvalues: ChatService (val), u37 (ref)
    local Speaker = ChatService:GetSpeaker(a1)
    local Channel = ChatService:GetChannel(a2)

    if Speaker then
        if Speaker:IsInChannel(a2) then
            if not Channel.Leavable then
                Speaker:SendSystemMessage(u37:FormatMessageToSend("GameChat_ChatServiceRunner_YouCannotLeaveChannel", "You cannot leave channel '" .. a2 .. "'.", "RBX_NAME", a2), a3)
                return
            end

            Speaker:LeaveChannel(Channel.Name)
            Speaker:SendSystemMessage(u37:FormatMessageToSend("GameChat_ChatService_YouHaveLeftChannel", string.format("You have left channel '%s'", a2), "RBX_NAME", Channel.Name), "System")

            return
        end

        Speaker:SendSystemMessage(u37:FormatMessageToSend("GameChat_ChatServiceRunner_YouAreNotInChannel", "You are not in channel '" .. a2 .. "'.", "RBX_NAME", a2), a3)
    end
end

ChatService:RegisterProcessCommandsFunction(
    "default_commands",
    function(a1, a2, a3) -- Line: 372; upvalues: DoJoinCommand (val), DoLeaveCommand (val)
        if string.sub(a2, 1, 6):lower() == "/join " then
            DoJoinCommand(a1, string.sub(a2, 7), a3)
            return true
        end

        if string.sub(a2, 1, 3):lower() == "/j " then
            DoJoinCommand(a1, string.sub(a2, 4), a3)
            return true
        end

        if string.sub(a2, 1, 7):lower() == "/leave " then
            DoLeaveCommand(a1, string.sub(a2, 8), a3)
            return true
        end

        if string.sub(a2, 1, 3):lower() ~= "/l " then
            return false
        end

        DoLeaveCommand(a1, string.sub(a2, 4), a3)

        return true
    end
)

if ChatSettings.GeneralChannelName and ChatSettings.GeneralChannelName ~= "" then
    local v3 = ChatService:AddChannel(ChatSettings.GeneralChannelName)
    v3.Leavable = false
    v3.AutoJoin = true

    v3:RegisterGetWelcomeMessageFunction(function(a1) -- Line: 396; upvalues: RunService (val), Chat (val)
        if RunService:IsStudio() then
            return nil
        end

        local Player = a1:GetPlayer()

        if Player then
            local success, err = pcall(function() -- Line: 402; upvalues: Chat (upval), Player (val)
                return Chat:CanUserChatAsync(Player.UserId)
            end)

            if success and not err then
                return ""
            end
        end
    end)
end

local u542 = ChatService:AddChannel("System")
u542.Leavable = false
u542.AutoJoin = true
u542.WelcomeMessage = u37:FormatMessageToSend("GameChat_ChatServiceRunner_SystemChannelWelcomeMessage", "This channel is for system and game notifications.")

u542.SpeakerJoined:connect(function(a1) -- Line: 419; upvalues: u542 (val)
    u542:MuteSpeaker(a1)
end)

local function TryRunModule(a1) -- Line: 424; upvalues: ChatService (val)
    if a1:IsA("ModuleScript") then
        local v1 = require(a1)

        if type(v1) == "function" then
            v1(ChatService)
        end
    end
end

local ChatModules = Chat:WaitForChild("ChatModules")

ChatModules.ChildAdded:connect(function(a1) -- Line: 434; upvalues: TryRunModule (val)
    local success, err = pcall(TryRunModule, a1)

    if not success and err then
        print("Error running module " .. a1.Name .. ": " .. err)
    end
end)

for k, v in pairs(ChatModules:GetChildren()) do
    success_2, err = pcall(TryRunModule, v)

    if not success_2 and err then
        print("Error running module " .. v.Name .. ": " .. err)
    end
end

Players.PlayerRemoving:connect(function(a1) -- Line: 448; upvalues: ChatService (val)
    if ChatService:GetSpeaker(a1.Name) then
        ChatService:RemoveSpeaker(a1.Name)
    end
end)