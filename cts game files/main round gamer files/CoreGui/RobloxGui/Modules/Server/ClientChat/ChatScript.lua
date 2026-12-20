-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChatScript
-- Decompile time: 11.68 ms

local StarterGui = game:GetService("StarterGui")
local GuiService = game:GetService("GuiService")
local Chat = game:GetService("Chat")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))

local function DoEverything() -- Line: 16; upvalues: ChatSettings (val)
    local ChatMain = require(script:WaitForChild("ChatMain"))
    local u7 = {ChatWindow = {}, SetCore = {}, GetCore = {}}
    u7.ChatWindow.ChatTypes = {}
    u7.ChatWindow.ChatTypes.BubbleChatEnabled = ChatSettings.BubbleChatEnabled
    u7.ChatWindow.ChatTypes.ClassicChatEnabled = ChatSettings.ClassicChatEnabled

    local function ConnectEvent(a1) -- Line: 29; upvalues: u7 (val), ChatMain (val)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = a1
        u7.ChatWindow[a1] = BindableEvent

        BindableEvent.Event:connect(function(...) -- Line: 34; upvalues: ChatMain (upval), a1 (val)
            ChatMain[a1](ChatMain, ...)
        end)
    end

    local function ConnectFunction(a1) -- Line: 37; upvalues: u7 (val), ChatMain (val)
        local BindableFunction = Instance.new("BindableFunction")
        BindableFunction.Name = a1
        u7.ChatWindow[a1] = BindableFunction

        function BindableFunction.OnInvoke(...) -- Line: 42; upvalues: ChatMain (upval), a1 (val)
            return ChatMain[a1](ChatMain, ...)
        end
    end

    local function ReverseConnectEvent(a1) -- Line: 45; upvalues: u7 (val), ChatMain (val)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = a1
        u7.ChatWindow[a1] = BindableEvent

        ChatMain[a1]:connect(function(...) -- Line: 50; upvalues: BindableEvent (val)
            BindableEvent:Fire(...)
        end)
    end

    local function ConnectSignal(a1) -- Line: 53; upvalues: u7 (val), ChatMain (val)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = a1
        u7.ChatWindow[a1] = BindableEvent

        BindableEvent.Event:connect(function(...) -- Line: 58; upvalues: ChatMain (upval), a1 (val)
            ChatMain[a1]:fire(...)
        end)
    end

    local function ConnectSetCore(a1) -- Line: 61; upvalues: u7 (val), ChatMain (val)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = a1
        u7.SetCore[a1] = BindableEvent

        BindableEvent.Event:connect(function(...) -- Line: 66; upvalues: ChatMain (upval), a1 (val)
            ChatMain[a1 .. "Event"]:fire(...)
        end)
    end

    local function ConnectGetCore(a1) -- Line: 69; upvalues: u7 (val), ChatMain (val)
        local BindableFunction = Instance.new("BindableFunction")
        BindableFunction.Name = a1
        u7.GetCore[a1] = BindableFunction

        function BindableFunction.OnInvoke(...) -- Line: 74; upvalues: ChatMain (upval), a1 (val)
            return ChatMain["f" .. a1](...)
        end
    end

    local BindableEvent_5 = Instance.new("BindableEvent")
    BindableEvent_5.Name = "ToggleVisibility"
    u7.ChatWindow.ToggleVisibility = BindableEvent_5
    local Event = BindableEvent_5.Event
    local u33 = "ToggleVisibility"

    Event:connect(function(...) -- Line: 34; upvalues: ChatMain (val), u33 (val)
        ChatMain[u33](ChatMain, ...)
    end)

    local BindableEvent_6 = Instance.new("BindableEvent")
    BindableEvent_6.Name = "SetVisible"
    u7.ChatWindow.SetVisible = BindableEvent_6
    local Event_2 = BindableEvent_6.Event
    local u44 = "SetVisible"

    Event_2:connect(function(...) -- Line: 34; upvalues: ChatMain (val), u44 (val)
        ChatMain[u44](ChatMain, ...)
    end)

    local BindableEvent_7 = Instance.new("BindableEvent")
    BindableEvent_7.Name = "FocusChatBar"
    u7.ChatWindow.FocusChatBar = BindableEvent_7
    local Event_3 = BindableEvent_7.Event
    local u55 = "FocusChatBar"

    Event_3:connect(function(...) -- Line: 34; upvalues: ChatMain (val), u55 (val)
        ChatMain[u55](ChatMain, ...)
    end)

    local BindableEvent_8 = Instance.new("BindableEvent")
    BindableEvent_8.Name = "EnterWhisperState"
    u7.ChatWindow.EnterWhisperState = BindableEvent_8
    local Event_4 = BindableEvent_8.Event
    local u66 = "EnterWhisperState"

    Event_4:connect(function(...) -- Line: 34; upvalues: ChatMain (val), u66 (val)
        ChatMain[u66](ChatMain, ...)
    end)

    local BindableFunction = Instance.new("BindableFunction")
    BindableFunction.Name = "GetVisibility"
    u7.ChatWindow.GetVisibility = BindableFunction
    local u76 = "GetVisibility"

    function BindableFunction.OnInvoke(...) -- Line: 42; upvalues: ChatMain (val), u76 (val)
        return ChatMain[u76](ChatMain, ...)
    end

    local BindableFunction_2 = Instance.new("BindableFunction")
    BindableFunction_2.Name = "GetMessageCount"
    u7.ChatWindow.GetMessageCount = BindableFunction_2
    local u83 = "GetMessageCount"

    function BindableFunction_2.OnInvoke(...) -- Line: 42; upvalues: ChatMain (val), u83 (val)
        return ChatMain[u83](ChatMain, ...)
    end

    local BindableEvent_9 = Instance.new("BindableEvent")
    BindableEvent_9.Name = "TopbarEnabledChanged"
    u7.ChatWindow.TopbarEnabledChanged = BindableEvent_9
    local Event_5 = BindableEvent_9.Event
    local u91 = "TopbarEnabledChanged"

    Event_5:connect(function(...) -- Line: 34; upvalues: ChatMain (val), u91 (val)
        ChatMain[u91](ChatMain, ...)
    end)

    local BindableFunction_3 = Instance.new("BindableFunction")
    BindableFunction_3.Name = "IsFocused"
    u7.ChatWindow.IsFocused = BindableFunction_3
    local u101 = "IsFocused"

    function BindableFunction_3.OnInvoke(...) -- Line: 42; upvalues: ChatMain (val), u101 (val)
        return ChatMain[u101](ChatMain, ...)
    end

    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "ChatBarFocusChanged"
    u7.ChatWindow.ChatBarFocusChanged = BindableEvent

    ChatMain.ChatBarFocusChanged:connect(function(...) -- Line: 50; upvalues: BindableEvent (val)
        BindableEvent:Fire(...)
    end)

    local BindableEvent_2 = Instance.new("BindableEvent")
    BindableEvent_2.Name = "VisibilityStateChanged"
    u7.ChatWindow.VisibilityStateChanged = BindableEvent_2

    ChatMain.VisibilityStateChanged:connect(function(...) -- Line: 50; upvalues: BindableEvent_2 (val)
        BindableEvent_2:Fire(...)
    end)

    local BindableEvent_3 = Instance.new("BindableEvent")
    BindableEvent_3.Name = "MessagesChanged"
    u7.ChatWindow.MessagesChanged = BindableEvent_3

    ChatMain.MessagesChanged:connect(function(...) -- Line: 50; upvalues: BindableEvent_3 (val)
        BindableEvent_3:Fire(...)
    end)

    local BindableEvent_4 = Instance.new("BindableEvent")
    BindableEvent_4.Name = "MessagePosted"
    u7.ChatWindow.MessagePosted = BindableEvent_4

    ChatMain.MessagePosted:connect(function(...) -- Line: 50; upvalues: BindableEvent_4 (val)
        BindableEvent_4:Fire(...)
    end)

    local BindableEvent_10 = Instance.new("BindableEvent")
    BindableEvent_10.Name = "CoreGuiEnabled"
    u7.ChatWindow.CoreGuiEnabled = BindableEvent_10
    local Event_6 = BindableEvent_10.Event
    local u149 = "CoreGuiEnabled"

    Event_6:connect(function(...) -- Line: 58; upvalues: ChatMain (val), u149 (val)
        ChatMain[u149]:fire(...)
    end)

    local BindableEvent_11 = Instance.new("BindableEvent")
    BindableEvent_11.Name = "ChatMakeSystemMessage"
    u7.SetCore.ChatMakeSystemMessage = BindableEvent_11
    local Event_7 = BindableEvent_11.Event
    local u160 = "ChatMakeSystemMessage"

    Event_7:connect(function(...) -- Line: 66; upvalues: ChatMain (val), u160 (val)
        ChatMain[u160 .. "Event"]:fire(...)
    end)

    local BindableEvent_12 = Instance.new("BindableEvent")
    BindableEvent_12.Name = "ChatWindowPosition"
    u7.SetCore.ChatWindowPosition = BindableEvent_12
    local Event_8 = BindableEvent_12.Event
    local u171 = "ChatWindowPosition"

    Event_8:connect(function(...) -- Line: 66; upvalues: ChatMain (val), u171 (val)
        ChatMain[u171 .. "Event"]:fire(...)
    end)

    local BindableEvent_13 = Instance.new("BindableEvent")
    BindableEvent_13.Name = "ChatWindowSize"
    u7.SetCore.ChatWindowSize = BindableEvent_13
    local Event_9 = BindableEvent_13.Event
    local u182 = "ChatWindowSize"

    Event_9:connect(function(...) -- Line: 66; upvalues: ChatMain (val), u182 (val)
        ChatMain[u182 .. "Event"]:fire(...)
    end)

    local BindableFunction_4 = Instance.new("BindableFunction")
    BindableFunction_4.Name = "ChatWindowPosition"
    u7.GetCore.ChatWindowPosition = BindableFunction_4
    local u192 = "ChatWindowPosition"

    function BindableFunction_4.OnInvoke(...) -- Line: 74; upvalues: ChatMain (val), u192 (val)
        return ChatMain["f" .. u192](...)
    end

    local BindableFunction_5 = Instance.new("BindableFunction")
    BindableFunction_5.Name = "ChatWindowSize"
    u7.GetCore.ChatWindowSize = BindableFunction_5
    local u199 = "ChatWindowSize"

    function BindableFunction_5.OnInvoke(...) -- Line: 74; upvalues: ChatMain (val), u199 (val)
        return ChatMain["f" .. u199](...)
    end

    local BindableEvent_14 = Instance.new("BindableEvent")
    BindableEvent_14.Name = "ChatBarDisabled"
    u7.SetCore.ChatBarDisabled = BindableEvent_14
    local Event_10 = BindableEvent_14.Event
    local u207 = "ChatBarDisabled"

    Event_10:connect(function(...) -- Line: 66; upvalues: ChatMain (val), u207 (val)
        ChatMain[u207 .. "Event"]:fire(...)
    end)

    local BindableFunction_6 = Instance.new("BindableFunction")
    BindableFunction_6.Name = "ChatBarDisabled"
    u7.GetCore.ChatBarDisabled = BindableFunction_6
    local u217 = "ChatBarDisabled"

    function BindableFunction_6.OnInvoke(...) -- Line: 74; upvalues: ChatMain (val), u217 (val)
        return ChatMain["f" .. u217](...)
    end

    local BindableEvent_15 = Instance.new("BindableEvent")
    BindableEvent_15.Name = "SpecialKeyPressed"
    u7.ChatWindow.SpecialKeyPressed = BindableEvent_15
    local Event_11 = BindableEvent_15.Event
    local u225 = "SpecialKeyPressed"

    Event_11:connect(function(...) -- Line: 34; upvalues: ChatMain (val), u225 (val)
        ChatMain[u225](ChatMain, ...)
    end)

    SetCoreGuiChatConnections(u7)
end

function SetCoreGuiChatConnections(a1) -- Line: 107; upvalues: StarterGui (val)
    local err, success
    local v1 = 0

    while v1 < 10 do
        v1 = v1 + 1
        success, err = pcall(function() -- Line: 111; upvalues: StarterGui (upval), a1 (val)
            StarterGui:SetCore("CoreGuiChatConnections", a1)
        end)

        if success then
            break
        end

        if not success and v1 == 10 then
            error("Error calling SetCore CoreGuiChatConnections: " .. err)
        end

        wait()
    end
end

function checkBothChatTypesDisabled() -- Line: 122; upvalues: ChatSettings (val)
    if ChatSettings.BubbleChatEnabled ~= nil and ChatSettings.ClassicChatEnabled ~= nil then
        local BubbleChatEnabled = ChatSettings.BubbleChatEnabled or ChatSettings.ClassicChatEnabled
        return not BubbleChatEnabled
    end

    return false
end

if GuiService:IsTenFootInterface() then
    ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents").GetInitDataRequest:InvokeServer()
    return
end

if not checkBothChatTypesDisabled() then
    DoEverything()
    return
end

local v1 = {ChatWindow = {}}
v1.ChatWindow.ChatTypes = {}
v1.ChatWindow.ChatTypes.BubbleChatEnabled = false
v1.ChatWindow.ChatTypes.ClassicChatEnabled = false

SetCoreGuiChatConnections(v1)