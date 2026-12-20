-- Script path: game:GetService("Chat").ChatScript.ChatMain
-- Decompile time: 88.29 ms

local u0 = {}
local u6 = false
local success, err = pcall(function() -- Line: 6
    return UserSettings():IsUserFeatureEnabled("UserFixChatWindowHoverOver")
end)

if success then
    u6 = err
end

local v1 = false
local success_2, err_2 = pcall(function() -- Line: 15
    return UserSettings():IsUserFeatureEnabled("UserFixMouseCapture")
end)

if success_2 then
    v1 = err_2
end

local v2 = false
local success_3, err_3 = pcall(function() -- Line: 24
    return UserSettings():IsUserFeatureEnabled("UserHandleChatHotKeyWithContextActionService")
end)

if success_3 then
    v2 = err_3
end

game:GetService("RunService")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Chat = game:GetService("Chat")
local StarterGui = game:GetService("StarterGui")
local ContextActionService = game:GetService("ContextActionService")
local DefaultChatSystemChatEvents = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
local DefaultChatSystemChatEvents_2 = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
local v3 = Chat:WaitForChild("ClientChatModules")
local ChatConstants = require(v3:WaitForChild("ChatConstants"))
local ChatSettings = require(v3:WaitForChild("ChatSettings"))
local MessageCreatorModules = v3:WaitForChild("MessageCreatorModules")
v3 = require(MessageCreatorModules:WaitForChild("Util"))
local u84 = nil

pcall(function() -- Line: 49; upvalues: u84 (ref)
    u84 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u84 == nil then
    u84 = {}

    function u84.Get(a1, a2, a3) -- Line: 50
        return a3
    end
end

local u86 = 10
local u87 = {
    OnNewMessage = "RemoteEvent",
    OnMessageDoneFiltering = "RemoteEvent",
    OnNewSystemMessage = "RemoteEvent",
    OnChannelJoined = "RemoteEvent",
    OnChannelLeft = "RemoteEvent",
    OnMuted = "RemoteEvent",
    OnUnmuted = "RemoteEvent",
    OnMainChannelSet = "RemoteEvent",
    SayMessageRequest = "RemoteEvent",
    GetInitDataRequest = "RemoteFunction",
}
local u88 = {}
local BindableEvent = Instance.new("BindableEvent")

function TryRemoveChildWithVerifyingIsCorrectType(a1) -- Line: 72; upvalues: u87 (val), u88 (val), u86 (ref)
    if u87[a1.Name] and a1:IsA(u87[a1.Name]) then
        u87[a1.Name] = nil
        u88[a1.Name] = a1
        u86 = u86 - 1
    end
end

for k, v in pairs(DefaultChatSystemChatEvents_2:GetChildren()) do
    TryRemoveChildWithVerifyingIsCorrectType(v)
end

if u86 > 0 then
    local v4 = DefaultChatSystemChatEvents_2.ChildAdded:connect(function(a1)
        -- Line: 85
        -- upvalues: u86 (ref), BindableEvent (val)
        TryRemoveChildWithVerifyingIsCorrectType(a1)

        if u86 < 1 then
            BindableEvent:Fire()
        end
    end)
    BindableEvent.Event:wait()
    v4:disconnect()
    BindableEvent:Destroy()
end

local v5 = u88
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local u153 = true
local ScreenGuiDisplayOrder = 6

if ChatSettings.ScreenGuiDisplayOrder ~= nil then
    ScreenGuiDisplayOrder = ChatSettings.ScreenGuiDisplayOrder
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Chat"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = ScreenGuiDisplayOrder
ScreenGui.Parent = PlayerGui
local u171 = false
local _script = script
local v6 = require(_script:WaitForChild("ChatWindow"))
local ChatBar = require(_script:WaitForChild("ChatBar"))
local ChannelsBar = require(_script:WaitForChild("ChannelsBar"))

require(_script:WaitForChild("MessageLabelCreator"))

local MessageLogDisplay = require(_script:WaitForChild("MessageLogDisplay"))
require(_script:WaitForChild("ChatChannel"))

local CommandProcessor = require(_script:WaitForChild("CommandProcessor"))
local u217 = v6.new()
local u220 = ChannelsBar.new()
local u223 = MessageLogDisplay.new()
local u225 = CommandProcessor.new()
local u230 = ChatBar.new(u225, u217)

u217:CreateGuiObjects(ScreenGui)
u217:RegisterChatBar(u230)
u217:RegisterChannelsBar(u220)
u217:RegisterMessageLogDisplay(u223)
v3:RegisterChatWindow(u217)

local u261 = require(_script:WaitForChild("MessageSender"))
u261:RegisterSayMessageFunction(v5.SayMessageRequest)

if not UserInputService.TouchEnabled then
    u230:SetTextLabelText((u84:Get("GameChat_ChatMain_ChatBarText", "To chat click here or press \"/\" key")))
else
    u230:SetTextLabelText((u84:Get("GameChat_ChatMain_ChatBarTextTouch", "Tap here to chat")))
end

spawn(function() -- Line: 160; upvalues: _script (val), ChatSettings (val), u217 (val)
    local v1, v2
    local CurveUtil = require(_script:WaitForChild("CurveUtil"))
    local v3 = 1 / (ChatSettings.ChatAnimationFPS or 20)
    local v4 = tick()

    while true do
        v1 = tick()
        v2 = CurveUtil:DeltaTimeToTimescale(v1 - v4)

        if v2 ~= 0 then
            u217:Update(v2)
        end

        v4 = v1
        wait(v3)
    end
end)

function CheckIfPointIsInSquare(a1, a2, a3) -- Line: 180
    local v1 = false

    if a2.X <= a1.X then
        v1 = false

        if a1.X <= a3.X then
            v1 = false

            if a2.Y <= a1.Y then
                v1 = a1.Y <= a3.Y
            end
        end
    end

    return v1
end

local u299 = false
local u300 = false
local u301 = 0
local u302 = 0
local u306 = Instance.new("BindableEvent")
local BindableEvent_2 = Instance.new("BindableEvent")
local BindableEvent_3 = Instance.new("BindableEvent")

function DoBackgroundFadeIn(a1)
    -- Line: 194
    -- upvalues: u302 (ref), u299 (ref), u306 (val), u217 (val), ChatSettings (val), u223 (val), MessageLogDisplay (val)
    u302 = tick()
    u299 = false

    u306:Fire()
    u217:FadeInBackground(a1 or ChatSettings.ChatDefaultFadeDuration)

    if u217:GetCurrentChannel() then
        local Scroller = u223.Scroller
        Scroller.ScrollingEnabled = true
        Scroller.ScrollBarThickness = MessageLogDisplay.ScrollBarThickness
    end
end

function DoBackgroundFadeOut(a1)
    -- Line: 209
    -- upvalues: u302 (ref), u299 (ref), u306 (val), u217 (val), ChatSettings (val), u223 (val)
    u302 = tick()
    u299 = true

    u306:Fire()
    u217:FadeOutBackground(a1 or ChatSettings.ChatDefaultFadeDuration)

    if u217:GetCurrentChannel() then
        local Scroller = u223.Scroller
        Scroller.ScrollingEnabled = false
        Scroller.ScrollBarThickness = 0
    end
end

function DoTextFadeIn(a1) -- Line: 224; upvalues: u301 (ref), u300 (ref), u306 (val), u217 (val), ChatSettings (val)
    u301 = tick()
    u300 = false

    u306:Fire()
    u217:FadeInText((a1 or ChatSettings.ChatDefaultFadeDuration) * 0)
end

function DoTextFadeOut(a1) -- Line: 231; upvalues: u301 (ref), u300 (ref), u306 (val), u217 (val), ChatSettings (val)
    u301 = tick()
    u300 = true

    u306:Fire()
    u217:FadeOutText(a1 or ChatSettings.ChatDefaultFadeDuration)
end

function DoFadeInFromNewInformation() -- Line: 238; upvalues: ChatSettings (val)
    DoTextFadeIn()

    if ChatSettings.ChatShouldFadeInFromNewInformation then
        DoBackgroundFadeIn()
    end
end

function InstantFadeIn() -- Line: 245
    DoBackgroundFadeIn(0)
    DoTextFadeIn(0)
end

function InstantFadeOut() -- Line: 250
    DoBackgroundFadeOut(0)
    DoTextFadeOut(0)
end

local u322 = nil

function UpdateFadingForMouseState(a1) -- Line: 256; upvalues: u322 (ref), BindableEvent_2 (val), u230 (val)
    u322 = a1
    BindableEvent_2:Fire()

    if u230:IsFocused() then
        return
    end

    if not a1 then
        DoBackgroundFadeIn()
        return
    end

    DoBackgroundFadeIn()
    DoTextFadeIn()
end

spawn(function()
    -- Line: 271
    -- upvalues: RunService (val), u322 (ref), u230 (val), BindableEvent_2 (val), BindableEvent_3 (val), u299 (ref)
    -- upvalues: u302 (ref), ChatSettings (val), u300 (ref), u301 (ref), u306 (val)
    while true do
        RunService.RenderStepped:wait()

        while true do
            if u322 then
                if u322 then
                    BindableEvent_2.Event:wait()
                end

                if u230:IsFocused() then
                    BindableEvent_3.Event:wait()
                end

                continue
            end

            if not u230:IsFocused() then
                break
            end

            if u322 then
                BindableEvent_2.Event:wait()
            end

            if u230:IsFocused() then
                BindableEvent_3.Event:wait()
            end
        end

        if u299 then
            if u300 then
                u306.Event:wait()
            elseif ChatSettings.ChatWindowTextFadeOutTime < tick() - u301 then
                DoTextFadeOut()
            end
        elseif ChatSettings.ChatWindowBackgroundFadeOutTime < tick() - u302 then
            DoBackgroundFadeOut()
        end
    end
end)

function getClassicChatEnabled() -- Line: 304; upvalues: ChatSettings (val), Players (val)
    if ChatSettings.ClassicChatEnabled ~= nil then
        return ChatSettings.ClassicChatEnabled
    end

    return Players.ClassicChat
end

function getBubbleChatEnabled() -- Line: 311; upvalues: ChatSettings (val), Players (val)
    if ChatSettings.BubbleChatEnabled ~= nil then
        return ChatSettings.BubbleChatEnabled
    end

    return Players.BubbleChat
end

function bubbleChatOnly() -- Line: 318
    return not getClassicChatEnabled() and getBubbleChatEnabled()
end

function UpdateMousePosition(a1, a2)
    -- Line: 322
    -- upvalues: u0 (val), ChatSettings (val), u217 (val), u6 (ref), u322 (ref)
    if u0.Visible and u0.IsCoreGuiEnabled then
        if not u0.TopbarEnabled and not ChatSettings.ChatOnWithTopBarOff then
            return
        end

        if bubbleChatOnly() then
            return
        end

        local AbsolutePosition = u217.GuiObject.AbsolutePosition
        local AbsoluteSize = u217.GuiObject.AbsoluteSize
        local v1 = CheckIfPointIsInSquare(a1, AbsolutePosition, AbsolutePosition + AbsoluteSize)

        if u6 and a2 and v1 == true then
            return
        end

        if v1 ~= u322 then
            UpdateFadingForMouseState(v1)
        end
    end
end

UserInputService.InputChanged:connect(function(a1, a2) -- Line: 345
    if a1.UserInputType == Enum.UserInputType.MouseMovement then
        local v1 = Vector2.new(a1.Position.X, a1.Position.Y)
        UpdateMousePosition(v1, a2)
    end
end)

UserInputService.TouchTap:connect(function(a1, a2) -- Line: 352
    UpdateMousePosition(a1[1], false)
end)

UserInputService.TouchMoved:connect(function(a1, a2) -- Line: 356
    local v1 = Vector2.new(a1.Position.X, a1.Position.Y)
    UpdateMousePosition(v1, false)
end)

if not v1 then
    UserInputService.Changed:connect(function(a1)
        -- Line: 362
        -- upvalues: UserInputService (val), u217 (val), ScreenGui (val)
        if a1 == "MouseBehavior"
            and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
            local AbsolutePosition = u217.GuiObject.AbsolutePosition
            local AbsoluteSize = u217.GuiObject.AbsoluteSize
            local AbsoluteSize_2 = ScreenGui.AbsoluteSize

            if CheckIfPointIsInSquare(AbsoluteSize_2 / 2, AbsolutePosition, AbsolutePosition + AbsoluteSize) then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
        end
    end)
end

UpdateFadingForMouseState(true)
UpdateFadingForMouseState(false)

v1 = {
    Signal = function() -- Line: 383
        local v1 = {}
        local BindableEvent = Instance.new("BindableEvent")
        local u4 = nil
        local u5 = nil

        function v1.fire(a1, ...) -- Line: 391; upvalues: u4 (ref), u5 (ref), BindableEvent (val)
            u4 = {...}
            u5 = select("#", ...)

            BindableEvent:Fire()
        end

        function v1.connect(a1, a2) -- Line: 397; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
            if not a2 then
                error("connect(nil)", 2)
            end

            return BindableEvent.Event:connect(function() -- Line: 399; upvalues: a2 (val), u4 (upval), u5 (upval)
                local v1 = u5
                a2(unpack(u4, 1, v1))
            end)
        end

        function v1.wait(a1) -- Line: 404; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
            BindableEvent.Event:wait()
            assert(u4, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")

            return unpack(u4, 1, u5)
        end

        return v1
    end,
}

function SetVisibility(a1) -- Line: 414; upvalues: u217 (val), u0 (val)
    u217:SetVisible(a1)
    u0.VisibilityStateChanged:fire(a1)

    u0.Visible = a1

    if u0.IsCoreGuiEnabled then
        if a1 then
            InstantFadeIn()
            return
        end

        InstantFadeOut()
    end
end

u0.TopbarEnabled = true
u0.MessageCount = 0
u0.Visible = true
u0.IsCoreGuiEnabled = true

function u0.ToggleVisibility(a1) -- Line: 434; upvalues: u217 (val)
    SetVisibility(not u217:GetVisible())
end

function u0.SetVisible(a1, a2) -- Line: 438; upvalues: u217 (val)
    if u217:GetVisible() ~= a2 then
        SetVisibility(a2)
    end
end

function u0.FocusChatBar(a1) -- Line: 444; upvalues: u230 (val)
    u230:CaptureFocus()
end

function u0.EnterWhisperState(a1, a2) -- Line: 448; upvalues: u230 (val)
    u230:EnterWhisperState(a2)
end

function u0.GetVisibility(a1) -- Line: 452; upvalues: u217 (val)
    return u217:GetVisible()
end

function u0.GetMessageCount(a1) -- Line: 456
    return a1.MessageCount
end

function u0.TopbarEnabledChanged(a1, a2) -- Line: 460
    a1.TopbarEnabled = a2
    a1.CoreGuiEnabled:fire(((game:GetService("StarterGui")):GetCoreGuiEnabled(Enum.CoreGuiType.Chat)))
end

function u0.IsFocused(a1, a2) -- Line: 465; upvalues: u230 (val)
    return u230:IsFocused()
end

u0.ChatBarFocusChanged = v1.Signal()
u0.VisibilityStateChanged = v1.Signal()
u0.MessagesChanged = v1.Signal()
u0.MessagePosted = v1.Signal()
u0.CoreGuiEnabled = v1.Signal()
u0.ChatMakeSystemMessageEvent = v1.Signal()
u0.ChatWindowPositionEvent = v1.Signal()
u0.ChatWindowSizeEvent = v1.Signal()
u0.ChatBarDisabledEvent = v1.Signal()

function u0.fChatWindowPosition(a1) -- Line: 481; upvalues: u217 (val)
    return u217.GuiObject.Position
end

function u0.fChatWindowSize(a1) -- Line: 485; upvalues: u217 (val)
    return u217.GuiObject.Size
end

function u0.fChatBarDisabled(a1) -- Line: 489; upvalues: u230 (val)
    return not u230:GetEnabled()
end

if not v2 then
    function u0.SpecialKeyPressed(a1, a2, a3) -- Line: 503; upvalues: u153 (ref)
        if a2 == Enum.SpecialKey.ChatHotkey and u153 then
            DoChatBarFocus()
        end
    end
else
    ContextActionService:BindAction(
        "ToggleChat",
        function(a1, a2, a3) -- Line: 496; upvalues: u153 (ref)
            if a1 == "ToggleChat"
                and a2 == Enum.UserInputState.Begin
                and u153
                and a3.UserInputType == Enum.UserInputType.Keyboard then
                DoChatBarFocus()
            end
        end,
        true,
        Enum.KeyCode.Slash
    )
end

u0.CoreGuiEnabled:connect(function(a1) -- Line: 513; upvalues: u0 (val), ChatSettings (val), u217 (val), u230 (val)
    u0.IsCoreGuiEnabled = a1
    local v1 = a1 and (u0.TopbarEnabled or ChatSettings.ChatOnWithTopBarOff)

    u217:SetCoreGuiEnabled(v1)

    if v1 then
        InstantFadeIn()
        return
    end

    u230:ReleaseFocus()
    InstantFadeOut()
end)

function trimTrailingSpaces(a1) -- Line: 528
    local v1
    local v2 = #a1

    while v2 > 0 do
        if not a1:find("^%s", v2) then
            v1 = a1
            break
        end

        v2 = v2 - 1
    end

    return v1:sub(1, v2)
end

u0.ChatMakeSystemMessageEvent:connect(function(a1)
    -- Line: 541
    -- upvalues: u171 (ref), ChatSettings (val), u217 (val), ChatConstants (val), u220 (val), u0 (val)
    if a1.Text and type(a1.Text) == "string" then
        while not u171 do
            wait()
        end

        local GeneralChannelName = ChatSettings.GeneralChannelName
        local Channel = u217:GetChannel(GeneralChannelName)

        if Channel then
            Channel:AddMessageToChannel({
                ID = -1,
                SpeakerUserId = 0,
                IsFiltered = true,
                OriginalChannel = GeneralChannelName,
                MessageLength = string.len(a1.Text),
                MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(a1.Text)),
                Message = trimTrailingSpaces(a1.Text),
                MessageType = ChatConstants.MessageTypeSetCore,
                Time = os.time(),
                ExtraData = a1,
            })

            u220:UpdateMessagePostedInChannel(GeneralChannelName)

            u0.MessageCount = u0.MessageCount + 1
            u0.MessagesChanged:fire(u0.MessageCount)
        end
    end
end)

u0.ChatBarDisabledEvent:connect(function(a1) -- Line: 571; upvalues: u153 (ref), u230 (val)
    if u153 then
        u230:SetEnabled(not a1)

        if a1 then
            u230:ReleaseFocus()
        end
    end
end)

u0.ChatWindowSizeEvent:connect(function(a1) -- Line: 580; upvalues: u217 (val)
    u217.GuiObject.Size = a1
end)

u0.ChatWindowPositionEvent:connect(function(a1) -- Line: 584; upvalues: u217 (val)
    u217.GuiObject.Position = a1
end)

function DoChatBarFocus() -- Line: 588; upvalues: u217 (val), u230 (val), u0 (val)
    if not u217:GetCoreGuiEnabled() or not u230:GetEnabled() then
        return
    end

    if not u230:IsFocused() and u230:GetVisible() then
        u0:SetVisible(true)
        InstantFadeIn()
        u230:CaptureFocus()
        u0.ChatBarFocusChanged:fire(true)
    end
end

BindableEvent_3.Event:connect(function(a1) -- Line: 600; upvalues: u0 (val)
    u0.ChatBarFocusChanged:fire(a1)
end)

function DoSwitchCurrentChannel(a1) -- Line: 604; upvalues: u217 (val)
    if u217:GetChannel(a1) then
        u217:SwitchCurrentChannel(a1)
    end
end

function SendMessageToSelfInTargetChannel(a1, a2, a3) -- Line: 610; upvalues: u217 (val), ChatConstants (val)
    local Channel = u217:GetChannel(a2)

    if Channel then
        Channel:AddMessageToChannel({
            ID = -1,
            SpeakerUserId = 0,
            IsFiltered = true,
            OriginalChannel = a2,
            MessageLength = string.len(a1),
            MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(a1)),
            Message = trimTrailingSpaces(a1),
            MessageType = ChatConstants.MessageTypeSystem,
            Time = os.time(),
            ExtraData = a3,
        })
    end
end

function chatBarFocused() -- Line: 632; upvalues: u322 (ref), u300 (ref), BindableEvent_3 (val)
    if not u322 then
        DoBackgroundFadeIn()

        if u300 then
            DoTextFadeIn()
        end
    end

    BindableEvent_3:Fire(true)
end

function chatBarFocusLost(a1, a2)
    -- Line: 643
    -- upvalues: BindableEvent_3 (val), u230 (val), u0 (val), u225 (val), u217 (val), ChatSettings (val), u261 (val)
    DoBackgroundFadeIn()
    BindableEvent_3:Fire(false)

    if a1 then
        local v1
        local Text = u230:GetTextBox().Text

        if u230:IsInCustomState() then
            local CustomMessage = u230:GetCustomMessage()

            if CustomMessage then
                Text = CustomMessage
            end

            v1 = u230:CustomStateProcessCompletedMessage(Text)
            u230:ResetCustomState()

            if v1 then
                return
            end
        end

        local TextBox = u230:GetTextBox()
        TextBox.Text = ""

        if Text ~= "" then
            u0.MessagePosted:fire(Text)

            if not u225:ProcessCompletedChatMessage(Text, u217) then
                if ChatSettings.DisallowedWhiteSpace then
                    v1 = #ChatSettings.DisallowedWhiteSpace

                    for i = 1, v1 do
                        Text = if ChatSettings.DisallowedWhiteSpace[i] ~= "\t" then
                            string.gsub(Text, ChatSettings.DisallowedWhiteSpace[i], "")
                        else
                            string.gsub(Text, ChatSettings.DisallowedWhiteSpace[i], " ")
                    end
                end

                local v2 = string.gsub(string.gsub(Text, "\n", ""), "[ ]+", " ")
                local TargetMessageChannel = u217:GetTargetMessageChannel()

                if TargetMessageChannel then
                    u261:SendMessage(v2, TargetMessageChannel)
                    return
                end

                u261:SendMessage(v2, nil)
            end
        end
    end
end

local u510 = {}

function setupChatBarConnections() -- Line: 694; upvalues: u510 (ref), u230 (val)
    local v1 = #u510

    for i = 1, v1 do
        u510[i]:Disconnect()
    end

    u510 = {}
    v1 = (u230:GetTextBox()).FocusLost:connect(chatBarFocusLost)

    table.insert(u510, v1)

    v1 = (u230:GetTextBox()).Focused:connect(chatBarFocused)
    table.insert(u510, v1)
end

setupChatBarConnections()
u230.GuiObjectsChanged:connect(setupChatBarConnections)

function getEchoMessagesInGeneral() -- Line: 710; upvalues: ChatSettings (val)
    if ChatSettings.EchoMessagesInGeneralChannel == nil then
        return true
    end

    return ChatSettings.EchoMessagesInGeneralChannel
end

v5.OnMessageDoneFiltering.OnClientEvent:connect(function(a1)
    -- Line: 717
    -- upvalues: ChatSettings (val), LocalPlayer (ref), u217 (val)
    if not ChatSettings.ShowUserOwnFilteredMessage and a1.FromSpeaker == LocalPlayer.Name then
        return
    end

    local OriginalChannel = a1.OriginalChannel
    local Channel = u217:GetChannel(OriginalChannel)

    if Channel then
        Channel:UpdateMessageFiltered(a1)
    end

    if getEchoMessagesInGeneral()
        and ChatSettings.GeneralChannelName
        and OriginalChannel ~= ChatSettings.GeneralChannelName then
        local Channel_2 = u217:GetChannel(ChatSettings.GeneralChannelName)

        if Channel_2 then
            Channel_2:UpdateMessageFiltered(a1)
        end
    end
end)

v5.OnNewMessage.OnClientEvent:connect(function(a1, a2)
    -- Line: 738
    -- upvalues: u217 (val), LocalPlayer (ref), u220 (val), ChatSettings (val), u0 (val)
    local Channel = u217:GetChannel(a2)

    if Channel then
        Channel:AddMessageToChannel(a1)

        if a1.FromSpeaker ~= LocalPlayer.Name then
            u220:UpdateMessagePostedInChannel(a2)
        end

        if getEchoMessagesInGeneral()
            and ChatSettings.GeneralChannelName
            and a2 ~= ChatSettings.GeneralChannelName then
            local Channel_2 = u217:GetChannel(ChatSettings.GeneralChannelName)

            if Channel_2 then
                Channel_2:AddMessageToChannel(a1)
            end
        end

        u0.MessageCount = u0.MessageCount + 1
        u0.MessagesChanged:fire(u0.MessageCount)
        DoFadeInFromNewInformation()
    end
end)

v5.OnNewSystemMessage.OnClientEvent:connect(function(a1, a2)
    -- Line: 761
    -- upvalues: u217 (val), u220 (val), u0 (val), ChatSettings (val)
    local v1 = a2 or "System"
    local Channel = u217:GetChannel(v1)

    if not Channel then
        warn(string.format("Just received system message for channel I'm not in [%s]", v1))
        return
    end

    Channel:AddMessageToChannel(a1)
    u220:UpdateMessagePostedInChannel(v1)

    u0.MessageCount = u0.MessageCount + 1
    u0.MessagesChanged:fire(u0.MessageCount)
    DoFadeInFromNewInformation()

    if getEchoMessagesInGeneral()
        and ChatSettings.GeneralChannelName
        and v1 ~= ChatSettings.GeneralChannelName then
        local Channel_2 = u217:GetChannel(ChatSettings.GeneralChannelName)

        if Channel_2 then
            Channel_2:AddMessageToChannel(a1)
        end
    end
end)

function HandleChannelJoined(a1, a2, a3, a4, a5, a6)
    -- Line: 786
    -- upvalues: u217 (val), ChatSettings (val), u171 (ref), u230 (val), ChatConstants (val)
    if u217:GetChannel(a1) then
        u217:RemoveChannel(a1)
    end

    if a1 == ChatSettings.GeneralChannelName then
        u171 = true
    end

    if a4 then
        u230:SetChannelNameColor(a1, a4)
    end

    local v1 = u217:AddChannel(a1)

    if v1 then
        local v2

        if a1 == ChatSettings.GeneralChannelName then
            DoSwitchCurrentChannel(a1)
        end

        if a3 then
            v2 = 1

            if ChatSettings.MessageHistoryLengthPerChannel < #a3 then
                v2 = #a3 - ChatSettings.MessageHistoryLengthPerChannel
            end

            local v3 = #a3

            for i = v2, v3 do
                v1:AddMessageToChannel(a3[i])
            end

            if getEchoMessagesInGeneral()
                and a5
                and ChatSettings.GeneralChannelName
                and a1 ~= ChatSettings.GeneralChannelName then
                local Channel = u217:GetChannel(ChatSettings.GeneralChannelName)

                if Channel then
                    Channel:AddMessagesToChannelByTimeStamp(a3, v2)
                end
            end
        end

        if a2 ~= "" then
            v2 = {
                ID = -1,
                SpeakerUserId = 0,
                IsFiltered = true,
                OriginalChannel = a1,
                MessageLength = string.len(a2),
                MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(a2)),
                Message = trimTrailingSpaces(a2),
                MessageType = ChatConstants.MessageTypeWelcome,
                Time = os.time(),
            }
            v1:AddMessageToChannel(v2)

            if getEchoMessagesInGeneral()
                and a6
                and not ChatSettings.ShowChannelsBar
                and a1 ~= ChatSettings.GeneralChannelName then
                local Channel_2 = u217:GetChannel(ChatSettings.GeneralChannelName)

                if Channel_2 then
                    Channel_2:AddMessageToChannel(v2)
                end
            end
        end

        DoFadeInFromNewInformation()
    end
end

v5.OnChannelJoined.OnClientEvent:connect(function(a1, a2, a3, a4) -- Line: 859
    HandleChannelJoined(a1, a2, a3, a4, false, true)
end)

v5.OnChannelLeft.OnClientEvent:connect(function(a1) -- Line: 863; upvalues: u217 (val)
    u217:RemoveChannel(a1)
    DoFadeInFromNewInformation()
end)

v5.OnMuted.OnClientEvent:connect(function(a1) -- Line: 869
end)

v5.OnUnmuted.OnClientEvent:connect(function(a1) -- Line: 873
end)

v5.OnMainChannelSet.OnClientEvent:connect(function(a1) -- Line: 877
    DoSwitchCurrentChannel(a1)
end)

coroutine.wrap(function() -- Line: 881; upvalues: DefaultChatSystemChatEvents (val), u230 (val)
    local ChannelNameColorUpdated = DefaultChatSystemChatEvents:WaitForChild("ChannelNameColorUpdated", 5)

    if ChannelNameColorUpdated then
        ChannelNameColorUpdated.OnClientEvent:connect(function(a1, a2) -- Line: 885; upvalues: u230 (upval)
            u230:SetChannelNameColor(a1, a2)
        end)
    end
end)()

local u586 = nil
local u587 = nil
local u588 = nil
local u589 = nil

pcall(function() -- Line: 896; upvalues: u586 (ref), StarterGui (val), u587 (ref), u588 (ref), u589 (ref)
    u586 = StarterGui:GetCore("PlayerBlockedEvent")
    u587 = StarterGui:GetCore("PlayerMutedEvent")
    u588 = StarterGui:GetCore("PlayerUnblockedEvent")
    u589 = StarterGui:GetCore("PlayerUnmutedEvent")
end)

function SendSystemMessageToSelf(a1) -- Line: 903; upvalues: u217 (val), ChatConstants (val)
    local CurrentChannel = u217:GetCurrentChannel()

    if CurrentChannel then
        CurrentChannel:AddMessageToChannel({
            ID = -1,
            SpeakerUserId = 0,
            IsFiltered = true,
            OriginalChannel = CurrentChannel.Name,
            MessageLength = string.len(a1),
            MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(a1)),
            Message = trimTrailingSpaces(a1),
            MessageType = ChatConstants.MessageTypeSystem,
            Time = os.time(),
        })
    end
end

function MutePlayer(a1) -- Line: 926; upvalues: DefaultChatSystemChatEvents (val)
    local MutePlayerRequest = DefaultChatSystemChatEvents:FindFirstChild("MutePlayerRequest")

    if MutePlayerRequest then
        return MutePlayerRequest:InvokeServer(a1.Name)
    end

    return false
end

if u586 then
    u586.Event:connect(function(a1) -- Line: 935; upvalues: ChatSettings (val), u84 (ref)
        if MutePlayer(a1) then
            local DisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
                a1.Name
            else
                a1.DisplayName
            SendSystemMessageToSelf(string.gsub(u84:Get("GameChat_ChatMain_SpeakerHasBeenBlocked", (string.format("Speaker '%s' has been blocked.", DisplayName))), "{RBX_NAME}", DisplayName))
        end
    end)
end

if u587 then
    u587.Event:connect(function(a1) -- Line: 959; upvalues: ChatSettings (val), u84 (ref)
        if MutePlayer(a1) then
            local DisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
                a1.Name
            else
                a1.DisplayName
            SendSystemMessageToSelf(string.gsub(u84:Get("GameChat_ChatMain_SpeakerHasBeenMuted", (string.format("Speaker '%s' has been muted.", DisplayName))), "{RBX_NAME}", DisplayName))
        end
    end)
end

function UnmutePlayer(a1) -- Line: 982; upvalues: DefaultChatSystemChatEvents (val)
    local UnMutePlayerRequest = DefaultChatSystemChatEvents:FindFirstChild("UnMutePlayerRequest")

    if UnMutePlayerRequest then
        return UnMutePlayerRequest:InvokeServer(a1.Name)
    end

    return false
end

if u588 then
    u588.Event:connect(function(a1) -- Line: 991; upvalues: ChatSettings (val), u84 (ref)
        if UnmutePlayer(a1) then
            local DisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
                a1.Name
            else
                a1.DisplayName
            SendSystemMessageToSelf(string.gsub(u84:Get("GameChat_ChatMain_SpeakerHasBeenUnBlocked", (string.format("Speaker '%s' has been unblocked.", DisplayName))), "{RBX_NAME}", DisplayName))
        end
    end)
end

if u589 then
    u589.Event:connect(function(a1) -- Line: 1015; upvalues: ChatSettings (val), u84 (ref)
        if UnmutePlayer(a1) then
            local DisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
                a1.Name
            else
                a1.DisplayName
            SendSystemMessageToSelf(string.gsub(u84:Get("GameChat_ChatMain_SpeakerHasBeenUnMuted", (string.format("Speaker '%s' has been unmuted.", DisplayName))), "{RBX_NAME}", DisplayName))
        end
    end)
end

spawn(function() -- Line: 1038; upvalues: LocalPlayer (ref), StarterGui (val), DefaultChatSystemChatEvents (val)
    if 0 < LocalPlayer.UserId then
        pcall(function() -- Line: 1041; upvalues: StarterGui (upval), DefaultChatSystemChatEvents (upval)
            local Core = StarterGui:GetCore("GetBlockedUserIds")

            if #Core > 0 then
                local SetBlockedUserIdsRequest = DefaultChatSystemChatEvents:FindFirstChild("SetBlockedUserIdsRequest")

                if SetBlockedUserIdsRequest then
                    SetBlockedUserIdsRequest:FireServer(Core)
                end
            end
        end)
    end
end)

spawn(function() -- Line: 1053; upvalues: Chat (val), LocalPlayer (ref), u153 (ref), RunService (val)
    local success, err = pcall(function() -- Line: 1054; upvalues: Chat (upval), LocalPlayer (upval)
        return Chat:CanUserChatAsync(LocalPlayer.UserId)
    end)

    if success then
        u153 = RunService:IsStudio() or err
    end
end)

local v7 = v5.GetInitDataRequest:InvokeServer()

for k2, i in pairs(v7.Channels) do
    if i[1] == ChatSettings.GeneralChannelName then
        HandleChannelJoined(i[1], i[2], i[3], i[4], true, false)
    end
end

for k3, j in pairs(v7.Channels) do
    if j[1] ~= ChatSettings.GeneralChannelName then
        HandleChannelJoined(j[1], j[2], j[3], j[4], true, false)
    end
end

return u0