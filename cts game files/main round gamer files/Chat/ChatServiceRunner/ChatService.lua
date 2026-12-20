-- Script path: game:GetService("Chat").ChatServiceRunner.ChatService
-- Decompile time: 42.02 ms

local u0 = {0.05, 0.1, 0.2}
local v1 = {}
local RunService = game:GetService("RunService")
local Chat = game:GetService("Chat")

Chat:WaitForChild("ClientChatModules")

local Parent = script.Parent
local ClientChatModules_2 = Chat:WaitForChild("ClientChatModules")
local ErrorMessageTextColor = require(ClientChatModules_2:WaitForChild("ChatSettings")).ErrorMessageTextColor
    or Color3.fromRGB(245, 50, 50)
local u37 = {ChatColor = ErrorMessageTextColor}
local ChatConstants = require(ClientChatModules_2:WaitForChild("ChatConstants"))
local u53 = require(Parent:WaitForChild("ChatChannel"))
local Speaker = require(Parent:WaitForChild("Speaker"))
local Util = require(Parent:WaitForChild("Util"))
local u66 = nil

pcall(function() -- Line: 29; upvalues: u66 (ref)
    u66 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

u66 = u66 or {}

if not u66.FormatMessageToSend or not u66.LocalizeFormattedMessage then
    function u66.FormatMessageToSend(a1, a2, a3) -- Line: 33
        return a3
    end
end

local function allSpaces(a1) -- Line: 36
    return string.len((string.gsub(a1, " ", ""))) == 0
end

local u79 = {}
u79.__index = u79

function u79.AddChannel(a1, a2, a3) -- Line: 44; upvalues: u66 (ref), u53 (val), ChatConstants (val)
    if a1.ChatChannels[a2:lower()] then
        error(string.format("Channel %q alrady exists.", a2))
    end

    local v1 = u53.new(a1, a2)
    a1.ChatChannels[a2:lower()] = v1
    local HighPriority = ChatConstants.HighPriority

    v1:RegisterProcessCommandsFunction(
        "default_commands",
        function(a1_2, a2_2) -- Line: 49; upvalues: a1 (val), a2 (val), u66 (upval)
            if a2_2:lower() ~= "/leave" then
                return false
            end

            local Channel = a1:GetChannel(a2)
            local Speaker = a1:GetSpeaker(a1_2)

            if Channel and Speaker then
                if not Channel.Leavable then
                    Speaker:SendSystemMessage(u66:FormatMessageToSend("GameChat_ChatService_CannotLeaveChannel", "You cannot leave this channel."), a2)
                else
                    Speaker:LeaveChannel(a2)
                    Speaker:SendSystemMessage(u66:FormatMessageToSend("GameChat_ChatService_YouHaveLeftChannel", string.format("You have left channel '%s'", a2), "RBX_NAME", a2), "System")
                end
            end

            return true
        end,
        HighPriority
    )

    local success, err = pcall(function() -- Line: 77; upvalues: a1 (val), a2 (val)
        a1.eChannelAdded:Fire(a2)
    end)

    if not success and err then
        print("Error addding channel: " .. err)
    end

    if a3 ~= nil then
        v1.AutoJoin = a3

        if a3 then
            for k, v in pairs(a1.Speakers) do
                v:JoinChannel(a2)
            end
        end
    end

    return v1
end

function u79.RemoveChannel(a1, a2) -- Line: 94
    if not a1.ChatChannels[a2:lower()] then
        warn(string.format("Channel %q does not exist.", a2))
        return
    end

    local Name = a1.ChatChannels[a2:lower()].Name
    a1.ChatChannels[a2:lower()]:InternalDestroy()

    a1.ChatChannels[(a2:lower())] = nil
    local success, err = pcall(function() -- Line: 101; upvalues: a1 (val), Name (val)
        a1.eChannelRemoved:Fire(Name)
    end)

    if not success and err then
        print("Error removing channel: " .. err)
    end
end

function u79:GetChannel(a2) -- Line: 110
    return self.ChatChannels[a2:lower()]
end

function u79.AddSpeaker(a1, a2) -- Line: 114; upvalues: Speaker (val)
    if a1.Speakers[a2:lower()] then
        error("Speaker \"" .. a2 .. "\" already exists!")
    end

    local v1 = Speaker.new(a1, a2)
    a1.Speakers[a2:lower()] = v1
    local success, err = pcall(function() -- Line: 122; upvalues: a1 (val), a2 (val)
        a1.eSpeakerAdded:Fire(a2)
    end)

    if not success and err then
        print("Error adding speaker: " .. err)
    end

    return v1
end

function u79:InternalUnmuteSpeaker(a2) -- Line: 130
    for k, v in pairs(self.ChatChannels) do
        if v:IsSpeakerMuted(a2) then
            v:UnmuteSpeaker(a2)
        end
    end
end

function u79.RemoveSpeaker(a1, a2) -- Line: 138
    if not a1.Speakers[a2:lower()] then
        warn("Speaker \"" .. a2 .. "\" does not exist!")
        return
    end

    local Name = a1.Speakers[a2:lower()].Name
    a1:InternalUnmuteSpeaker(Name)
    a1.Speakers[a2:lower()]:InternalDestroy()

    a1.Speakers[(a2:lower())] = nil
    local success, err = pcall(function() -- Line: 147; upvalues: a1 (val), Name (val)
        a1.eSpeakerRemoved:Fire(Name)
    end)

    if not success and err then
        print("Error removing speaker: " .. err)
    end
end

function u79:GetSpeaker(a2) -- Line: 157
    return self.Speakers[a2:lower()]
end

function u79.GetSpeakerByUserOrDisplayName(a1, a2) -- Line: 161
    local v1 = a1.Speakers[a2:lower()]

    if v1 then
        return v1
    end

    for k, v in pairs(a1.Speakers) do
        v1 = v:GetPlayer()

        if v1 and (v1.DisplayName:lower()) == a2:lower() then
            return v
        end
    end
end

function u79.GetChannelList(a1) -- Line: 177
    local v1 = {}

    for k, v in pairs(a1.ChatChannels) do
        if not v.Private then
            table.insert(v1, v.Name)
        end
    end

    return v1
end

function u79.GetAutoJoinChannelList(a1) -- Line: 187
    local v1 = {}

    for k, v in pairs(a1.ChatChannels) do
        if v.AutoJoin then
            table.insert(v1, v)
        end
    end

    return v1
end

function u79.GetSpeakerList(a1) -- Line: 197
    local v1 = {}

    for k, v in pairs(a1.Speakers) do
        table.insert(v1, v.Name)
    end

    return v1
end

function u79.SendGlobalSystemMessage(a1, a2) -- Line: 205
    for k, v in pairs(a1.Speakers) do
        v:SendSystemMessage(a2, nil)
    end
end

function u79.RegisterFilterMessageFunction(a1, a2, a3, a4) -- Line: 211
    if a1.FilterMessageFunctions:HasFunction(a2) then
        error(string.format("FilterMessageFunction '%s' already exists", a2))
    end

    a1.FilterMessageFunctions:AddFunction(a2, a3, a4)
end

function u79.FilterMessageFunctionExists(a1, a2) -- Line: 218
    return a1.FilterMessageFunctions:HasFunction(a2)
end

function u79.UnregisterFilterMessageFunction(a1, a2) -- Line: 222
    if not a1.FilterMessageFunctions:HasFunction(a2) then
        error(string.format("FilterMessageFunction '%s' does not exists", a2))
    end

    a1.FilterMessageFunctions:RemoveFunction(a2)
end

function u79:RegisterProcessCommandsFunction(a2, a3, a4) -- Line: 229
    if self.ProcessCommandsFunctions:HasFunction(a2) then
        error(string.format("ProcessCommandsFunction '%s' already exists", a2))
    end

    self.ProcessCommandsFunctions:AddFunction(a2, a3, a4)
end

function u79.ProcessCommandsFunctionExists(a1, a2) -- Line: 236
    return a1.ProcessCommandsFunctions:HasFunction(a2)
end

function u79.UnregisterProcessCommandsFunction(a1, a2) -- Line: 240
    if not a1.ProcessCommandsFunctions:HasFunction(a2) then
        error(string.format("ProcessCommandsFunction '%s' does not exist", a2))
    end

    a1.ProcessCommandsFunctions:RemoveFunction(a2)
end

local u108 = 0
local u109 = 0
local u110 = 0

function u79:InternalNotifyFilterIssue()
    -- Line: 250
    -- upvalues: u109 (ref), u110 (ref), u108 (ref), u66 (ref), u37 (val)
    if 60 < tick() - u109 then
        u110 = 0
    end

    u110 = u110 + 1
    u109 = tick()

    if u110 >= 3 and 60 < tick() - u108 then
        u108 = tick()
        local Channel = self:GetChannel("System")

        if Channel then
            Channel:SendSystemMessage(u66:FormatMessageToSend("GameChat_ChatService_ChatFilterIssues", "The chat filter is currently experiencing issues and messages may be slow to appear."), u37)
        end
    end
end

local u115 = {}

function u79.InternalApplyRobloxFilter(a1, a2, a3, a4)
    -- Line: 275
    -- upvalues: RunService (val), Chat (val), u0 (val), u115 (val)
    if RunService:IsServer() and not RunService:IsStudio() then
        local err, success, v1, v2
        local Speaker = a1:GetSpeaker(a2)
        local Speaker_2 = a4 and a1:GetSpeaker(a4)

        if Speaker == nil then
            return nil
        end

        local Player = Speaker:GetPlayer()
        local u31 = Speaker_2

        if u31 then
            u31 = Speaker_2:GetPlayer()
        end

        if Player == nil then
            return a3
        end

        if string.len((string.gsub(a3, " ", ""))) == 0 then
            return a3
        end

        local v3 = tick()
        local v4 = 0

        while true do
            success, err = pcall(function() -- Line: 298; upvalues: u31 (val), Chat (upval), a3 (val), Player (val)
                if u31 then
                    return Chat:FilterStringAsync(a3, Player, u31)
                end

                return Chat:FilterStringForBroadcast(a3, Player)
            end)

            if success then
                break
            end

            warn("Error filtering message:", err)

            v4 = v4 + 1

            if not (v4 > 3) and not (60 < tick() - v3) then
                v1 = u0[math.min(#u0, v4)]
                v2 = v1 + (math.random() * 2 - 1) * v1

                wait(v2)
                continue
            end

            a1:InternalNotifyFilterIssue()

            return nil
        end

        return err
    end

    if not u115[a3] then
        u115[a3] = true
        wait()
    end

    return a3
end

function u79.InternalApplyRobloxFilterNewAPI(a1, a2, a3, a4) -- Line: 332; upvalues: RunService (val)
    local v1 = RunService:IsServer() and not RunService:IsStudio()

    if not v1 then
        wait()
        return true, false, a3
    end

    local Speaker = a1:GetSpeaker(a2)

    if Speaker == nil then
        return false, nil, nil
    end

    local Player = Speaker:GetPlayer()

    if Player == nil or string.len((string.gsub(a3, " ", ""))) == 0 then
        return true, false, a3
    end

    local success, err = pcall(function() -- Line: 351; upvalues: a3 (val), Player (val), a4 (val)
        return ((game:GetService("TextService")):FilterStringAsync(a3, Player.UserId, a4))
    end)

    if success then
        return true, true, err
    end

    warn("Error filtering message:", a3, err)
    a1:InternalNotifyFilterIssue()

    return false, nil, nil
end

function u79.InternalDoMessageFilter(a1, a2, a3, a4) -- Line: 369
    local err, success

    for i, j, k in (a1.FilterMessageFunctions:GetIterator()) do
        success, err = pcall(function() -- Line: 373; upvalues: j (val), a2 (val), a3 (val), a4 (val)
            j(a2, a3, a4)
        end)

        if not success then
            warn(string.format("DoMessageFilter Function '%s' failed for reason: %s", i, err))
        end
    end
end

function u79.InternalDoProcessCommands(a1, a2, a3, a4) -- Line: 383
    local err, success

    for i, j, k in (a1.ProcessCommandsFunctions:GetIterator()) do
        success, err = pcall(function() -- Line: 387; upvalues: j (val), a2 (val), a3 (val), a4 (val)
            local v1 = j(a2, a3, a4)

            if type(v1) ~= "boolean" then
                error("Process command functions must return a bool")
            end

            return v1
        end)

        if not success then
            warn(string.format("DoProcessCommands Function '%s' failed for reason: %s", i, err))
        elseif err then
            return true
        end
    end

    return false
end

function u79.InternalGetUniqueMessageId(a1) -- Line: 405
    local MessageIdCounter = a1.MessageIdCounter
    a1.MessageIdCounter = MessageIdCounter + 1

    return MessageIdCounter
end

function u79.InternalAddSpeakerWithPlayerObject(a1, a2, a3, a4) -- Line: 411; upvalues: Speaker (val)
    if a1.Speakers[a2:lower()] then
        error("Speaker \"" .. a2 .. "\" already exists!")
    end

    local v1 = Speaker.new(a1, a2)
    v1:InternalAssignPlayerObject(a3)

    a1.Speakers[a2:lower()] = v1

    if a4 then
        local success, err = pcall(function() -- Line: 421; upvalues: a1 (val), a2 (val)
            a1.eSpeakerAdded:Fire(a2)
        end)

        if not success and err then
            print("Error adding speaker: " .. err)
        end
    end

    return v1
end

function u79.InternalFireSpeakerAdded(a1, a2) -- Line: 430
    local success, err = pcall(function() -- Line: 431; upvalues: a1 (val), a2 (val)
        a1.eSpeakerAdded:Fire(a2)
    end)

    if not success and err then
        print("Error firing speaker added: " .. err)
    end
end

function v1.new() -- Line: 437; upvalues: u79 (val), Util (val)
    local v1 = setmetatable(
        {},
        u79
    )
    v1.MessageIdCounter = 0
    v1.ChatChannels = {}
    v1.Speakers = {}
    v1.FilterMessageFunctions = Util:NewSortedFunctionContainer()
    v1.ProcessCommandsFunctions = Util:NewSortedFunctionContainer()
    v1.eChannelAdded = Instance.new("BindableEvent")
    v1.eChannelRemoved = Instance.new("BindableEvent")
    v1.eSpeakerAdded = Instance.new("BindableEvent")
    v1.eSpeakerRemoved = Instance.new("BindableEvent")
    v1.ChannelAdded = v1.eChannelAdded.Event
    v1.ChannelRemoved = v1.eChannelRemoved.Event
    v1.SpeakerAdded = v1.eSpeakerAdded.Event
    v1.SpeakerRemoved = v1.eSpeakerRemoved.Event
    v1.ChatServiceMajorVersion = 0
    v1.ChatServiceMinorVersion = 5

    return v1
end

return (v1.new())