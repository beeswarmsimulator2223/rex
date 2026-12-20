-- Script path: game:GetService("Chat").ChatServiceRunner.ChatChannel
-- Decompile time: 63.24 ms

local success, err = pcall(function() -- Line: 3
    return UserSettings():IsUserFeatureEnabled("UserShouldMuteUnfilteredMessage")
end)
local u5 = success and err
local success_2, err_2 = pcall(function() -- Line: 8
    return UserSettings():IsUserFeatureEnabled("UserRemoveMessageOnTextFilterFailures")
end)
local u11 = success_2 and err_2
local v1 = {}
local Parent = script.Parent
local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local u47 = require(Parent:WaitForChild("Util"))
local u48 = nil

pcall(function() -- Line: 26; upvalues: u48 (ref)
    u48 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

u48 = u48 or {}

if not u48.FormatMessageToSend or not u48.LocalizeFormattedMessage then
    function u48.FormatMessageToSend(a1, a2, a3) -- Line: 30
        return a3
    end
end

local u60 = {}
u60.__index = u60

function u60:SendSystemMessage(a2, a3) -- Line: 36
    local Name
    local u9 = self:InternalCreateMessageObject(a2, nil, true, a3)
    local success, err = pcall(function() -- Line: 39; upvalues: self (val), u9 (val)
        self.eMessagePosted:Fire(u9)
    end)

    if not success and err then
        print("Error posting message: " .. err)
    end

    self:InternalAddMessageToHistoryLog(u9)

    for k, v in pairs(self.Speakers) do
        Name = self.Name
        v:InternalSendSystemMessage(u9, Name)
    end

    return u9
end

function u60:SendSystemMessageToSpeaker(a2, a3, a4) -- Line: 53; upvalues: RunService (val)
    local v1 = self.Speakers[a3]

    if v1 then
        v1:InternalSendSystemMessage(self:InternalCreateMessageObject(a2, nil, true, a4), self.Name)
        return
    end

    if RunService:IsStudio() then
        warn(string.format("Speaker '%s' is not in channel '%s' and cannot be sent a system message", a3, self.Name))
    end
end

function u60:SendMessageObjToFilters(a2, a3, a4) -- Line: 63
    local Message = a3.Message
    a3.Message = a2

    self:InternalDoMessageFilter(a4.Name, a3, self.Name)
    self.ChatService:InternalDoMessageFilter(a4.Name, a3, self.Name)

    local Message_2 = a3.Message
    a3.Message = Message

    return Message_2
end

function u60.CanCommunicateByUserId(a1, a2, a3) -- Line: 73; upvalues: RunService (val), Chat (val)
    if RunService:IsStudio() then
        return true
    end

    if a2 ~= 0 and a3 ~= 0 then
        local success, err = pcall(function() -- Line: 81; upvalues: Chat (upval), a2 (val), a3 (val)
            return Chat:CanUsersChatAsync(a2, a3)
        end)
        return success and err
    end

    return true
end

function u60:CanCommunicate(a2, a3) -- Line: 87
    local Player = a2:GetPlayer()
    local Player_2 = a3:GetPlayer()

    if Player and Player_2 then
        return self:CanCommunicateByUserId(Player.UserId, Player_2.UserId)
    end

    return true
end

function u60.SendMessageToSpeaker(a1, a2, a3, a4, a5) -- Line: 96; upvalues: RunService (val)
    local v1 = a1.Speakers[a3]
    local Speaker = a1.ChatService:GetSpeaker(a4)

    if v1 and Speaker then
        if v1:IsSpeakerMuted(a4) or not a1:CanCommunicate(v1, Speaker) then
            return
        end

        local v2 = a1:InternalCreateMessageObject(a2, a4, a3 == a4, a5)
        local v3 = a1:SendMessageObjToFilters(a2, v2, a4)

        v1:InternalSendMessage(v2, a1.Name)

        local v4, v5, v6 = a1.ChatService:InternalApplyRobloxFilterNewAPI(v2.FromSpeaker, v3, a1.Private and Enum.TextFilterContext.PrivateChat or Enum.TextFilterContext.PublicChat)

        if not v4 then
            return
        end

        v2.FilterResult = v6
        v2.IsFilterResult = v5
        v2.IsFiltered = true

        v1:InternalSendFilteredMessageWithFilterResult(v2, a1.Name)

        return
    end

    if RunService:IsStudio() then
        warn(string.format("Speaker '%s' is not in channel '%s' and cannot be sent a message", a3, a1.Name))
    end
end

function u60.KickSpeaker(a1, a2, a3) -- Line: 131
    local v1, v2
    local Speaker = a1.ChatService:GetSpeaker(a2)

    if not Speaker then
        error("Speaker \"" .. a2 .. "\" does not exist!")
    end

    local NameForDisplay = Speaker:GetNameForDisplay()

    if not a3 then
        v1 = string.format("You were kicked from '%s'", a1.Name)
        v2 = string.format("%s was kicked", NameForDisplay)
    else
        v1 = string.format("You were kicked from '%s' for the following reason(s): %s", a1.Name, a3)
        v2 = string.format("%s was kicked for the following reason(s): %s", NameForDisplay, a3)
    end

    a1:SendSystemMessageToSpeaker(v1, a2)
    Speaker:LeaveChannel(a1.Name)
    a1:SendSystemMessage(v2)
end

function u60.MuteSpeaker(a1, a2, a3, a4) -- Line: 154
    local Speaker_2 = a1.ChatService:GetSpeaker(a2)

    if not Speaker_2 then
        error("Speaker \"" .. a2 .. "\" does not exist!")
    end

    local Mutes = a1.Mutes
    local v1 = a2:lower()
    Mutes[v1] = if a4 == 0 then 0 else if a4 ~= nil then os.time() + a4 else 0

    if a3 then
        a1:SendSystemMessage((string.format("%s was muted for the following reason(s): %s", Speaker_2:GetNameForDisplay(), a3)))
    end

    local success, err = pcall(function() -- Line: 168; upvalues: a1 (val), a2 (val), a3 (val), a4 (val)
        a1.eSpeakerMuted:Fire(a2, a3, a4)
    end)

    if not success and err then
        print("Error mutting speaker: " .. err)
    end

    local Speaker = a1.ChatService:GetSpeaker(a2)

    if Speaker then
        local success_2, err_2 = pcall(function() -- Line: 175; upvalues: Speaker (val), a1 (val), a3 (val), a4 (val)
            Speaker.eMuted:Fire(a1.Name, a3, a4)
        end)

        if not success_2 and err_2 then
            print("Error mutting speaker: " .. err_2)
        end
    end
end

function u60:UnmuteSpeaker(a2) -- Line: 183
    if not self.ChatService:GetSpeaker(a2) then
        error("Speaker \"" .. a2 .. "\" does not exist!")
    end

    self.Mutes[(a2:lower())] = nil
    local success, err = pcall(function() -- Line: 191; upvalues: self (val), a2 (val)
        self.eSpeakerUnmuted:Fire(a2)
    end)

    if not success and err then
        print("Error unmuting speaker: " .. err)
    end

    local Speaker = self.ChatService:GetSpeaker(a2)

    if Speaker then
        local success_2, err_2 = pcall(function() -- Line: 198; upvalues: Speaker (val), self (val)
            Speaker.eUnmuted:Fire(self.Name)
        end)

        if not success_2 and err_2 then
            print("Error unmuting speaker: " .. err_2)
        end
    end
end

function u60:IsSpeakerMuted(a2) -- Line: 205
    return self.Mutes[a2:lower()] ~= nil
end

function u60.GetSpeakerList(a1) -- Line: 209
    local v1 = {}

    for k, v in pairs(a1.Speakers) do
        table.insert(v1, v.Name)
    end

    return v1
end

function u60.RegisterFilterMessageFunction(a1, a2, a3, a4) -- Line: 217
    if a1.FilterMessageFunctions:HasFunction(a2) then
        error(string.format("FilterMessageFunction '%s' already exists", a2))
    end

    a1.FilterMessageFunctions:AddFunction(a2, a3, a4)
end

function u60.FilterMessageFunctionExists(a1, a2) -- Line: 224
    return a1.FilterMessageFunctions:HasFunction(a2)
end

function u60.UnregisterFilterMessageFunction(a1, a2) -- Line: 228
    if not a1.FilterMessageFunctions:HasFunction(a2) then
        error(string.format("FilterMessageFunction '%s' does not exists", a2))
    end

    a1.FilterMessageFunctions:RemoveFunction(a2)
end

function u60.RegisterProcessCommandsFunction(a1, a2, a3, a4) -- Line: 235
    if a1.ProcessCommandsFunctions:HasFunction(a2) then
        error(string.format("ProcessCommandsFunction '%s' already exists", a2))
    end

    a1.ProcessCommandsFunctions:AddFunction(a2, a3, a4)
end

function u60.ProcessCommandsFunctionExists(a1, a2) -- Line: 242
    return a1.ProcessCommandsFunctions:HasFunction(a2)
end

function u60.UnregisterProcessCommandsFunction(a1, a2) -- Line: 246
    if not a1.ProcessCommandsFunctions:HasFunction(a2) then
        error(string.format("ProcessCommandsFunction '%s' does not exist", a2))
    end

    a1.ProcessCommandsFunctions:RemoveFunction(a2)
end

local function ShallowCopy(a1) -- Line: 253
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = v
    end

    return v1
end

function u60.GetHistoryLog(a1) -- Line: 261
    local v1 = {}

    for k, v in pairs(a1.ChatHistory) do
        v1[k] = v
    end

    return v1
end

function u60.GetHistoryLogForSpeaker(a1, a2) -- Line: 265; upvalues: ChatConstants (val)
    local FilterResult, v1, v2
    local UserId = -1
    local Player = a2:GetPlayer()

    if Player then
        UserId = Player.UserId
    end

    local v3 = {}
    local v4 = #a1.ChatHistory
    local v5 = a1

    for i = 1, v4 do
        if v5:CanCommunicateByUserId(UserId, v5.ChatHistory[i].SpeakerUserId) then
            v1 = v5.ChatHistory[i]
            v2 = {}

            for k, v in pairs(v1) do
                v2[k] = v
            end

            if v2.MessageType == ChatConstants.MessageTypeDefault
                or v2.MessageType == ChatConstants.MessageTypeMeCommand then
                FilterResult = v2.FilterResult

                if not v2.IsFilterResult then
                    v2.Message = FilterResult
                elseif not Player then
                    v2.Message = FilterResult:GetNonChatStringForBroadcastAsync()
                else
                    v2.Message = FilterResult:GetChatForUserAsync(Player.UserId)
                end
            end

            table.insert(v3, v2)
        end
    end

    return v3
end

function u60.InternalDestroy(a1) -- Line: 297
    local Name

    for k, v in pairs(a1.Speakers) do
        Name = a1.Name
        v:LeaveChannel(Name)
    end

    a1.eDestroyed:Fire()
    a1.eDestroyed:Destroy()
    a1.eMessagePosted:Destroy()
    a1.eSpeakerJoined:Destroy()
    a1.eSpeakerLeft:Destroy()
    a1.eSpeakerMuted:Destroy()
    a1.eSpeakerUnmuted:Destroy()
end

function u60:InternalDoMessageFilter(a2, a3, a4) -- Line: 312
    local err, success

    for i, j, k in (self.FilterMessageFunctions:GetIterator()) do
        success, err = pcall(function() -- Line: 315; upvalues: j (val), a2 (val), a3 (val), a4 (val)
            j(a2, a3, a4)
        end)

        if not success then
            warn(string.format("DoMessageFilter Function '%s' failed for reason: %s", i, err))
        end
    end
end

function u60:InternalDoProcessCommands(a2, a3, a4) -- Line: 325
    local err, success

    for i, j, k in (self.ProcessCommandsFunctions:GetIterator()) do
        success, err = pcall(function() -- Line: 328; upvalues: j (val), a2 (val), a3 (val), a4 (val)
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

function u60.InternalPostMessage(a1, a2, a3, a4) -- Line: 346; upvalues: u48 (ref), Chat (val), u5 (ref), u11 (ref)
    local Name_10, Name_12, Name_13, Name_6, Name_7, Name_9, PrivateChat, err, success_2, u318, u54, v1, v2, v3, v4,
        v5, v6, v7, v8, v9

    if a1:InternalDoProcessCommands(a2.Name, a3, a1.Name) then
        return false
    end

    if a1.Mutes[a2.Name:lower()] == nil then
        u318 = a1:InternalCreateMessageObject(a3, a2.Name, false, a4)
        u318.Message = a3
        u54 = nil

        pcall(function() -- Line: 363; upvalues: u54 (ref), Chat (upval), u318 (ref)
            u54 = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnServerReceivingMessage, u318)
        end)

        u318.Message = nil

        if u54 then
            if u54.ShouldDeliver == false then
                return false
            end

            u318 = u54
        end

        v5 = a1:SendMessageObjToFilters(a3, u318, a2)
        v6 = {}
        v1 = a2

        for k12, i9 in pairs(a1.Speakers) do
            Name_10 = v1.Name

            if not i9:IsSpeakerMuted(Name_10) and a1:CanCommunicate(v1, i9) then
                table.insert(v6, i9.Name)

                if i9.Name ~= v1.Name then
                    Name_13 = a1.Name
                    i9:InternalSendMessage(u318, Name_13)
                else
                    v4 = {}

                    for k13, i10 in pairs(u318) do
                        v4[k13] = i10
                    end

                    if not u5 then
                        v4.Message = v5
                    else
                        v4.Message = string.rep("_", u318.MessageLengthUtf8 or u318.MessageLength)
                    end

                    v4.IsFiltered = true
                    Name_12 = a1.Name

                    i9:InternalSendMessage(v4, Name_12)
                end
            end
        end

        success_2, err = pcall(function() -- Line: 401; upvalues: a1 (val), u318 (ref)
            a1.eMessagePosted:Fire(u318)
        end)

        if not success_2 and err then
            print("Error posting message: " .. err)
        end

        PrivateChat = a1.Private and Enum.TextFilterContext.PrivateChat
            or Enum.TextFilterContext.PublicChat
        v9, v2, v3 = a1.ChatService:InternalApplyRobloxFilterNewAPI(u318.FromSpeaker, v5, PrivateChat)

        if v9 then
            u318.FilterResult = v3
            u318.IsFilterResult = v2
            u318.IsFiltered = true

            a1:InternalAddMessageToHistoryLog(u318)

            for k18, i15 in pairs(v6) do
                v3 = a1.Speakers[i15]

                if v3 then
                    Name_9 = a1.Name
                    v3:InternalSendFilteredMessageWithFilterResult(u318, Name_9)
                end
            end

            v2 = {}

            for k19, i16 in pairs(a1.Speakers) do
                Name_7 = v1.Name

                if not i16:IsSpeakerMuted(Name_7) and a1:CanCommunicate(v1, i16) then
                    v8 = false

                    for k20, i17 in pairs(v6) do
                        if i16.Name == i17 then
                            v8 = true
                            break
                        end
                    end

                    if not v8 then
                        table.insert(v2, i16.Name)
                    end
                end
            end

            for k21, i18 in pairs(v2) do
                v7 = a1.Speakers[i18]

                if v7 then
                    Name_6 = a1.Name
                    v7:InternalSendFilteredMessageWithFilterResult(u318, Name_6)
                end
            end

            return u318
        end

        if u11 then
            u318.IsFilterResult = false
            u318.FilterResult = ""
            u318.MessageLength = 0
            u318.IsFiltered = true

            a1:InternalAddMessageToHistoryLog(u318)

            for k14, i11 in pairs(v6) do
                v3 = a1.Speakers[i11]

                if v3 then
                    Name_9 = a1.Name
                    v3:InternalSendFilteredMessageWithFilterResult(u318, Name_9)
                end
            end

            v2 = {}

            for k15, i12 in pairs(a1.Speakers) do
                Name_7 = v1.Name

                if not i12:IsSpeakerMuted(Name_7) and a1:CanCommunicate(v1, i12) then
                    v8 = false

                    for k16, i13 in pairs(v6) do
                        if i12.Name == i13 then
                            v8 = true
                            break
                        end
                    end

                    if not v8 then
                        table.insert(v2, i12.Name)
                    end
                end
            end

            for k17, i14 in pairs(v2) do
                v7 = a1.Speakers[i14]

                if v7 then
                    Name_6 = a1.Name
                    v7:InternalSendFilteredMessageWithFilterResult(u318, Name_6)
                end
            end

            return u318
        end

        return false
    end

    local v10 = a1.Mutes[a2.Name:lower()]

    if v10 > 0 and v10 < os.time() then
        a1:UnmuteSpeaker(a2.Name)

        u318 = a1:InternalCreateMessageObject(a3, a2.Name, false, a4)
        u318.Message = a3
        u54 = nil

        pcall(function() -- Line: 363; upvalues: u54 (ref), Chat (upval), u318 (ref)
            u54 = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnServerReceivingMessage, u318)
        end)

        u318.Message = nil

        if u54 then
            if u54.ShouldDeliver == false then
                return false
            end

            u318 = u54
        end

        v5 = a1:SendMessageObjToFilters(a3, u318, a2)
        v6 = {}
        v1 = a2

        for k, v in pairs(a1.Speakers) do
            Name_10 = v1.Name

            if not v:IsSpeakerMuted(Name_10) and a1:CanCommunicate(v1, v) then
                table.insert(v6, v.Name)

                if v.Name ~= v1.Name then
                    Name_13 = a1.Name
                    v:InternalSendMessage(u318, Name_13)
                else
                    v4 = {}

                    for k2, i in pairs(u318) do
                        v4[k2] = i
                    end

                    if not u5 then
                        v4.Message = v5
                    else
                        v4.Message = string.rep("_", u318.MessageLengthUtf8 or u318.MessageLength)
                    end

                    v4.IsFiltered = true
                    Name_12 = a1.Name

                    v:InternalSendMessage(v4, Name_12)
                end
            end
        end

        success_2, err = pcall(function() -- Line: 401; upvalues: a1 (val), u318 (ref)
            a1.eMessagePosted:Fire(u318)
        end)

        if not success_2 and err then
            print("Error posting message: " .. err)
        end

        PrivateChat = a1.Private and Enum.TextFilterContext.PrivateChat
            or Enum.TextFilterContext.PublicChat
        v9, v2, v3 = a1.ChatService:InternalApplyRobloxFilterNewAPI(u318.FromSpeaker, v5, PrivateChat)

        if v9 then
            u318.FilterResult = v3
            u318.IsFilterResult = v2
            u318.IsFiltered = true

            a1:InternalAddMessageToHistoryLog(u318)

            for k8, i5 in pairs(v6) do
                v3 = a1.Speakers[i5]

                if v3 then
                    Name_9 = a1.Name
                    v3:InternalSendFilteredMessageWithFilterResult(u318, Name_9)
                end
            end

            v2 = {}

            for k9, i6 in pairs(a1.Speakers) do
                Name_7 = v1.Name

                if not i6:IsSpeakerMuted(Name_7) and a1:CanCommunicate(v1, i6) then
                    v8 = false

                    for k10, i7 in pairs(v6) do
                        if i6.Name == i7 then
                            v8 = true
                            break
                        end
                    end

                    if not v8 then
                        table.insert(v2, i6.Name)
                    end
                end
            end

            for k11, i8 in pairs(v2) do
                v7 = a1.Speakers[i8]

                if v7 then
                    Name_6 = a1.Name
                    v7:InternalSendFilteredMessageWithFilterResult(u318, Name_6)
                end
            end

            return u318
        end

        if not u11 then
            return false
        end

        u318.IsFilterResult = false
        u318.FilterResult = ""
        u318.MessageLength = 0
        u318.IsFiltered = true

        a1:InternalAddMessageToHistoryLog(u318)

        for k3, j in pairs(v6) do
            v3 = a1.Speakers[j]

            if v3 then
                Name_9 = a1.Name
                v3:InternalSendFilteredMessageWithFilterResult(u318, Name_9)
            end
        end

        v2 = {}

        for k4, k5 in pairs(a1.Speakers) do
            Name_7 = v1.Name

            if not k5:IsSpeakerMuted(Name_7) and a1:CanCommunicate(v1, k5) then
                v8 = false

                for k6, n in pairs(v6) do
                    if k5.Name == n then
                        v8 = true
                        break
                    end
                end

                if not v8 then
                    table.insert(v2, k5.Name)
                end
            end
        end

        for k7, m in pairs(v2) do
            v7 = a1.Speakers[m]

            if v7 then
                Name_6 = a1.Name
                v7:InternalSendFilteredMessageWithFilterResult(u318, Name_6)
            end
        end

        return u318
    end

    a1:SendSystemMessageToSpeaker(u48:FormatMessageToSend("GameChat_ChatChannel_MutedInChannel", "You are muted and cannot talk in this channel"), a2.Name)

    return false
end

function u60.InternalAddSpeaker(a1, a2) -- Line: 461
    if a1.Speakers[a2.Name] then
        warn("Speaker \"" .. a2.name .. "\" is already in the channel!")
        return
    end

    a1.Speakers[a2.Name] = a2
    local success, err = pcall(function() -- Line: 468; upvalues: a1 (val), a2 (val)
        a1.eSpeakerJoined:Fire(a2.Name)
    end)

    if not success and err then
        print("Error removing channel: " .. err)
    end
end

function u60.InternalRemoveSpeaker(a1, a2) -- Line: 474
    if not a1.Speakers[a2.Name] then
        warn("Speaker \"" .. a2.name .. "\" is not in the channel!")
        return
    end

    a1.Speakers[a2.Name] = nil
    local success, err = pcall(function() -- Line: 481; upvalues: a1 (val), a2 (val)
        a1.eSpeakerLeft:Fire(a2.Name)
    end)

    if not success and err then
        print("Error removing speaker: " .. err)
    end
end

function u60:InternalRemoveExcessMessagesFromLog() -- Line: 487
    local remove = table.remove

    while true do
        if not (self.MaxHistory < #self.ChatHistory) then
            break
        end

        remove(self.ChatHistory, 1)
    end
end

function u60:InternalAddMessageToHistoryLog(a2) -- Line: 494
    table.insert(self.ChatHistory, a2)
    self:InternalRemoveExcessMessagesFromLog()
end

function u60.GetMessageType(a1, a2, a3) -- Line: 500; upvalues: ChatConstants (val)
    if a3 == nil then
        return ChatConstants.MessageTypeSystem
    end

    return ChatConstants.MessageTypeDefault
end

function u60:InternalCreateMessageObject(a2, a3, a4, a5) -- Line: 507; upvalues: ChatSettings (val)
    local MessageType = self:GetMessageType(a2, a3)
    local UserId = -1
    local v1 = nil
    local v2 = nil

    if a3 then
        v2 = self.ChatService:GetSpeaker(a3)

        if v2 then
            local Player = v2:GetPlayer()

            if not Player then
                UserId = 0
            else
                UserId = Player.UserId

                if ChatSettings.PlayerDisplayNamesEnabled then
                    v1 = v2:GetNameForDisplay()
                end
            end
        end
    end

    local v3 = {
        ID = self.ChatService:InternalGetUniqueMessageId(),
        FromSpeaker = a3,
        SpeakerDisplayName = v1,
        SpeakerUserId = UserId,
        OriginalChannel = self.Name,
        MessageLength = string.len(a2),
        MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(a2)),
        MessageType = MessageType,
        IsFiltered = a4,
    }
    v3.Message = a4 and a2 or nil
    v3.Time = os.time()
    v3.ExtraData = {}

    if v2 then
        for k, v in pairs(v2.ExtraData) do
            v3.ExtraData[k] = v
        end
    end

    if a5 then
        for k2, i in pairs(a5) do
            v3.ExtraData[k2] = i
        end
    end

    return v3
end

function u60.SetChannelNameColor(a1, a2) -- Line: 562
    local Name
    a1.ChannelNameColor = a2

    for k, v in pairs(a1.Speakers) do
        Name = a1.Name
        v:UpdateChannelNameColor(Name, a2)
    end
end

function u60.GetWelcomeMessageForSpeaker(a1, a2) -- Line: 569
    if a1.GetWelcomeMessageFunction then
        local v1 = a1.GetWelcomeMessageFunction(a2)

        if v1 then
            return v1
        end
    end

    return a1.WelcomeMessage
end

function u60.RegisterGetWelcomeMessageFunction(a1, a2) -- Line: 579
    if type(a2) ~= "function" then
        error("RegisterGetWelcomeMessageFunction must be called with a function.")
    end

    a1.GetWelcomeMessageFunction = a2
end

function u60.UnRegisterGetWelcomeMessageFunction(a1) -- Line: 586
    a1.GetWelcomeMessageFunction = nil
end

function v1.new(a1, a2, a3, a4) -- Line: 590; upvalues: u60 (val), u47 (val)
    local v1 = setmetatable(
        {},
        u60
    )
    v1.ChatService = a1
    v1.Name = a2
    v1.WelcomeMessage = a3 or ""
    v1.GetWelcomeMessageFunction = nil
    v1.ChannelNameColor = a4
    v1.Joinable = true
    v1.Leavable = true
    v1.AutoJoin = false
    v1.Private = false
    v1.Speakers = {}
    v1.Mutes = {}
    v1.MaxHistory = 200
    v1.HistoryIndex = 0
    v1.ChatHistory = {}
    v1.FilterMessageFunctions = u47:NewSortedFunctionContainer()
    v1.ProcessCommandsFunctions = u47:NewSortedFunctionContainer()
    v1.eDestroyed = Instance.new("BindableEvent")
    v1.eMessagePosted = Instance.new("BindableEvent")
    v1.eSpeakerJoined = Instance.new("BindableEvent")
    v1.eSpeakerLeft = Instance.new("BindableEvent")
    v1.eSpeakerMuted = Instance.new("BindableEvent")
    v1.eSpeakerUnmuted = Instance.new("BindableEvent")
    v1.MessagePosted = v1.eMessagePosted.Event
    v1.SpeakerJoined = v1.eSpeakerJoined.Event
    v1.SpeakerLeft = v1.eSpeakerLeft.Event
    v1.SpeakerMuted = v1.eSpeakerMuted.Event
    v1.SpeakerUnmuted = v1.eSpeakerUnmuted.Event
    v1.Destroyed = v1.eDestroyed.Event

    return v1
end

return v1