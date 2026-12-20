-- Script path: game:GetService("Chat").ChatScript
-- Decompile time: 25.91 ms

local u5 = false
local success, err = pcall(function() -- Line: 2
    return UserSettings():IsUserFeatureEnabled("UserHandleChatHotKeyWithContextActionService")
end)

if success then
    u5 = err
end

local StarterGui = game:GetService("StarterGui")
local GuiService = game:GetService("GuiService")
local Chat = game:GetService("Chat")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local u36 = require(ClientChatModules:WaitForChild("ChatSettings"))

local function DoEverything() -- Line: 20; upvalues: u36 (val), u5 (ref)
    local ChatMain = require(script:WaitForChild("ChatMain"))
    local u7 = {ChatWindow = {}, SetCore = {}, GetCore = {}}
    u7.ChatWindow.ChatTypes = {}
    u7.ChatWindow.ChatTypes.BubbleChatEnabled = u36.BubbleChatEnabled
    u7.ChatWindow.ChatTypes.ClassicChatEnabled = u36.ClassicChatEnabled

    local function ConnectEvent(a1) -- Line: 32; upvalues: u7 (val), ChatMain (val)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = a1
        u7.ChatWindow[a1] = BindableEvent

        BindableEvent.Event:connect(function(...) -- Line: 37; upvalues: ChatMain (upval), a1 (val)
            ChatMain[a1](ChatMain, ...)
        end)
    end

    local function ConnectFunction(a1) -- Line: 40; upvalues: u7 (val), ChatMain (val)
        local BindableFunction = Instance.new("BindableFunction")
        BindableFunction.Name = a1
        u7.ChatWindow[a1] = BindableFunction

        function BindableFunction.OnInvoke(...) -- Line: 45; upvalues: ChatMain (upval), a1 (val)
            return ChatMain[a1](ChatMain, ...)
        end
    end

    local function ReverseConnectEvent(a1) -- Line: 48; upvalues: u7 (val), ChatMain (val)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = a1
        u7.ChatWindow[a1] = BindableEvent

        ChatMain[a1]:connect(function(...) -- Line: 53; upvalues: BindableEvent (val)
            BindableEvent:Fire(...)
        end)
    end

    local function ConnectSignal(a1) -- Line: 56; upvalues: u7 (val), ChatMain (val)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = a1
        u7.ChatWindow[a1] = BindableEvent

        BindableEvent.Event:connect(function(...) -- Line: 61; upvalues: ChatMain (upval), a1 (val)
            ChatMain[a1]:fire(...)
        end)
    end

    local function ConnectSetCore(a1) -- Line: 64; upvalues: u7 (val), ChatMain (val)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = a1
        u7.SetCore[a1] = BindableEvent

        BindableEvent.Event:connect(function(...) -- Line: 69; upvalues: ChatMain (upval), a1 (val)
            ChatMain[a1 .. "Event"]:fire(...)
        end)
    end

    local function ConnectGetCore(a1) -- Line: 72; upvalues: u7 (val), ChatMain (val)
        local BindableFunction = Instance.new("BindableFunction")
        BindableFunction.Name = a1
        u7.GetCore[a1] = BindableFunction

        function BindableFunction.OnInvoke(...) -- Line: 77; upvalues: ChatMain (upval), a1 (val)
            return ChatMain["f" .. a1](...)
        end
    end

    local BindableEvent_4 = Instance.new("BindableEvent")
    BindableEvent_4.Name = "ToggleVisibility"
    u7.ChatWindow.ToggleVisibility = BindableEvent_4
    local Event = BindableEvent_4.Event
    local u33 = "ToggleVisibility"

    Event:connect(function(...) -- Line: 37; upvalues: ChatMain (val), u33 (val)
        ChatMain[u33](ChatMain, ...)
    end)

    local BindableEvent_5 = Instance.new("BindableEvent")
    BindableEvent_5.Name = "SetVisible"
    u7.ChatWindow.SetVisible = BindableEvent_5
    local Event_2 = BindableEvent_5.Event
    local u44 = "SetVisible"

    Event_2:connect(function(...) -- Line: 37; upvalues: ChatMain (val), u44 (val)
        ChatMain[u44](ChatMain, ...)
    end)

    local BindableEvent_6 = Instance.new("BindableEvent")
    BindableEvent_6.Name = "FocusChatBar"
    u7.ChatWindow.FocusChatBar = BindableEvent_6
    local Event_3 = BindableEvent_6.Event
    local u55 = "FocusChatBar"

    Event_3:connect(function(...) -- Line: 37; upvalues: ChatMain (val), u55 (val)
        ChatMain[u55](ChatMain, ...)
    end)

    local BindableEvent_7 = Instance.new("BindableEvent")
    BindableEvent_7.Name = "EnterWhisperState"
    u7.ChatWindow.EnterWhisperState = BindableEvent_7
    local Event_4 = BindableEvent_7.Event
    local u66 = "EnterWhisperState"

    Event_4:connect(function(...) -- Line: 37; upvalues: ChatMain (val), u66 (val)
        ChatMain[u66](ChatMain, ...)
    end)

    local BindableFunction = Instance.new("BindableFunction")
    BindableFunction.Name = "GetVisibility"
    u7.ChatWindow.GetVisibility = BindableFunction
    local u76 = "GetVisibility"

    function BindableFunction.OnInvoke(...) -- Line: 45; upvalues: ChatMain (val), u76 (val)
        return ChatMain[u76](ChatMain, ...)
    end

    local BindableFunction_2 = Instance.new("BindableFunction")
    BindableFunction_2.Name = "GetMessageCount"
    u7.ChatWindow.GetMessageCount = BindableFunction_2
    local u83 = "GetMessageCount"

    function BindableFunction_2.OnInvoke(...) -- Line: 45; upvalues: ChatMain (val), u83 (val)
        return ChatMain[u83](ChatMain, ...)
    end

    local BindableEvent_8 = Instance.new("BindableEvent")
    BindableEvent_8.Name = "TopbarEnabledChanged"
    u7.ChatWindow.TopbarEnabledChanged = BindableEvent_8
    local Event_5 = BindableEvent_8.Event
    local u91 = "TopbarEnabledChanged"

    Event_5:connect(function(...) -- Line: 37; upvalues: ChatMain (val), u91 (val)
        ChatMain[u91](ChatMain, ...)
    end)

    local BindableFunction_3 = Instance.new("BindableFunction")
    BindableFunction_3.Name = "IsFocused"
    u7.ChatWindow.IsFocused = BindableFunction_3
    local u101 = "IsFocused"

    function BindableFunction_3.OnInvoke(...) -- Line: 45; upvalues: ChatMain (val), u101 (val)
        return ChatMain[u101](ChatMain, ...)
    end

    local u106 = Instance.new("BindableEvent")
    u106.Name = "ChatBarFocusChanged"
    u7.ChatWindow.ChatBarFocusChanged = u106

    ChatMain.ChatBarFocusChanged:connect(function(...) -- Line: 53; upvalues: u106 (val)
        u106:Fire(...)
    end)

    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "VisibilityStateChanged"
    u7.ChatWindow.VisibilityStateChanged = BindableEvent

    ChatMain.VisibilityStateChanged:connect(function(...) -- Line: 53; upvalues: BindableEvent (val)
        BindableEvent:Fire(...)
    end)

    local BindableEvent_2 = Instance.new("BindableEvent")
    BindableEvent_2.Name = "MessagesChanged"
    u7.ChatWindow.MessagesChanged = BindableEvent_2

    ChatMain.MessagesChanged:connect(function(...) -- Line: 53; upvalues: BindableEvent_2 (val)
        BindableEvent_2:Fire(...)
    end)

    local BindableEvent_3 = Instance.new("BindableEvent")
    BindableEvent_3.Name = "MessagePosted"
    u7.ChatWindow.MessagePosted = BindableEvent_3

    ChatMain.MessagePosted:connect(function(...) -- Line: 53; upvalues: BindableEvent_3 (val)
        BindableEvent_3:Fire(...)
    end)

    local v1 = Instance.new("BindableEvent")
    v1.Name = "CoreGuiEnabled"
    u7.ChatWindow.CoreGuiEnabled = v1
    local Event_6 = v1.Event
    local u151 = "CoreGuiEnabled"

    Event_6:connect(function(...) -- Line: 61; upvalues: ChatMain (val), u151 (val)
        ChatMain[u151]:fire(...)
    end)

    local v2 = Instance.new("BindableEvent")
    v2.Name = "ChatMakeSystemMessage"
    u7.SetCore.ChatMakeSystemMessage = v2
    local Event_7 = v2.Event
    local u163 = "ChatMakeSystemMessage"

    Event_7:connect(function(...) -- Line: 69; upvalues: ChatMain (val), u163 (val)
        ChatMain[u163 .. "Event"]:fire(...)
    end)

    local BindableEvent_9 = Instance.new("BindableEvent")
    BindableEvent_9.Name = "ChatWindowPosition"
    u7.SetCore.ChatWindowPosition = BindableEvent_9
    local Event_8 = BindableEvent_9.Event
    local u174 = "ChatWindowPosition"

    Event_8:connect(function(...) -- Line: 69; upvalues: ChatMain (val), u174 (val)
        ChatMain[u174 .. "Event"]:fire(...)
    end)

    local BindableEvent_10 = Instance.new("BindableEvent")
    BindableEvent_10.Name = "ChatWindowSize"
    u7.SetCore.ChatWindowSize = BindableEvent_10
    local Event_9 = BindableEvent_10.Event
    local u185 = "ChatWindowSize"

    Event_9:connect(function(...) -- Line: 69; upvalues: ChatMain (val), u185 (val)
        ChatMain[u185 .. "Event"]:fire(...)
    end)

    local BindableFunction_4 = Instance.new("BindableFunction")
    BindableFunction_4.Name = "ChatWindowPosition"
    u7.GetCore.ChatWindowPosition = BindableFunction_4
    local u195 = "ChatWindowPosition"

    function BindableFunction_4.OnInvoke(...) -- Line: 77; upvalues: ChatMain (val), u195 (val)
        return ChatMain["f" .. u195](...)
    end

    local BindableFunction_5 = Instance.new("BindableFunction")
    BindableFunction_5.Name = "ChatWindowSize"
    u7.GetCore.ChatWindowSize = BindableFunction_5
    local u202 = "ChatWindowSize"

    function BindableFunction_5.OnInvoke(...) -- Line: 77; upvalues: ChatMain (val), u202 (val)
        return ChatMain["f" .. u202](...)
    end

    local BindableEvent_11 = Instance.new("BindableEvent")
    BindableEvent_11.Name = "ChatBarDisabled"
    u7.SetCore.ChatBarDisabled = BindableEvent_11
    local Event_10 = BindableEvent_11.Event
    local u210 = "ChatBarDisabled"

    Event_10:connect(function(...) -- Line: 69; upvalues: ChatMain (val), u210 (val)
        ChatMain[u210 .. "Event"]:fire(...)
    end)

    local v3 = Instance.new("BindableFunction")
    v3.Name = "ChatBarDisabled"
    u7.GetCore.ChatBarDisabled = v3
    local u221 = "ChatBarDisabled"

    function v3.OnInvoke(...) -- Line: 77; upvalues: ChatMain (val), u221 (val)
        return ChatMain["f" .. u221](...)
    end

    if not u5 then
        local BindableEvent_12 = Instance.new("BindableEvent")
        BindableEvent_12.Name = "SpecialKeyPressed"
        u7.ChatWindow.SpecialKeyPressed = BindableEvent_12
        local Event_11 = BindableEvent_12.Event
        local u230 = "SpecialKeyPressed"

        Event_11:connect(function(...) -- Line: 37; upvalues: ChatMain (val), u230 (val)
            ChatMain[u230](ChatMain, ...)
        end)
    end

    SetCoreGuiChatConnections(u7)
end

function SetCoreGuiChatConnections(a1) -- Line: 111; upvalues: StarterGui (val)
    local err, success
    local v1 = 0

    while v1 < 10 do
        v1 = v1 + 1
        success, err = pcall(function() -- Line: 115; upvalues: StarterGui (upval), a1 (val)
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

function checkBothChatTypesDisabled() -- Line: 126; upvalues: u36 (val)
    if u36.BubbleChatEnabled ~= nil and u36.ClassicChatEnabled ~= nil then
        local BubbleChatEnabled = u36.BubbleChatEnabled or u36.ClassicChatEnabled
        return not BubbleChatEnabled
    end

    return false
end

if GuiService:IsTenFootInterface() or game:GetService("UserInputService").VREnabled then
    ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents").GetInitDataRequest:InvokeServer()
elseif checkBothChatTypesDisabled() then
    local v1 = {ChatWindow = {}}
    v1.ChatWindow.ChatTypes = {}
    v1.ChatWindow.ChatTypes.BubbleChatEnabled = false
    v1.ChatWindow.ChatTypes.ClassicChatEnabled = false

    SetCoreGuiChatConnections(v1)
else
    DoEverything()
end