-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.ChatChannel
-- Decompile time: 41.89 ms

local success, err = pcall(function() -- Line: 8
    return UserSettings():IsUserFeatureEnabled("UserShouldMuteUnfilteredMessage")
end)
local u5 = success and err
local success_2, err_2 = pcall(function() -- Line: 13
    return UserSettings():IsUserFeatureEnabled("UserRemoveMessageOnTextFilterFailures")
end)
local u11 = success_2 and err_2
local success_3, err_3 = pcall(function() -- Line: 21
    return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
local u17 = success_3 and err_3
local v1 = {}
local Parent = script.Parent
local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local Util = require(Parent:WaitForChild("Util"))
local u53 = nil

pcall(function() -- Line: 42; upvalues: u53 (ref)
    u53 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

u53 = u53 or {}

if not u53.FormatMessageToSend or not u53.LocalizeFormattedMessage then
    function u53.FormatMessageToSend(a1, a2, a3) -- Line: 46
        return a3
    end
end

local u65 = {}
u65.__index = u65

function u65:SendSystemMessage(a2, a3) -- Line: 55
    local Name
    local u9 = self:InternalCreateMessageObject(a2, nil, true, a3)
    local success, err = pcall(function() -- Line: 58; upvalues: self (val), u9 (val)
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

function u65:SendSystemMessageToSpeaker(a2, a3, a4) -- Line: 72; upvalues: RunService (val)
    local v1 = self.Speakers[a3]

    if v1 then
        v1:InternalSendSystemMessage(self:InternalCreateMessageObject(a2, nil, true, a4), self.Name)
        return
    end

    if RunService:IsStudio() then
        warn(string.format("Speaker '%s' is not in channel '%s' and cannot be sent a system message", a3, self.Name))
    end
end

function u65:SendMessageObjToFilters(a2, a3, a4) -- Line: 82
    local Message = a3.Message
    a3.Message = a2

    self:InternalDoMessageFilter(a4.Name, a3, self.Name)
    self.ChatService:InternalDoMessageFilter(a4.Name, a3, self.Name)

    local Message_2 = a3.Message
    a3.Message = Message

    return Message_2
end

function u65.CanCommunicateByUserId(a1, a2, a3) -- Line: 92; upvalues: RunService (val), Chat (val)
    if RunService:IsStudio() then
        return true
    end

    if a2 ~= 0 and a3 ~= 0 then
        local success, err = pcall(function() -- Line: 100; upvalues: Chat (upval), a2 (val), a3 (val)
            return Chat:CanUsersChatAsync(a2, a3)
        end)
        return success and err
    end

    return true
end

function u65:CanCommunicate(a2, a3) -- Line: 106
    local Player = a2:GetPlayer()
    local Player_2 = a3:GetPlayer()

    if Player and Player_2 then
        return self:CanCommunicateByUserId(Player.UserId, Player_2.UserId)
    end

    return true
end

function u65.SendMessageToSpeaker(a1, a2, a3, a4, a5) -- Line: 115; upvalues: RunService (val)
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

function u65.KickSpeaker(a1, a2, a3) -- Line: 151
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

function u65.MuteSpeaker(a1, a2, a3, a4) -- Line: 174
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

    local success, err = pcall(function() -- Line: 188; upvalues: a1 (val), a2 (val), a3 (val), a4 (val)
        a1.eSpeakerMuted:Fire(a2, a3, a4)
    end)

    if not success and err then
        print("Error mutting speaker: " .. err)
    end

    local Speaker = a1.ChatService:GetSpeaker(a2)

    if Speaker then
        local success_2, err_2 = pcall(function() -- Line: 195; upvalues: Speaker (val), a1 (val), a3 (val), a4 (val)
            Speaker.eMuted:Fire(a1.Name, a3, a4)
        end)

        if not success_2 and err_2 then
            print("Error mutting speaker: " .. err_2)
        end
    end
end

function u65:UnmuteSpeaker(a2) -- Line: 203
    if not self.ChatService:GetSpeaker(a2) then
        error("Speaker \"" .. a2 .. "\" does not exist!")
    end

    self.Mutes[(a2:lower())] = nil
    local success, err = pcall(function() -- Line: 211; upvalues: self (val), a2 (val)
        self.eSpeakerUnmuted:Fire(a2)
    end)

    if not success and err then
        print("Error unmuting speaker: " .. err)
    end

    local Speaker = self.ChatService:GetSpeaker(a2)

    if Speaker then
        local success_2, err_2 = pcall(function() -- Line: 218; upvalues: Speaker (val), self (val)
            Speaker.eUnmuted:Fire(self.Name)
        end)

        if not success_2 and err_2 then
            print("Error unmuting speaker: " .. err_2)
        end
    end
end

function u65:IsSpeakerMuted(a2) -- Line: 225
    return self.Mutes[a2:lower()] ~= nil
end

function u65.GetSpeakerList(a1) -- Line: 229
    local v1 = {}

    for k, v in pairs(a1.Speakers) do
        table.insert(v1, v.Name)
    end

    return v1
end

function u65.RegisterFilterMessageFunction(a1, a2, a3, a4) -- Line: 237
    if a1.FilterMessageFunctions:HasFunction(a2) then
        error(string.format("FilterMessageFunction '%s' already exists", a2))
    end

    a1.FilterMessageFunctions:AddFunction(a2, a3, a4)
end

function u65.FilterMessageFunctionExists(a1, a2) -- Line: 244
    return a1.FilterMessageFunctions:HasFunction(a2)
end

function u65.UnregisterFilterMessageFunction(a1, a2) -- Line: 248
    if not a1.FilterMessageFunctions:HasFunction(a2) then
        error(string.format("FilterMessageFunction '%s' does not exists", a2))
    end

    a1.FilterMessageFunctions:RemoveFunction(a2)
end

function u65.RegisterProcessCommandsFunction(a1, a2, a3, a4) -- Line: 255
    if a1.ProcessCommandsFunctions:HasFunction(a2) then
        error(string.format("ProcessCommandsFunction '%s' already exists", a2))
    end

    a1.ProcessCommandsFunctions:AddFunction(a2, a3, a4)
end

function u65.ProcessCommandsFunctionExists(a1, a2) -- Line: 262
    return a1.ProcessCommandsFunctions:HasFunction(a2)
end

function u65.UnregisterProcessCommandsFunction(a1, a2) -- Line: 266
    if not a1.ProcessCommandsFunctions:HasFunction(a2) then
        error(string.format("ProcessCommandsFunction '%s' does not exist", a2))
    end

    a1.ProcessCommandsFunctions:RemoveFunction(a2)
end

local function ShallowCopy(a1) -- Line: 273
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = v
    end

    return v1
end

function u65.GetHistoryLog(a1) -- Line: 281
    local v1 = {}

    for k, v in pairs(a1.ChatHistory) do
        v1[k] = v
    end

    return v1
end

function u65.GetHistoryLogForSpeaker(a1, a2) -- Line: 285; upvalues: ChatConstants (val)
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

function u65.InternalDestroy(a1) -- Line: 323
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

function u65:InternalDoMessageFilter(a2, a3, a4) -- Line: 338
    local err, success

    for i, j, k in (self.FilterMessageFunctions:GetIterator()) do
        success, err = pcall(function() -- Line: 341; upvalues: j (val), a2 (val), a3 (val), a4 (val)
            j(a2, a3, a4)
        end)

        if not success then
            warn(string.format("DoMessageFilter Function '%s' failed for reason: %s", i, err))
        end
    end
end

function u65:InternalDoProcessCommands(a2, a3, a4) -- Line: 351
    local err, success

    for i, j, k in (self.ProcessCommandsFunctions:GetIterator()) do
        success, err = pcall(function() -- Line: 354; upvalues: j (val), a2 (val), a3 (val), a4 (val)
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

function getLanguageCodeFromLocale(a1) -- Line: 372
    local v1 = string.gmatch(a1, "[^-]+")()

    if v1 then
        return v1
    end

    return "en"
end

function u65.InternalPostMessage(a1, a2, a3, a4)
    -- Line: 382
    -- upvalues: u53 (ref), Chat (val), u5 (ref), u17 (ref), u11 (ref)
    local MessageLengthUtf8, Name_10, Name_11, Name_13, Name_14, Name_6, Name_7, Name_9, Player, PrivateChat, err,
        success_2, u418, u54, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local dispatch = 0

    while true do
        if dispatch < 33 then
            if dispatch < 9 then
                if dispatch < 4 then
                    if dispatch < 2 then
                        if not (dispatch < 1) then
                            return false
                        end

                        dispatch = if not a1:InternalDoProcessCommands(a2.Name, a3, a1.Name) then
                            2
                        else
                            1
                    elseif dispatch < 3 then
                        dispatch = if a1.Mutes[a2.Name:lower()] == nil then 7 else 3
                    else
                        v12 = a1.Mutes[a2.Name:lower()]
                        dispatch = if not (v12 > 0) then 6 else 4
                    end
                elseif dispatch < 6 then
                    if dispatch < 5 then
                        dispatch = if not (v12 < os.time()) then 6 else 5
                    else
                        a1:UnmuteSpeaker(a2.Name)

                        dispatch = 7
                    end
                elseif dispatch < 7 then
                    a1:SendSystemMessageToSpeaker(u53:FormatMessageToSend("GameChat_ChatChannel_MutedInChannel", "You are muted and cannot talk in this channel"), a2.Name)
                    return false
                elseif dispatch < 8 then
                    u418 = a1:InternalCreateMessageObject(a3, a2.Name, false, a4)
                    u418.Message = a3
                    u54 = nil

                    pcall(function() -- Line: 400; upvalues: u54 (ref), Chat (upval), u418 (ref)
                        u54 = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnServerReceivingMessage, u418)
                    end)

                    u418.Message = nil
                    dispatch = if not u54 then 11 else 8
                else
                    dispatch = if u54.ShouldDeliver ~= false then 10 else 9
                end
            elseif dispatch < 28 then
                if dispatch < 11 then
                    if dispatch < 10 then
                        return false
                    else
                        u418 = u54
                        dispatch = 11
                    end
                elseif dispatch < 26 then
                    v11 = a1:SendMessageObjToFilters(a3, u418, a2)
                    v13 = {}
                    local dispatchExit = nil
                    v1 = a2

                    for k32, i31 in pairs(a1.Speakers) do
                        local dispatch2 = 12

                        while true do
                            if dispatch2 < 19 then
                                if dispatch2 < 14 then
                                    if dispatch2 < 13 then
                                        Name_11 = v1.Name

                                        if i31:IsSpeakerMuted(Name_11) then
                                            break
                                        else
                                            dispatch2 = 13
                                        end
                                    elseif not a1:CanCommunicate(v1, i31) then
                                        break
                                    else
                                        dispatch2 = 14
                                    end
                                elseif dispatch2 < 15 then
                                    table.insert(v13, i31.Name)

                                    dispatch2 = if i31.Name ~= v1.Name then 24 else 15
                                elseif dispatch2 < 18 then
                                    v5 = {}
                                    local dispatchExit2 = nil

                                    for k33, i32 in pairs(u418) do
                                        local dispatch3 = 16

                                        while true do
                                            v5[k33] = i32
                                            break
                                        end

                                        if dispatchExit2 then
                                            break
                                        end
                                    end

                                    dispatch2 = 18
                                else
                                    dispatch2 = if not u5 then 22 else 19
                                end
                            elseif not (dispatch2 < 22) then
                                if not (dispatch2 < 23) then
                                    if not (dispatch2 < 24) then
                                        Name_14 = a1.Name
                                        i31:InternalSendMessage(u418, Name_14)
                                        break
                                    end

                                    v5.IsFiltered = true
                                    Name_13 = a1.Name

                                    i31:InternalSendMessage(v5, Name_13)
                                    break
                                end

                                v5.Message = v11
                                dispatch2 = 23
                            elseif dispatch2 < 20 then
                                MessageLengthUtf8 = u418.MessageLengthUtf8
                                dispatch2 = if MessageLengthUtf8 then 21 else 20
                            elseif dispatch2 < 21 then
                                MessageLengthUtf8 = u418.MessageLength
                                dispatch2 = 21
                            else
                                v5.Message = string.rep("_", MessageLengthUtf8)
                                dispatch2 = 23
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 26
                elseif dispatch < 27 then
                    success_2, err = pcall(function() -- Line: 439; upvalues: a1 (val), u418 (ref)
                        a1.eMessagePosted:Fire(u418)
                    end)
                    dispatch = if success_2 then 29 else 27
                else
                    dispatch = if not err then 29 else 28
                end
            elseif dispatch < 30 then
                if dispatch < 29 then
                    print("Error posting message: " .. err)

                    dispatch = 29
                else
                    dispatch = if not a1.Private then 31 else 30
                end
            elseif dispatch < 31 then
                PrivateChat = Enum.TextFilterContext.PrivateChat
                dispatch = if PrivateChat then 32 else 31
            elseif dispatch < 32 then
                PrivateChat = Enum.TextFilterContext.PublicChat
                dispatch = 32
            else
                v2 = nil
                dispatch = if not u17 then 51 else 33
            end
        elseif dispatch < 49 then
            if dispatch < 44 then
                if dispatch < 41 then
                    if dispatch < 38 then
                        v3 = {}
                        v4 = {}
                        local dispatchExit3 = nil

                        for k34, i33 in pairs(a1.Speakers) do
                            local dispatch4 = 34

                            while true do
                                if dispatch4 < 35 then
                                    Player = i33:GetPlayer()

                                    if Player == nil then
                                        break
                                    else
                                        dispatch4 = 35
                                    end
                                else
                                    if not (dispatch4 < 36) then
                                        v4[(getLanguageCodeFromLocale(Player.LocaleId))] = true
                                        break
                                    end

                                    if Player.LocaleId == nil then
                                        break
                                    else
                                        dispatch4 = 36
                                    end
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 38
                    else
                        v5 = v4
                        v6 = nil
                        v7 = nil
                        local dispatchExit4 = nil

                        for i34, i35 in v5, v6, v7 do
                            local dispatch5 = 39

                            while true do
                                table.insert(v3, i34)
                                break
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        dispatch = 41
                    end
                elseif dispatch < 42 then
                    v5, v6, v7 = a1.ChatService:InternalApplyRobloxFilterAndTranslate(u418.FromSpeaker, v3, v11, PrivateChat)
                    dispatch = if not v5 then 47 else 42
                elseif dispatch < 43 then
                    dispatch = if not v6 then 44 else 43
                else
                    u418.FilterResult = v7.SourceText
                    dispatch = 45
                end
            elseif dispatch < 46 then
                if dispatch < 45 then
                    u418.FilterResult = v7
                    dispatch = 45
                else
                    u418.IsFilterResult = v6
                    dispatch = if not v6 then 56 else 46
                end
            elseif dispatch < 47 then
                v2 = v7
                dispatch = 56
            elseif dispatch < 48 then
                dispatch = if not u11 then 49 else 48
            else
                u418.IsFilterResult = false
                u418.FilterResult = ""
                u418.MessageLength = 0
                dispatch = 56
            end
        elseif dispatch < 55 then
            if dispatch < 52 then
                if dispatch < 51 then
                    return false
                else
                    v3, v4, v5 = a1.ChatService:InternalApplyRobloxFilterNewAPI(u418.FromSpeaker, v11, PrivateChat)
                    dispatch = if not v3 then 53 else 52
                end
            elseif dispatch < 53 then
                u418.FilterResult = v5
                u418.IsFilterResult = v4
                dispatch = 56
            elseif dispatch < 54 then
                dispatch = if not u11 then 55 else 54
            else
                u418.IsFilterResult = false
                u418.FilterResult = ""
                u418.MessageLength = 0
                dispatch = 56
            end
        elseif dispatch < 69 then
            if dispatch < 56 then
                return false
            else
                u418.IsFiltered = true
                a1:InternalAddMessageToHistoryLog(u418)

                local dispatchExit5 = nil

                for k35, i36 in pairs(v13) do
                    local dispatch6 = 57

                    while true do
                        if dispatch6 < 62 then
                            if dispatch6 < 59 then
                                if dispatch6 < 58 then
                                    v8 = a1.Speakers[i36]

                                    if not v8 then
                                        break
                                    else
                                        dispatch6 = 58
                                    end
                                else
                                    v9 = u17
                                    dispatch6 = if not v9 then 65 else 59
                                end
                            elseif dispatch6 < 60 then
                                v9 = v2
                                dispatch6 = if not v9 then 65 else 60
                            elseif dispatch6 < 61 then
                                v9 = false
                                dispatch6 = if v1:GetPlayer() == nil then 65 else 61
                            else
                                v9 = false
                                dispatch6 = if v8:GetPlayer() == nil then 65 else 62
                            end
                        elseif not (dispatch6 < 65) then
                            if not (dispatch6 < 66) then
                                if not (dispatch6 < 67) then
                                    Name_10 = a1.Name
                                    v8:InternalSendFilteredMessageWithFilterResult(u418, Name_10)
                                    break
                                end

                                Name_9 = a1.Name
                                v8:InternalSendFilteredMessageWithTranslatedFilterResult(u418, Name_9, v2)
                                break
                            end

                            dispatch6 = if not v9 then 67 else 66
                        elseif dispatch6 < 63 then
                            dispatch6 = if v1:GetPlayer().LocaleId ~= v8:GetPlayer().LocaleId then
                                64
                            else
                                63
                        else
                            v9 = not (dispatch6 < 64)
                            dispatch6 = 65
                        end
                    end

                    if dispatchExit5 then
                        break
                    end
                end

                dispatch = 69
            end
        elseif dispatch < 79 then
            v3 = {}
            local dispatchExit6 = nil

            for k36, i37 in pairs(a1.Speakers) do
                local dispatch7 = 70

                while true do
                    if dispatch7 < 72 then
                        if dispatch7 < 71 then
                            Name_7 = v1.Name

                            if i37:IsSpeakerMuted(Name_7) then
                                break
                            else
                                dispatch7 = 71
                            end
                        elseif not a1:CanCommunicate(v1, i37) then
                            break
                        else
                            dispatch7 = 72
                        end
                    elseif dispatch7 < 76 then
                        v10 = false
                        local dispatchExit7 = nil

                        for k37, i38 in pairs(v13) do
                            local dispatch8 = 73

                            while true do
                                if not (dispatch8 < 74) then
                                    v10 = true
                                    dispatchExit7 = 76
                                    break
                                end

                                if i37.Name ~= i38 then
                                    break
                                else
                                    dispatch8 = 74
                                end
                            end

                            if dispatchExit7 then
                                break
                            end
                        end

                        if not dispatchExit7 then end

                        dispatch7 = 76
                    else
                        if not (dispatch7 < 77) then
                            table.insert(v3, i37.Name)
                            break
                        end

                        if v10 then
                            break
                        else
                            dispatch7 = 77
                        end
                    end
                end

                if dispatchExit6 then
                    break
                end
            end

            dispatch = 79
        else
            if not (dispatch < 83) then
                return u418
            end

            local dispatchExit8 = nil

            for k38, i39 in pairs(v3) do
                local dispatch9 = 80

                while true do
                    if not (dispatch9 < 81) then
                        Name_6 = a1.Name
                        v9:InternalSendFilteredMessageWithFilterResult(u418, Name_6)
                        break
                    end

                    v9 = a1.Speakers[i39]

                    if not v9 then
                        break
                    else
                        dispatch9 = 81
                    end
                end

                if dispatchExit8 then
                    break
                end
            end

            dispatch = 83
        end
    end
end

function u65.InternalAddSpeaker(a1, a2) -- Line: 551
    if a1.Speakers[a2.Name] then
        warn("Speaker \"" .. a2.name .. "\" is already in the channel!")
        return
    end

    a1.Speakers[a2.Name] = a2
    local success, err = pcall(function() -- Line: 558; upvalues: a1 (val), a2 (val)
        a1.eSpeakerJoined:Fire(a2.Name)
    end)

    if not success and err then
        print("Error removing channel: " .. err)
    end
end

function u65.InternalRemoveSpeaker(a1, a2) -- Line: 564
    if not a1.Speakers[a2.Name] then
        warn("Speaker \"" .. a2.name .. "\" is not in the channel!")
        return
    end

    a1.Speakers[a2.Name] = nil
    local success, err = pcall(function() -- Line: 571; upvalues: a1 (val), a2 (val)
        a1.eSpeakerLeft:Fire(a2.Name)
    end)

    if not success and err then
        print("Error removing speaker: " .. err)
    end
end

function u65:InternalRemoveExcessMessagesFromLog() -- Line: 577
    local remove = table.remove

    while true do
        if not (self.MaxHistory < #self.ChatHistory) then
            break
        end

        remove(self.ChatHistory, 1)
    end
end

function u65:InternalAddMessageToHistoryLog(a2) -- Line: 584
    table.insert(self.ChatHistory, a2)
    self:InternalRemoveExcessMessagesFromLog()
end

function u65.GetMessageType(a1, a2, a3) -- Line: 590; upvalues: ChatConstants (val)
    if a3 == nil then
        return ChatConstants.MessageTypeSystem
    end

    return ChatConstants.MessageTypeDefault
end

function u65:InternalCreateMessageObject(a2, a3, a4, a5) -- Line: 597; upvalues: ChatSettings (val)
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

function u65.SetChannelNameColor(a1, a2) -- Line: 657
    local Name
    a1.ChannelNameColor = a2

    for k, v in pairs(a1.Speakers) do
        Name = a1.Name
        v:UpdateChannelNameColor(Name, a2)
    end
end

function u65.GetWelcomeMessageForSpeaker(a1, a2) -- Line: 664
    if a1.GetWelcomeMessageFunction then
        local v1 = a1.GetWelcomeMessageFunction(a2)

        if v1 then
            return v1
        end
    end

    return a1.WelcomeMessage
end

function u65.RegisterGetWelcomeMessageFunction(a1, a2) -- Line: 674
    if type(a2) ~= "function" then
        error("RegisterGetWelcomeMessageFunction must be called with a function.")
    end

    a1.GetWelcomeMessageFunction = a2
end

function u65.UnRegisterGetWelcomeMessageFunction(a1) -- Line: 681
    a1.GetWelcomeMessageFunction = nil
end

function v1.new(a1, a2, a3, a4) -- Line: 688; upvalues: u65 (val), Util (val)
    local v1 = setmetatable(
        {},
        u65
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
    v1.FilterMessageFunctions = Util:NewSortedFunctionContainer()
    v1.ProcessCommandsFunctions = Util:NewSortedFunctionContainer()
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