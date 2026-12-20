-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.Speaker
-- Decompile time: 13.08 ms

local v1 = {}
local RunService = game:GetService("RunService")
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local Parent = script.Parent
local success, err = pcall(function() -- Line: 16
    return UserSettings():IsUserFeatureEnabled("UserRemoveMessageOnTextFilterFailures")
end)
local u28 = success and err
local success_2, err_2 = pcall(function() -- Line: 24
    return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)

local function ShallowCopy(a1) -- Line: 32
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = v
    end

    return v1
end

local u36 = {}
local u37 = {
    eDestroyed = true,
    eSaidMessage = true,
    eReceivedMessage = true,
    eReceivedUnfilteredMessage = true,
    eMessageDoneFiltering = true,
    eReceivedSystemMessage = true,
    eChannelJoined = true,
    eChannelLeft = true,
    eMuted = true,
    eUnmuted = true,
    eExtraDataUpdated = true,
    eMainChannelSet = true,
    eChannelNameColorUpdated = true,
}
local u38 = {
    Destroyed = "eDestroyed",
    SaidMessage = "eSaidMessage",
    ReceivedMessage = "eReceivedMessage",
    ReceivedUnfilteredMessage = "eReceivedUnfilteredMessage",
    RecievedUnfilteredMessage = "eReceivedUnfilteredMessage",
    MessageDoneFiltering = "eMessageDoneFiltering",
    ReceivedSystemMessage = "eReceivedSystemMessage",
    ChannelJoined = "eChannelJoined",
    ChannelLeft = "eChannelLeft",
    Muted = "eMuted",
    Unmuted = "eUnmuted",
    ExtraDataUpdated = "eExtraDataUpdated",
    MainChannelSet = "eMainChannelSet",
    ChannelNameColorUpdated = "eChannelNameColorUpdated",
}

function u36.__index(a1, a2) -- Line: 76; upvalues: u36 (val), u37 (val), u38 (val)
    local v1 = rawget(u36, a2)

    if v1 then
        return v1
    end

    if u37[a2] and not rawget(a1, a2) then
        local BindableEvent = Instance.new("BindableEvent")
        rawset(a1, a2, BindableEvent)
    end

    local v2 = u38[a2]

    if v2 and not rawget(a1, a2) then
        local v3 = rawget(a1, v2)

        if not v3 then
            v3 = Instance.new("BindableEvent")
            rawset(a1, v2, v3)
        end

        local Event = v3.Event
        rawset(a1, a2, Event)
    end

    return (rawget(a1, a2))
end

function u36.LazyFire(a1, a2, ...) -- Line: 95
    local v1 = rawget(a1, a2)

    if v1 then
        v1:Fire(...)
    end
end

function u36.SayMessage(a1, a2, a3, a4) -- Line: 102
    if a1.ChatService:InternalDoProcessCommands(a1.Name, a2, a3) or not a3 then
        return
    end

    local v1 = a1.Channels[a3:lower()]

    if not v1 then
        return
    end

    local u21 = v1:InternalPostMessage(a1, a2, a4)

    if u21 then
        pcall(function() -- Line: 117; upvalues: a1 (val), u21 (val), a3 (val)
            a1:LazyFire("eSaidMessage", u21, a3)
        end)
    end

    return u21
end

function u36.JoinChannel(a1, a2) -- Line: 125
    if a1.Channels[a2:lower()] then
        warn("Speaker is already in channel \"" .. a2 .. "\"")
        return
    end

    local Channel = a1.ChatService:GetChannel(a2)

    if not Channel then
        error("Channel \"" .. a2 .. "\" does not exist!")
    end

    a1.Channels[a2:lower()] = Channel
    Channel:InternalAddSpeaker(a1)

    local success, err = pcall(function() -- Line: 138; upvalues: a1 (val), Channel (val)
        a1.eChannelJoined:Fire(Channel.Name, (Channel:GetWelcomeMessageForSpeaker(a1)))
    end)

    if not success and err then
        print("Error joining channel: " .. err)
    end
end

function u36.LeaveChannel(a1, a2) -- Line: 146
    if not a1.Channels[a2:lower()] then
        warn("Speaker is not in channel \"" .. a2 .. "\"")
        return
    end

    local u17 = a1.Channels[a2:lower()]
    a1.Channels[(a2:lower())] = nil

    u17:InternalRemoveSpeaker(a1)

    local success, err = pcall(function() -- Line: 156; upvalues: a1 (val), u17 (val)
        a1:LazyFire("eChannelLeft", u17.Name)

        if a1.PlayerObj then
            a1.EventFolder.OnChannelLeft:FireClient(a1.PlayerObj, u17.Name)
        end
    end)

    if not success and err then
        print("Error leaving channel: " .. err)
    end
end

function u36.IsInChannel(a1, a2) -- Line: 167
    return a1.Channels[a2:lower()] ~= nil
end

function u36.GetChannelList(a1) -- Line: 171
    local v1 = {}

    for k, v in pairs(a1.Channels) do
        table.insert(v1, v.Name)
    end

    return v1
end

function u36.SendMessage(a1, a2, a3, a4, a5) -- Line: 179; upvalues: RunService (val)
    local v1 = a1.Channels[a3:lower()]

    if v1 then
        v1:SendMessageToSpeaker(a2, a1.Name, a4, a5)
        return
    end

    if RunService:IsStudio() then
        warn(string.format("Speaker '%s' is not in channel '%s' and cannot receive a message in it.", a1.Name, a3))
    end
end

function u36.SendSystemMessage(a1, a2, a3, a4) -- Line: 190; upvalues: RunService (val)
    local v1 = a1.Channels[a3:lower()]

    if v1 then
        v1:SendSystemMessageToSpeaker(a2, a1.Name, a4)
        return
    end

    if RunService:IsStudio() then
        warn(string.format("Speaker '%s' is not in channel '%s' and cannot receive a system message in it.", a1.Name, a3))
    end
end

function u36:GetPlayer() -- Line: 201
    return self.PlayerObj
end

function u36.GetNameForDisplay(a1) -- Line: 205; upvalues: ChatSettings (val)
    if not ChatSettings.PlayerDisplayNamesEnabled then
        return a1.Name
    end

    local Player = a1:GetPlayer()

    if Player then
        return Player.DisplayName
    end

    return a1.Name
end

function u36.SetExtraData(a1, a2, a3) -- Line: 219
    a1.ExtraData[a2] = a3
    a1:LazyFire("eExtraDataUpdated", a2, a3)
end

function u36.GetExtraData(a1, a2) -- Line: 224
    return a1.ExtraData[a2]
end

function u36.SetMainChannel(a1, a2) -- Line: 228
    local success, err = pcall(function() -- Line: 229; upvalues: a1 (val), a2 (val)
        a1:LazyFire("eMainChannelSet", a2)

        if a1.PlayerObj then
            a1.EventFolder.OnMainChannelSet:FireClient(a1.PlayerObj, a2)
        end
    end)

    if not success and err then
        print("Error setting main channel: " .. err)
    end
end

function u36.AddMutedSpeaker(a1, a2) -- Line: 241
    a1.MutedSpeakers[(a2:lower())] = true
end

function u36.RemoveMutedSpeaker(a1, a2) -- Line: 245
    a1.MutedSpeakers[(a2:lower())] = false
end

function u36.IsSpeakerMuted(a1, a2) -- Line: 249
    return a1.MutedSpeakers[a2:lower()]
end

function u36.InternalDestroy(a1) -- Line: 255
    for k, v in pairs(a1.Channels) do
        v:InternalRemoveSpeaker(a1)
    end

    a1.eDestroyed:Fire()

    a1.EventFolder = nil
    a1.eDestroyed:Destroy()
    a1.eSaidMessage:Destroy()
    a1.eReceivedMessage:Destroy()
    a1.eReceivedUnfilteredMessage:Destroy()
    a1.eMessageDoneFiltering:Destroy()
    a1.eReceivedSystemMessage:Destroy()
    a1.eChannelJoined:Destroy()
    a1.eChannelLeft:Destroy()
    a1.eMuted:Destroy()
    a1.eUnmuted:Destroy()
    a1.eExtraDataUpdated:Destroy()
    a1.eMainChannelSet:Destroy()
    a1.eChannelNameColorUpdated:Destroy()
end

function u36.InternalAssignPlayerObject(a1, a2) -- Line: 278
    a1.PlayerObj = a2
end

function u36.InternalAssignEventFolder(a1, a2) -- Line: 282
    a1.EventFolder = a2
end

function u36.InternalSendMessage(a1, a2, a3) -- Line: 286
    local success, err = pcall(function() -- Line: 287; upvalues: a1 (val), a2 (val), a3 (val)
        a1:LazyFire("eReceivedUnfilteredMessage", a2, a3)

        if a1.PlayerObj then
            a1.EventFolder.OnNewMessage:FireClient(a1.PlayerObj, a2, a3)
        end
    end)

    if not success and err then
        print("Error sending internal message: " .. err)
    end
end

function u36.InternalSendFilteredMessage(a1, a2, a3) -- Line: 298
    local success, err = pcall(function() -- Line: 299; upvalues: a1 (val), a2 (val), a3 (val)
        a1:LazyFire("eReceivedMessage", a2, a3)
        a1:LazyFire("eMessageDoneFiltering", a2, a3)

        if a1.PlayerObj then
            a1.EventFolder.OnMessageDoneFiltering:FireClient(a1.PlayerObj, a2, a3)
        end
    end)

    if not success and err then
        print("Error sending internal filtered message: " .. err)
    end
end

function u36.InternalSendFilteredMessageWithTranslatedFilterResult(a1, a2, a3, a4) -- Line: 314; upvalues: u28 (ref)
    local u4 = {}

    for k, v in pairs(a2) do
        u4[k] = v
    end

    local FilterResult = u4.FilterResult
    local Player = a1:GetPlayer()
    local TranslationForLocale = if Player == nil then
        nil
    else
        a4:GetTranslationForLocale(Player.LocaleId)
    local u29 = ""
    local u30 = nil

    pcall(function()
        -- Line: 324
        -- upvalues: u4 (val), Player (val), u29 (ref), FilterResult (val), TranslationForLocale (val), u30 (ref)
        if not u4.IsFilterResult then
            u29 = FilterResult
            return
        end

        if Player then
            u29 = FilterResult:GetChatForUserAsync(Player.UserId)

            if not TranslationForLocale then
                return
            end

            u30 = TranslationForLocale:GetChatForUserAsync(Player.UserId)

            return
        end

        u29 = FilterResult:GetNonChatStringForBroadcastAsync()

        if not TranslationForLocale then
            return
        end

        u30 = TranslationForLocale:GetNonChatStringForBroadcastAsync()
    end)

    if u28 or #u29 > 0 then
        u4.Message = u29

        if u30 then
            u4.TranslatedMessage = u30
        end

        u4.FilterResult = nil
        a1:InternalSendFilteredMessage(u4, a3)
    end
end

function u36.InternalSendFilteredMessageWithFilterResult(a1, a2, a3) -- Line: 360; upvalues: u28 (ref)
    local u3 = {}

    for k, v in pairs(a2) do
        u3[k] = v
    end

    local FilterResult = u3.FilterResult
    local Player = a1:GetPlayer()
    local u22 = ""

    pcall(function() -- Line: 367; upvalues: u3 (val), Player (val), u22 (ref), FilterResult (val)
        if not u3.IsFilterResult then
            u22 = FilterResult
            return
        end

        if Player then
            u22 = FilterResult:GetChatForUserAsync(Player.UserId)
            return
        end

        u22 = FilterResult:GetNonChatStringForBroadcastAsync()
    end)

    if u28 or #u22 > 0 then
        u3.Message = u22
        u3.FilterResult = nil

        a1:InternalSendFilteredMessage(u3, a3)
    end
end

function u36.InternalSendSystemMessage(a1, a2, a3) -- Line: 396
    local success, err = pcall(function() -- Line: 397; upvalues: a1 (val), a2 (val), a3 (val)
        a1:LazyFire("eReceivedSystemMessage", a2, a3)

        if a1.PlayerObj then
            a1.EventFolder.OnNewSystemMessage:FireClient(a1.PlayerObj, a2, a3)
        end
    end)

    if not success and err then
        print("Error sending internal system message: " .. err)
    end
end

function u36.UpdateChannelNameColor(a1, a2, a3) -- Line: 408
    a1:LazyFire("eChannelNameColorUpdated", a2, a3)

    if a1.PlayerObj then
        a1.EventFolder.ChannelNameColorUpdated:FireClient(a1.PlayerObj, a2, a3)
    end
end

function v1.new(a1, a2) -- Line: 418; upvalues: u36 (val)
    local v1 = setmetatable(
        {},
        u36
    )
    v1.ChatService = a1
    v1.PlayerObj = nil
    v1.Name = a2
    v1.ExtraData = {}
    v1.Channels = {}
    v1.MutedSpeakers = {}
    v1.EventFolder = nil

    return v1
end

return v1