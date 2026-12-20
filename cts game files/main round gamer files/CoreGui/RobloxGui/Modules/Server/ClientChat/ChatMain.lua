-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChatMain
-- Decompile time: 43.55 ms

local u0 = {Visible = nil, IsCoreGuiEnabled = nil, TopbarEnabled = nil, VisibilityStateChanged = nil}
local v1 = false
local success, err = pcall(function() -- Line: 22
    return UserSettings():IsUserFeatureEnabled("UserHandleFriendJoinNotifierOnClient")
end)

if success then
    v1 = err
end

local success_2, err_2 = pcall(function() -- Line: 32
    return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
local u16 = success_2 and err_2
local success_3, err_3 = pcall(function() -- Line: 39
    return UserSettings():IsUserFeatureEnabled("UserAddBetterConsoleCheckForLegacyChat")
end)

game:GetService("RunService")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Chat = game:GetService("Chat")
local StarterGui = game:GetService("StarterGui")

game:GetService("ContextActionService")

local DefaultChatSystemChatEvents = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
local DefaultChatSystemChatEvents_2 = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local MessageCreatorModules = ClientChatModules:WaitForChild("MessageCreatorModules")
local Util = require(MessageCreatorModules:WaitForChild("Util"))
local u86 = nil

pcall(function() -- Line: 63; upvalues: u86 (ref)
    u86 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u86 == nil then
    u86 = {}

    function u86.Get(a1, a2, a3) -- Line: 64
        return a3
    end
end

local u95 = nil

if u16 then
    u95 = script:FindFirstChild("ChatTranslationEnabled")

    if u95 == nil then
        local u96 = nil
        u96 = (script.ChildAdded:Connect(function(a1) -- Line: 71; upvalues: u95 (ref), u96 (ref)
            if a1.Name == "ChatTranslationEnabled" then
                u95 = a1
                u96:Disconnect()
            end
        end))
    end
end

local u104 = 10
local u105 = {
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
local u106 = {}
local BindableEvent = Instance.new("BindableEvent")

function TryRemoveChildWithVerifyingIsCorrectType(a1) -- Line: 104; upvalues: u105 (val), u106 (val), u104 (ref)
    if u105[a1.Name] and a1:IsA(u105[a1.Name]) then
        u105[a1.Name] = nil
        u106[a1.Name] = a1
        u104 = u104 - 1
    end
end

for k, v in pairs(DefaultChatSystemChatEvents_2:GetChildren()) do
    TryRemoveChildWithVerifyingIsCorrectType(v)
end

if u104 > 0 then
    local v2 = DefaultChatSystemChatEvents_2.ChildAdded:connect(function(a1)
        -- Line: 117
        -- upvalues: u104 (ref), BindableEvent (val)
        TryRemoveChildWithVerifyingIsCorrectType(a1)

        if u104 < 1 then
            BindableEvent:Fire()
        end
    end)
    BindableEvent.Event:wait()
    v2:disconnect()
    BindableEvent:Destroy()
end

local v3 = u106
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local u172 = true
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

if success_3 and err_3 and game:GetService("GuiService"):IsTenFootInterface() then
    ScreenGui.Enabled = false
end

local u203 = false
local _script = script
local ChatWindow = require(_script:WaitForChild("ChatWindow"))
local ChatBar = require(_script:WaitForChild("ChatBar"))
local ChannelsBar = require(_script:WaitForChild("ChannelsBar"))

require(_script:WaitForChild("MessageLabelCreator"))

local MessageLogDisplay = require(_script:WaitForChild("MessageLogDisplay"))
require(_script:WaitForChild("ChatChannel"))

local CommandProcessor = require(_script:WaitForChild("CommandProcessor"))
local u248 = ChatWindow.new()
local u250 = ChannelsBar.new()
local u252 = MessageLogDisplay.new()
local u254 = CommandProcessor.new()
local u258 = ChatBar.new(u254, u248)

u248:CreateGuiObjects(ScreenGui)
u248:RegisterChatBar(u258)
u248:RegisterChannelsBar(u250)
u248:RegisterMessageLogDisplay(u252)
Util:RegisterChatWindow(u248)

local MessageSender = require(_script:WaitForChild("MessageSender"))
MessageSender:RegisterSayMessageFunction(v3.SayMessageRequest)

if not UserInputService.TouchEnabled then
    u258:SetTextLabelText((u86:Get("GameChat_ChatMain_ChatBarText", "To chat click here or press \"/\" key")))
else
    u258:SetTextLabelText((u86:Get("GameChat_ChatMain_ChatBarTextTouch", "Tap here to chat")))
end

spawn(function() -- Line: 204; upvalues: _script (val), ChatSettings (val), u248 (val)
    local v1, v2
    local CurveUtil = require(_script:WaitForChild("CurveUtil"))
    local v3 = 1 / (ChatSettings.ChatAnimationFPS or 20)
    local v4 = tick()

    while true do
        v1 = tick()
        v2 = CurveUtil:DeltaTimeToTimescale(v1 - v4)

        if v2 ~= 0 then
            u248:Update(v2)
        end

        v4 = v1
        wait(v3)
    end
end)

function CheckIfPointIsInSquare(a1, a2, a3) -- Line: 230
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

local u332 = false
local u333 = false
local u334 = 0
local u335 = 0
local BindableEvent_2 = Instance.new("BindableEvent")
local BindableEvent_3 = Instance.new("BindableEvent")
local BindableEvent_4 = Instance.new("BindableEvent")

function DoBackgroundFadeIn(a1)
    -- Line: 244
    -- upvalues: u335 (ref), u332 (ref), BindableEvent_2 (val), u248 (val), ChatSettings (val), u252 (val)
    -- upvalues: MessageLogDisplay (val)
    u335 = tick()
    u332 = false

    BindableEvent_2:Fire()
    u248:FadeInBackground(a1 or ChatSettings.ChatDefaultFadeDuration)

    if u248:GetCurrentChannel() then
        local Scroller = u252.Scroller
        Scroller.ScrollingEnabled = true
        Scroller.ScrollBarThickness = MessageLogDisplay.ScrollBarThickness
    end
end

function DoBackgroundFadeOut(a1)
    -- Line: 259
    -- upvalues: u335 (ref), u332 (ref), BindableEvent_2 (val), u248 (val), ChatSettings (val), u252 (val)
    u335 = tick()
    u332 = true

    BindableEvent_2:Fire()
    u248:FadeOutBackground(a1 or ChatSettings.ChatDefaultFadeDuration)

    if u248:GetCurrentChannel() then
        local Scroller = u252.Scroller
        Scroller.ScrollingEnabled = false
        Scroller.ScrollBarThickness = 0
    end
end

function DoTextFadeIn(a1)
    -- Line: 274
    -- upvalues: u334 (ref), u333 (ref), BindableEvent_2 (val), u248 (val), ChatSettings (val)
    u334 = tick()
    u333 = false

    BindableEvent_2:Fire()
    u248:FadeInText((a1 or ChatSettings.ChatDefaultFadeDuration) * 0)
end

function DoTextFadeOut(a1)
    -- Line: 281
    -- upvalues: u334 (ref), u333 (ref), BindableEvent_2 (val), u248 (val), ChatSettings (val)
    u334 = tick()
    u333 = true

    BindableEvent_2:Fire()
    u248:FadeOutText(a1 or ChatSettings.ChatDefaultFadeDuration)
end

function DoFadeInFromNewInformation() -- Line: 288; upvalues: ChatSettings (val)
    DoTextFadeIn()

    if ChatSettings.ChatShouldFadeInFromNewInformation then
        DoBackgroundFadeIn()
    end
end

function InstantFadeIn() -- Line: 295
    DoBackgroundFadeIn(0)
    DoTextFadeIn(0)
end

function InstantFadeOut() -- Line: 300
    DoBackgroundFadeOut(0)
    DoTextFadeOut(0)
end

local u354 = nil

function UpdateFadingForMouseState(a1) -- Line: 306; upvalues: u354 (ref), BindableEvent_3 (val), u258 (val)
    u354 = a1
    BindableEvent_3:Fire()

    if u258:IsFocused() then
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
    -- Line: 322
    -- upvalues: RunService (val), u354 (ref), u258 (val), BindableEvent_3 (val), BindableEvent_4 (val), u332 (ref)
    -- upvalues: u335 (ref), ChatSettings (val), u333 (ref), u334 (ref), BindableEvent_2 (val)
    while true do
        RunService.RenderStepped:wait()

        while true do
            if u354 then
                if u354 then
                    BindableEvent_3.Event:wait()
                end

                if u258:IsFocused() then
                    BindableEvent_4.Event:wait()
                end

                continue
            end

            if not u258:IsFocused() then
                break
            end

            if u354 then
                BindableEvent_3.Event:wait()
            end

            if u258:IsFocused() then
                BindableEvent_4.Event:wait()
            end
        end

        if u332 then
            if u333 then
                BindableEvent_2.Event:wait()
            elseif ChatSettings.ChatWindowTextFadeOutTime < tick() - u334 then
                DoTextFadeOut()
            end
        elseif ChatSettings.ChatWindowBackgroundFadeOutTime < tick() - u335 then
            DoBackgroundFadeOut()
        end
    end
end)

function getClassicChatEnabled() -- Line: 355; upvalues: ChatSettings (val), Players (val)
    if ChatSettings.ClassicChatEnabled ~= nil then
        return ChatSettings.ClassicChatEnabled
    end

    return Players.ClassicChat
end

function getBubbleChatEnabled() -- Line: 362; upvalues: ChatSettings (val), Players (val)
    if ChatSettings.BubbleChatEnabled ~= nil then
        return ChatSettings.BubbleChatEnabled
    end

    return Players.BubbleChat
end

function bubbleChatOnly() -- Line: 369
    return not getClassicChatEnabled() and getBubbleChatEnabled()
end

function UpdateMousePosition(a1) -- Line: 373; upvalues: u0 (val), ChatSettings (val), u248 (val), u354 (ref)
    if u0.Visible and u0.IsCoreGuiEnabled then
        if not u0.TopbarEnabled and not ChatSettings.ChatOnWithTopBarOff then
            return
        end

        if bubbleChatOnly() then
            return
        end

        local AbsolutePosition = u248.GuiObject.AbsolutePosition
        local AbsoluteSize = u248.GuiObject.AbsoluteSize
        local v1 = CheckIfPointIsInSquare(a1, AbsolutePosition, AbsolutePosition + AbsoluteSize)

        if v1 ~= u354 then
            UpdateFadingForMouseState(v1)
        end
    end
end

UserInputService.InputChanged:connect(function(a1, a2) -- Line: 390
    if a1.UserInputType == Enum.UserInputType.MouseMovement then
        local v1 = Vector2.new(a1.Position.X, a1.Position.Y)
        UpdateMousePosition(v1)
    end
end)

UserInputService.TouchTap:connect(function(a1, a2) -- Line: 397
    UpdateMousePosition(a1[1])
end)

UserInputService.TouchMoved:connect(function(a1, a2) -- Line: 401
    local v1 = Vector2.new(a1.Position.X, a1.Position.Y)
    UpdateMousePosition(v1)
end)

UserInputService.Changed:connect(function(a1)
    -- Line: 406
    -- upvalues: UserInputService (val), u248 (val), ScreenGui (val)
    if a1 == "MouseBehavior" and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        local AbsolutePosition = u248.GuiObject.AbsolutePosition
        local AbsoluteSize = u248.GuiObject.AbsoluteSize
        local AbsoluteSize_2 = ScreenGui.AbsoluteSize

        if CheckIfPointIsInSquare(AbsoluteSize_2 / 2, AbsolutePosition, AbsolutePosition + AbsoluteSize) then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        end
    end
end)

UpdateFadingForMouseState(true)
UpdateFadingForMouseState(false)

local v4 = {
    Signal = function() -- Line: 431
        local v1 = {}
        local BindableEvent = Instance.new("BindableEvent")
        local u4 = nil
        local u5 = nil

        function v1.fire(a1, ...) -- Line: 439; upvalues: u4 (ref), u5 (ref), BindableEvent (val)
            u4 = {...}
            u5 = select("#", ...)

            BindableEvent:Fire()
        end

        function v1.connect(a1, a2) -- Line: 445; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
            if not a2 then
                error("connect(nil)", 2)
            end

            return BindableEvent.Event:connect(function() -- Line: 447; upvalues: a2 (val), u4 (upval), u5 (upval)
                local v1 = u5
                a2(unpack(u4, 1, v1))
            end)
        end

        function v1.wait(a1) -- Line: 452; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
            BindableEvent.Event:wait()
            assert(u4, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")

            return unpack(u4, 1, u5)
        end

        return v1
    end,
}

function SetVisibility(a1) -- Line: 463; upvalues: u248 (val), u0 (val)
    u248:SetVisible(a1)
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

local DoChatBarFocus = nil
u0.TopbarEnabled = true
u0.MessageCount = 0
u0.Visible = true
u0.IsCoreGuiEnabled = true

function u0.ToggleVisibility(a1) -- Line: 485; upvalues: u248 (val)
    SetVisibility(not u248:GetVisible())
end

function u0.SetVisible(a1, a2) -- Line: 489; upvalues: u248 (val)
    if u248:GetVisible() ~= a2 then
        SetVisibility(a2)
    end
end

function u0.FocusChatBar(a1) -- Line: 495; upvalues: u258 (val)
    u258:CaptureFocus()
end

function u0.EnterWhisperState(a1, a2) -- Line: 499; upvalues: u258 (val)
    u258:EnterWhisperState(a2)
end

function u0.GetVisibility(a1) -- Line: 503; upvalues: u248 (val)
    return u248:GetVisible()
end

function u0.GetMessageCount(a1) -- Line: 507
    return a1.MessageCount
end

function u0.TopbarEnabledChanged(a1, a2) -- Line: 511
    a1.TopbarEnabled = a2
    a1.CoreGuiEnabled:fire(((game:GetService("StarterGui")):GetCoreGuiEnabled(Enum.CoreGuiType.Chat)))
end

function u0.IsFocused(a1, a2) -- Line: 516; upvalues: u258 (val)
    return u258:IsFocused()
end

u0.ChatBarFocusChanged = v4.Signal()
u0.VisibilityStateChanged = v4.Signal()
u0.MessagesChanged = v4.Signal()
u0.MessagePosted = v4.Signal()
u0.CoreGuiEnabled = v4.Signal()
u0.ChatMakeSystemMessageEvent = v4.Signal()
u0.ChatWindowPositionEvent = v4.Signal()
u0.ChatWindowSizeEvent = v4.Signal()
u0.ChatBarDisabledEvent = v4.Signal()

function u0.fChatWindowPosition(a1) -- Line: 534; upvalues: u248 (val)
    return u248.GuiObject.Position
end

function u0.fChatWindowSize(a1) -- Line: 538; upvalues: u248 (val)
    return u248.GuiObject.Size
end

function u0.fChatBarDisabled(a1) -- Line: 542; upvalues: u258 (val)
    return not u258:GetEnabled()
end

function u0.SpecialKeyPressed(a1, a2, a3) -- Line: 546; upvalues: u172 (ref), DoChatBarFocus (ref)
    if a2 == Enum.SpecialKey.ChatHotkey and u172 then
        DoChatBarFocus()
    end
end

u0.CoreGuiEnabled:connect(function(a1) -- Line: 555; upvalues: u0 (val), ChatSettings (val), u248 (val), u258 (val)
    u0.IsCoreGuiEnabled = a1
    local v1 = a1 and (u0.TopbarEnabled or ChatSettings.ChatOnWithTopBarOff)

    u248:SetCoreGuiEnabled(v1)

    if v1 then
        InstantFadeIn()
        return
    end

    u258:ReleaseFocus()
    InstantFadeOut()
end)

function trimTrailingSpaces(a1) -- Line: 570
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
    -- Line: 583
    -- upvalues: u203 (ref), ChatSettings (val), u248 (val), ChatConstants (val), u250 (val), u0 (val)
    if a1.Text and type(a1.Text) == "string" then
        while not u203 do
            wait()
        end

        local GeneralChannelName = ChatSettings.GeneralChannelName
        local Channel = u248:GetChannel(GeneralChannelName)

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

            u250:UpdateMessagePostedInChannel(GeneralChannelName)

            u0.MessageCount = u0.MessageCount + 1
            u0.MessagesChanged:fire(u0.MessageCount)
        end
    end
end)

u0.ChatBarDisabledEvent:connect(function(a1) -- Line: 613; upvalues: u172 (ref), u258 (val)
    if u172 then
        u258:SetEnabled(not a1)

        if a1 then
            u258:ReleaseFocus()
        end
    end
end)

u0.ChatWindowSizeEvent:connect(function(a1) -- Line: 622; upvalues: u248 (val)
    u248.GuiObject.Size = a1
end)

u0.ChatWindowPositionEvent:connect(function(a1) -- Line: 626; upvalues: u248 (val)
    u248.GuiObject.Position = a1
end)

function DoChatBarFocus() -- Line: 634; upvalues: u248 (val), u258 (val), u0 (val)
    if not u248:GetCoreGuiEnabled() or not u258:GetEnabled() then
        return
    end

    if not u258:IsFocused() and u258:GetVisible() then
        u0:SetVisible(true)
        InstantFadeIn()
        u258:CaptureFocus()
        u0.ChatBarFocusChanged:fire(true)
    end
end

BindableEvent_4.Event:connect(function(a1) -- Line: 646; upvalues: u0 (val)
    u0.ChatBarFocusChanged:fire(a1)
end)

function DoSwitchCurrentChannel(a1) -- Line: 650; upvalues: u248 (val)
    if u248:GetChannel(a1) then
        u248:SwitchCurrentChannel(a1)
    end
end

function SendMessageToSelfInTargetChannel(a1, a2, a3) -- Line: 656; upvalues: u248 (val), ChatConstants (val)
    local Channel = u248:GetChannel(a2)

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

function chatBarFocused() -- Line: 677; upvalues: u354 (ref), u333 (ref), BindableEvent_4 (val)
    if not u354 then
        DoBackgroundFadeIn()

        if u333 then
            DoTextFadeIn()
        end
    end

    BindableEvent_4:Fire(true)
end

function chatBarFocusLost(a1, a2)
    -- Line: 689
    -- upvalues: BindableEvent_4 (val), u258 (val), u0 (val), u254 (val), u248 (val), ChatSettings (val)
    -- upvalues: MessageSender (val)
    DoBackgroundFadeIn()
    BindableEvent_4:Fire(false)

    if a1 then
        local Text = u258:GetTextBox().Text

        if u258:IsInCustomState() then
            local CustomMessage = u258:GetCustomMessage()

            if CustomMessage then
                Text = CustomMessage
            end

            local v1 = u258:CustomStateProcessCompletedMessage(Text)
            u258:ResetCustomState()

            if v1 then
                return
            end
        end

        local TextBox = u258:GetTextBox()
        TextBox.Text = ""

        if Text ~= "" then
            u0.MessagePosted:fire(Text)

            if not u254:ProcessCompletedChatMessage(Text, u248) then
                if ChatSettings.DisallowedWhiteSpace then
                    local v2 = #ChatSettings.DisallowedWhiteSpace

                    for i = 1, v2 do
                        Text = if ChatSettings.DisallowedWhiteSpace[i] ~= "\t" then
                            string.gsub(Text, ChatSettings.DisallowedWhiteSpace[i], "")
                        else
                            string.gsub(Text, ChatSettings.DisallowedWhiteSpace[i], " ")
                    end
                end

                local v3 = string.gsub(string.gsub(Text, "\n", ""), "[ ]+", " ")
                local TargetMessageChannel = u248:GetTargetMessageChannel()

                if TargetMessageChannel then
                    MessageSender:SendMessage(v3, TargetMessageChannel)
                    return
                end

                MessageSender:SendMessage(v3, nil)
            end
        end
    end
end

local u492 = {}

function setupChatBarConnections() -- Line: 740; upvalues: u492 (ref), u258 (val)
    local v1 = #u492

    for i = 1, v1 do
        u492[i]:Disconnect()
    end

    u492 = {}
    v1 = (u258:GetTextBox()).FocusLost:connect(chatBarFocusLost)

    table.insert(u492, v1)

    local v2 = (u258:GetTextBox()).Focused:connect(chatBarFocused)
    table.insert(u492, v2)
end

setupChatBarConnections()
u258.GuiObjectsChanged:connect(setupChatBarConnections)

function getEchoMessagesInGeneral() -- Line: 756; upvalues: ChatSettings (val)
    if ChatSettings.EchoMessagesInGeneralChannel == nil then
        return true
    end

    return ChatSettings.EchoMessagesInGeneralChannel
end

v3.OnMessageDoneFiltering.OnClientEvent:connect(function(a1)
    -- Line: 763
    -- upvalues: ChatSettings (val), LocalPlayer (ref), u248 (val)
    if not ChatSettings.ShowUserOwnFilteredMessage and a1.FromSpeaker == LocalPlayer.Name then
        return
    end

    local OriginalChannel = a1.OriginalChannel
    local Channel = u248:GetChannel(OriginalChannel)

    if Channel then
        Channel:UpdateMessageFiltered(a1)
    end

    if getEchoMessagesInGeneral()
        and ChatSettings.GeneralChannelName
        and OriginalChannel ~= ChatSettings.GeneralChannelName then
        local Channel_2 = u248:GetChannel(ChatSettings.GeneralChannelName)

        if Channel_2 then
            Channel_2:UpdateMessageFiltered(a1)
        end
    end
end)

v3.OnNewMessage.OnClientEvent:connect(function(a1, a2)
    -- Line: 784
    -- upvalues: u248 (val), LocalPlayer (ref), u250 (val), ChatSettings (val), u0 (val)
    local Channel = u248:GetChannel(a2)

    if Channel then
        Channel:AddMessageToChannel(a1)

        if a1.FromSpeaker ~= LocalPlayer.Name then
            u250:UpdateMessagePostedInChannel(a2)
        end

        if getEchoMessagesInGeneral()
            and ChatSettings.GeneralChannelName
            and a2 ~= ChatSettings.GeneralChannelName then
            local Channel_2 = u248:GetChannel(ChatSettings.GeneralChannelName)

            if Channel_2 then
                Channel_2:AddMessageToChannel(a1)
            end
        end

        u0.MessageCount = u0.MessageCount + 1
        u0.MessagesChanged:fire(u0.MessageCount)
        DoFadeInFromNewInformation()
    end
end)

v3.OnNewSystemMessage.OnClientEvent:connect(function(a1, a2)
    -- Line: 807
    -- upvalues: u248 (val), u250 (val), u0 (val), ChatSettings (val)
    local v1 = a2 or "System"
    local Channel = u248:GetChannel(v1)

    if not Channel then
        warn(string.format("Just received system message for channel I'm not in [%s]", v1))
        return
    end

    Channel:AddMessageToChannel(a1)
    u250:UpdateMessagePostedInChannel(v1)

    u0.MessageCount = u0.MessageCount + 1
    u0.MessagesChanged:fire(u0.MessageCount)
    DoFadeInFromNewInformation()

    if getEchoMessagesInGeneral()
        and ChatSettings.GeneralChannelName
        and v1 ~= ChatSettings.GeneralChannelName then
        local Channel_2 = u248:GetChannel(ChatSettings.GeneralChannelName)

        if Channel_2 then
            Channel_2:AddMessageToChannel(a1)
        end
    end
end)

function HandleChannelJoined(a1, a2, a3, a4, a5, a6)
    -- Line: 833
    -- upvalues: u248 (val), ChatSettings (val), u203 (ref), u258 (val), ChatConstants (val), u86 (ref), u16 (ref)
    -- upvalues: u95 (ref)
    if u248:GetChannel(a1) then
        u248:RemoveChannel(a1)
    end

    if a1 == ChatSettings.GeneralChannelName then
        u203 = true
    end

    if a4 then
        u258:SetChannelNameColor(a1, a4)
    end

    local v1 = u248:AddChannel(a1)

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
                local Channel = u248:GetChannel(ChatSettings.GeneralChannelName)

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
                local Channel_2 = u248:GetChannel(ChatSettings.GeneralChannelName)

                if Channel_2 then
                    Channel_2:AddMessageToChannel(v2)
                end
            end
        end

        v2 = u86:Get("GameChat_ChatMain_ChatTranslationOnboarding", "Text chat will be translated into your language. Tap the symbol in front of the message to see the original. You can turn off translations in the Settings menu.")

        if u16
            and v2 ~= ""
            and a1 == ChatSettings.GeneralChannelName
            and u95 ~= nil
            and u95.Value then
            v1:AddMessageToChannel({
                ID = -2,
                SpeakerUserId = 0,
                IsFiltered = true,
                OriginalChannel = a1,
                MessageLength = string.len(v2),
                MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(v2)),
                Message = trimTrailingSpaces(v2),
                MessageType = ChatConstants.MessageTypeWelcome,
                Time = os.time(),
            })
        end

        DoFadeInFromNewInformation()
    end
end

v3.OnChannelJoined.OnClientEvent:connect(function(a1, a2, a3, a4) -- Line: 925
    HandleChannelJoined(a1, a2, a3, a4, false, true)
end)

v3.OnChannelLeft.OnClientEvent:connect(function(a1) -- Line: 929; upvalues: u248 (val)
    u248:RemoveChannel(a1)
    DoFadeInFromNewInformation()
end)

v3.OnMuted.OnClientEvent:connect(function(a1) -- Line: 935
end)

v3.OnUnmuted.OnClientEvent:connect(function(a1) -- Line: 941
end)

v3.OnMainChannelSet.OnClientEvent:connect(function(a1) -- Line: 945
    DoSwitchCurrentChannel(a1)
end)

coroutine.wrap(function() -- Line: 949; upvalues: DefaultChatSystemChatEvents (val), u258 (val)
    local ChannelNameColorUpdated = DefaultChatSystemChatEvents:WaitForChild("ChannelNameColorUpdated", 5)

    if ChannelNameColorUpdated then
        ChannelNameColorUpdated.OnClientEvent:connect(function(a1, a2) -- Line: 953; upvalues: u258 (upval)
            u258:SetChannelNameColor(a1, a2)
        end)
    end
end)()

local u577 = nil
local u578 = nil
local u579 = nil
local u580 = nil

pcall(function() -- Line: 969; upvalues: u577 (ref), StarterGui (val), u578 (ref), u579 (ref), u580 (ref)
    u577 = StarterGui:GetCore("PlayerBlockedEvent")
    u578 = StarterGui:GetCore("PlayerMutedEvent")
    u579 = StarterGui:GetCore("PlayerUnblockedEvent")
    u580 = StarterGui:GetCore("PlayerUnmutedEvent")
end)

function SendSystemMessageToSelf(a1) -- Line: 976; upvalues: u248 (val), ChatConstants (val)
    local CurrentChannel = u248:GetCurrentChannel()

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

function MutePlayer(a1) -- Line: 998; upvalues: DefaultChatSystemChatEvents (val)
    local MutePlayerRequest = DefaultChatSystemChatEvents:FindFirstChild("MutePlayerRequest")

    if MutePlayerRequest then
        return MutePlayerRequest:InvokeServer(a1.Name)
    end

    return false
end

if u577 then
    u577.Event:connect(function(a1) -- Line: 1007; upvalues: ChatSettings (val), u86 (ref)
        if MutePlayer(a1) then
            local DisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
                a1.Name
            else
                a1.DisplayName
            SendSystemMessageToSelf(
                u86:Get(
                    "GameChat_ChatMain_SpeakerHasBeenBlocked",
                    string.format("Speaker '%s' has been blocked.", DisplayName),
                    {RBX_NAME = DisplayName}
                )
            )
        end
    end)
end

if v1 then
    local function ShowFriendJoinNotification() -- Line: 1029; upvalues: ChatSettings (val)
        if ChatSettings.ShowFriendJoinNotification ~= nil then
            return ChatSettings.ShowFriendJoinNotification
        end

        return false
    end

    if if ChatSettings.ShowFriendJoinNotification == nil then
        false
    else
        ChatSettings.ShowFriendJoinNotification then
        Players.PlayerAdded:Connect(function(a1)
            -- Line: 1037
            -- upvalues: LocalPlayer (ref), ChatSettings (val), u86 (ref)
            local success, err = pcall(function() -- Line: 1038; upvalues: a1 (val), LocalPlayer (upval)
                return a1:IsFriendsWith(LocalPlayer.UserId)
            end)

            if success and err then
                local Name = a1.Name

                if ChatSettings.PlayerDisplayNamesEnabled then
                    Name = a1.DisplayName
                end

                local v1 = u86:FormatMessageToSend("GameChat_FriendChatNotifier_JoinMessage", string.format("Your friend %s has joined the game.", Name), "RBX_NAME", Name)
                SendSystemMessageToSelf(v1)
            end
        end)
    end
end

if u578 then
    u578.Event:connect(function(a1) -- Line: 1060; upvalues: ChatSettings (val), u86 (ref)
        if MutePlayer(a1) then
            local DisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
                a1.Name
            else
                a1.DisplayName
            SendSystemMessageToSelf(
                u86:Get(
                    "GameChat_ChatMain_SpeakerHasBeenMuted",
                    string.format("Speaker '%s' has been muted.", DisplayName),
                    {RBX_NAME = DisplayName}
                )
            )
        end
    end)
end

function UnmutePlayer(a1) -- Line: 1081; upvalues: DefaultChatSystemChatEvents (val)
    local UnMutePlayerRequest = DefaultChatSystemChatEvents:FindFirstChild("UnMutePlayerRequest")

    if UnMutePlayerRequest then
        return UnMutePlayerRequest:InvokeServer(a1.Name)
    end

    return false
end

if u579 then
    u579.Event:connect(function(a1) -- Line: 1090; upvalues: ChatSettings (val), u86 (ref)
        if UnmutePlayer(a1) then
            local DisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
                a1.Name
            else
                a1.DisplayName
            SendSystemMessageToSelf(
                u86:Get(
                    "GameChat_ChatMain_SpeakerHasBeenUnBlocked",
                    string.format("Speaker '%s' has been unblocked.", DisplayName),
                    {RBX_NAME = DisplayName}
                )
            )
        end
    end)
end

if u580 then
    u580.Event:connect(function(a1) -- Line: 1112; upvalues: ChatSettings (val), u86 (ref)
        if UnmutePlayer(a1) then
            local DisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
                a1.Name
            else
                a1.DisplayName
            SendSystemMessageToSelf(
                u86:Get(
                    "GameChat_ChatMain_SpeakerHasBeenUnMuted",
                    string.format("Speaker '%s' has been unmuted.", DisplayName),
                    {RBX_NAME = DisplayName}
                )
            )
        end
    end)
end

spawn(function() -- Line: 1135; upvalues: LocalPlayer (ref), StarterGui (val), DefaultChatSystemChatEvents (val)
    if 0 < LocalPlayer.UserId then
        pcall(function() -- Line: 1138; upvalues: StarterGui (upval), DefaultChatSystemChatEvents (upval)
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

spawn(function() -- Line: 1150; upvalues: Chat (val), LocalPlayer (ref), u172 (ref), RunService (val)
    local success, err = pcall(function() -- Line: 1151; upvalues: Chat (upval), LocalPlayer (upval)
        return Chat:CanUserChatAsync(LocalPlayer.UserId)
    end)

    if success then
        u172 = RunService:IsStudio() or err
    end
end)

local v5 = v3.GetInitDataRequest:InvokeServer()

for k2, i in pairs(v5.Channels) do
    if i[1] == ChatSettings.GeneralChannelName then
        HandleChannelJoined(i[1], i[2], i[3], i[4], true, false)
    end
end

for k3, j in pairs(v5.Channels) do
    if j[1] ~= ChatSettings.GeneralChannelName then
        HandleChannelJoined(j[1], j[2], j[3], j[4], true, false)
    end
end

return u0