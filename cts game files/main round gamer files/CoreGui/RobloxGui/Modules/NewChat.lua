-- Script path: game:GetService("CoreGui").RobloxGui.Modules.NewChat
-- Decompile time: 18.26 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local StarterGui = game:GetService("StarterGui")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local u32 = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService
local u33 = false
local ClassicChat = Players.ClassicChat
local BubbleChat = Players.BubbleChat
local ChatUtil = require(RobloxGui.Modules.ChatUtil)
local CorePackages = game:GetService("CorePackages")
local ExpChat = require(CorePackages.Workspace.Packages.ExpChat)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local getFFlagExpChatAlwaysRunTCS = SharedFlags.getFFlagExpChatAlwaysRunTCS
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagExpChatWindowSyncUnibar = SharedFlags.FFlagExpChatWindowSyncUnibar
local u63 = ExpChat.Stores.GetTransparencyStore(false)

local function shouldForceLegacyChatToBeHidden()
    -- Line: 35
    -- upvalues: u32 (ref), TextChatService (val), getFFlagExpChatAlwaysRunTCS (val)
    u32 = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService

    if getFFlagExpChatAlwaysRunTCS() then
        return u32
    end

    return false
end

local u67 = {}
local u68 = {Visible = true, MessageCount = 0, TopbarEnabled = true, CoreGuiEnabled = true}
local u69 = {ChatWindow = nil, GetCore = nil, SetCore = nil}
local u73 = {}
local u74 = {}

local function FindInCollectionByKeyAndType(a1, a2, a3) -- Line: 62
    if a1 and a1[a2] and a1[a2]:IsA(a3) then
        return a1[a2]
    end

    return nil
end

local function DispatchEvent(a1, ...) -- Line: 69; upvalues: u69 (val)
    local v1
    local ChatWindow = u69.ChatWindow

    if not (if not ChatWindow then
        nil
    else
        if not ChatWindow[a1] then
            nil
        else
            if not ChatWindow[a1]:IsA("BindableEvent") then nil else ChatWindow[a1]) then
        return false
    end

    v1:Fire(...)

    return true
end

local function AttemptInvokeFunction(a1, ...) -- Line: 78; upvalues: u69 (val)
    local ChatWindow = u69.ChatWindow
    local v1 = if not ChatWindow then
        nil
    else
        if not ChatWindow[a1] then
            nil
        else
            if not ChatWindow[a1]:IsA("BindableFunction") then nil else ChatWindow[a1]

    if v1 then
        return true, v1:Invoke()
    end

    return false, nil
end

local function DoConnectGetCore(a1) -- Line: 87; upvalues: StarterGui (val), u69 (val)
    StarterGui:RegisterGetCore(
        a1,
        function(a1_2) -- Line: 88; upvalues: u69 (upval), a1 (val)
            local GetCore = u69.GetCore
            local v1 = if not GetCore then
                nil
            else
                if not GetCore[a1] then
                    nil
                else
                    if not GetCore[a1]:IsA("BindableFunction") then nil else GetCore[a1]
            local v2 = nil

            if v1 then
                v2 = v1:Invoke(a1_2)
            end

            return v2
        end
    )
end

function u67.ToggleVisibility(a1)
    -- Line: 99
    -- upvalues: u68 (val), u32 (ref), TextChatService (val), getFFlagExpChatAlwaysRunTCS (val), u67 (val)
    -- upvalues: DispatchEvent (val), FFlagExpChatWindowSyncUnibar (val), ExpChat (val), u63 (val)
    u68.Visible = not u68.Visible
    u32 = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService

    if (if not getFFlagExpChatAlwaysRunTCS() then false else u32) or not DispatchEvent("ToggleVisibility") then
        u67.VisibilityStateChanged:fire(u68.Visible)
    end

    if not FFlagExpChatWindowSyncUnibar then
        ExpChat.Events.ChatTopBarButtonActivated(u68.Visible)
    end

    if u68.Visible then
        u63.resetAllTransparency()
    end

    u67.ChatWindowToggled:fire(u68.Visible)
end

function u67.SetVisible(a1, a2)
    -- Line: 121
    -- upvalues: u68 (val), FFlagExpChatWindowSyncUnibar (val), ExpChat (val), u63 (val), u67 (val), u32 (ref)
    -- upvalues: TextChatService (val), getFFlagExpChatAlwaysRunTCS (val), DispatchEvent (val)
    u68.Visible = a2

    if not FFlagExpChatWindowSyncUnibar then
        ExpChat.Events.ChatTopBarButtonActivated(u68.Visible)
    end

    if u68.Visible then
        u63.resetAllTransparency()
    end

    u67.ChatWindowToggled:fire(u68.Visible)

    u32 = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService

    if if not getFFlagExpChatAlwaysRunTCS() then false else u32 then
        DispatchEvent("SetVisible", false)
        u67.VisibilityStateChanged:fire(false)

        return
    end

    if not DispatchEvent("SetVisible", u68.Visible) then
        u67.VisibilityStateChanged:fire(u68.Visible)
    end
end

function u67.FocusChatBar(a1) -- Line: 144; upvalues: DispatchEvent (val), ExpChat (val)
    DispatchEvent("FocusChatBar")
    ExpChat.Events.ChatTopBarFocusActivated()
end

function u67.FocusSelectChatBar(a1, a2, a3)
    -- Line: 150
    -- upvalues: FFlagEnableConsoleExpControls (val), ExpChat (val)
    -- types: a1: table, a2: function?, a3: table?
    if FFlagEnableConsoleExpControls then
        ExpChat.Events.ChatTopBarFocusSelect(a2, a3)
    end
end

function u67.EnterWhisperState(a1, a2) -- Line: 156; upvalues: DispatchEvent (val)
    return DispatchEvent("EnterWhisperState", a2)
end

function u67.GetVisibility(a1) -- Line: 160; upvalues: AttemptInvokeFunction (val), u68 (val)
    local GetVisibility, GetVisibility_2 = AttemptInvokeFunction("GetVisibility")

    if GetVisibility then
        return GetVisibility_2
    end

    return u68.Visible
end

function u67.GetMessageCount(a1) -- Line: 169; upvalues: AttemptInvokeFunction (val), u68 (val)
    local GetMessageCount, GetMessageCount_2 = AttemptInvokeFunction("GetMessageCount")

    if GetMessageCount then
        return GetMessageCount_2
    end

    return u68.MessageCount
end

function u67.TopbarEnabledChanged(a1, a2) -- Line: 178; upvalues: u68 (val), DispatchEvent (val)
    u68.TopbarEnabled = a2
    DispatchEvent("TopbarEnabledChanged", u68.TopbarEnabled)
end

function u67.IsFocused(a1, a2) -- Line: 183; upvalues: AttemptInvokeFunction (val)
    local v1, v2 = AttemptInvokeFunction("IsFocused", a2)

    if v1 then
        return v2
    end

    return false
end

function u67.ClassicChatEnabled(a1) -- Line: 192; upvalues: ClassicChat (ref)
    return ClassicChat
end

function u67.IsBubbleChatOnly(a1) -- Line: 196; upvalues: BubbleChat (ref), ClassicChat (ref)
    return BubbleChat and not ClassicChat
end

function u67.IsDisabled(a1) -- Line: 200; upvalues: BubbleChat (ref), ClassicChat (ref)
    return not (BubbleChat or ClassicChat)
end

function SetInitialChatTypes(a1) -- Line: 204; upvalues: u33 (ref), BubbleChat (ref), ClassicChat (ref), u67 (val)
    if u33 then
        return
    end

    u33 = true
    local BubbleChatEnabled = a1.BubbleChatEnabled
    local ClassicChatEnabled = a1.ClassicChatEnabled

    if type(BubbleChatEnabled) == "boolean" then
        BubbleChat = BubbleChatEnabled
    end

    if type(ClassicChatEnabled) == "boolean" then
        ClassicChat = ClassicChatEnabled
    end

    if not ClassicChat and not BubbleChat then
        u67.ChatDisabled:fire()
    end

    if BubbleChat and not ClassicChat then
        u67.BubbleChatOnlySet:fire()
    end
end

u67.ChatBarFocusChanged = ChatUtil.Signal()
u67.VisibilityStateChanged = ChatUtil.Signal()
u67.ChatWindowToggled = ChatUtil.Signal()
u67.MessagesChanged = ChatUtil.Signal()
u67.BubbleChatOnlySet = ChatUtil.Signal()
u67.ChatDisabled = ChatUtil.Signal()
local Chat = game:GetService("Chat")

;(Chat:GetPropertyChangedSignal("IsAutoMigrated")):Connect(function()
    -- Line: 237
    -- upvalues: Chat (val), DispatchEvent (val), u67 (val)
    if Chat.IsAutoMigrated and not DispatchEvent("SetVisible", false) then
        u67.VisibilityStateChanged:fire(false)
    end
end)

StarterGui.CoreGuiChangedSignal:connect(function(a1, a2) -- Line: 246; upvalues: u68 (val), DispatchEvent (val)
    if a1 == Enum.CoreGuiType.All or a1 == Enum.CoreGuiType.Chat then
        u68.CoreGuiEnabled = a2
        DispatchEvent("CoreGuiEnabled", u68.CoreGuiEnabled)
    end
end)

GuiService:AddSpecialKey(Enum.SpecialKey.ChatHotkey)

GuiService.SpecialKeyPressed:connect(function(a1, a2)
    -- Line: 254
    -- upvalues: GuiService (val), u32 (ref), TextChatService (val), getFFlagExpChatAlwaysRunTCS (val)
    -- upvalues: DispatchEvent (val)
    if GuiService.MenuIsOpen then
        return
    end

    u32 = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService

    if not (if not getFFlagExpChatAlwaysRunTCS() then false else u32) then
        DispatchEvent("SpecialKeyPressed", a1, a2)
    end
end)

function DoConnectSetCore(a1) -- Line: 264; upvalues: StarterGui (val), u69 (val), u74 (val)
    StarterGui:RegisterSetCore(
        a1,
        function(a1_2) -- Line: 265; upvalues: u69 (upval), a1 (val), u74 (upval)
            local SetCore = u69.SetCore
            local v1 = if not SetCore then
                nil
            else
                if not SetCore[a1] then
                    nil
                else
                    if not SetCore[a1]:IsA("BindableEvent") then nil else SetCore[a1]

            if v1 then
                v1:Fire(a1_2)
                return
            end

            if u74[a1] == nil then
                u74[a1] = {}
            end

            table.insert(u74[a1], a1_2)
        end
    )
end

DoConnectSetCore("ChatMakeSystemMessage")
DoConnectSetCore("ChatWindowPosition")
DoConnectSetCore("ChatWindowSize")
DoConnectSetCore("ChatBarDisabled")

local u147 = "ChatWindowPosition"
StarterGui:RegisterGetCore(
    "ChatWindowPosition",
    function(a1) -- Line: 88; upvalues: u69 (val), u147 (val)
        local GetCore = u69.GetCore
        local v1 = if not GetCore then
            nil
        else
            if not GetCore[u147] then
                nil
            else
                if not GetCore[u147]:IsA("BindableFunction") then nil else GetCore[u147]
        local v2 = nil

        if v1 then
            v2 = v1:Invoke(a1)
        end

        return v2
    end
)

local u153 = "ChatWindowSize"
StarterGui:RegisterGetCore(
    "ChatWindowSize",
    function(a1) -- Line: 88; upvalues: u69 (val), u153 (val)
        local GetCore = u69.GetCore
        local v1 = if not GetCore then
            nil
        else
            if not GetCore[u153] then
                nil
            else
                if not GetCore[u153]:IsA("BindableFunction") then nil else GetCore[u153]
        local v2 = nil

        if v1 then
            v2 = v1:Invoke(a1)
        end

        return v2
    end
)

local u159 = "ChatBarDisabled"
StarterGui:RegisterGetCore(
    "ChatBarDisabled",
    function(a1) -- Line: 88; upvalues: u69 (val), u159 (val)
        local GetCore = u69.GetCore
        local v1 = if not GetCore then
            nil
        else
            if not GetCore[u159] then
                nil
            else
                if not GetCore[u159]:IsA("BindableFunction") then nil else GetCore[u159]
        local v2 = nil

        if v1 then
            v2 = v1:Invoke(a1)
        end

        return v2
    end
)

ExpChat.listenToDispatch(function(a1) -- Line: 392; upvalues: u67 (val)
    if a1.type == "FocusChatHotKeyActivated" then
        u67:SetVisible(true)
    end
end)

StarterGui:RegisterSetCore(
    "CoreGuiChatConnections",
    function(a1) -- Line: 287; upvalues: u73 (ref), u69 (val), u67 (val), u68 (val), u74 (val)
        if type(a1) == "table" then
            local ChatWindow = a1.ChatWindow
            local SetCore = a1.SetCore
            local GetCore = a1.GetCore

            if type(ChatWindow) ~= "table" then
                error("Table 'ChatWindow' must be provided!")
            else
                for k, v in pairs(u73) do
                    v:disconnect()
                end

                if type(ChatWindow.ChatTypes) == "table" then
                    SetInitialChatTypes(ChatWindow.ChatTypes)
                end

                u73 = {}
                u69.ChatWindow = {}
                u69.ChatWindow.ToggleVisibility = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.ToggleVisibility then
                        nil
                    else
                        if not ChatWindow.ToggleVisibility:IsA("BindableEvent") then
                            nil
                        else
                            ChatWindow.ToggleVisibility
                u69.ChatWindow.SetVisible = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.SetVisible then
                        nil
                    else
                        if not ChatWindow.SetVisible:IsA("BindableEvent") then
                            nil
                        else
                            ChatWindow.SetVisible
                u69.ChatWindow.FocusChatBar = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.FocusChatBar then
                        nil
                    else
                        if not ChatWindow.FocusChatBar:IsA("BindableEvent") then
                            nil
                        else
                            ChatWindow.FocusChatBar
                u69.ChatWindow.EnterWhisperState = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.EnterWhisperState then
                        nil
                    else
                        if not ChatWindow.EnterWhisperState:IsA("BindableEvent") then
                            nil
                        else
                            ChatWindow.EnterWhisperState
                u69.ChatWindow.TopbarEnabledChanged = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.TopbarEnabledChanged then
                        nil
                    else
                        if not ChatWindow.TopbarEnabledChanged:IsA("BindableEvent") then
                            nil
                        else
                            ChatWindow.TopbarEnabledChanged
                u69.ChatWindow.IsFocused = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.IsFocused then
                        nil
                    else
                        if not ChatWindow.IsFocused:IsA("BindableFunction") then
                            nil
                        else
                            ChatWindow.IsFocused
                u69.ChatWindow.SpecialKeyPressed = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.SpecialKeyPressed then
                        nil
                    else
                        if not ChatWindow.SpecialKeyPressed:IsA("BindableEvent") then
                            nil
                        else
                            ChatWindow.SpecialKeyPressed

                local function DoConnect(a1)
                    -- Line: 320
                    -- upvalues: u69 (upval), ChatWindow (val), u67 (upval), u73 (upval)
                    u69.ChatWindow[a1] = if not ChatWindow then
                        nil
                    else
                        if not ChatWindow[a1] then
                            nil
                        else
                            if not ChatWindow[a1]:IsA("BindableEvent") then nil else ChatWindow[a1]

                    if u69.ChatWindow[a1] then
                        local v1 = u69.ChatWindow[a1].Event:connect(function(...)
                            -- Line: 324
                            -- upvalues: u67 (upval), a1 (val)
                            u67[a1]:fire(...)
                        end)
                        table.insert(u73, v1)
                    end
                end

                DoConnect("ChatBarFocusChanged")
                DoConnect("VisibilityStateChanged")
                DoConnect("ChatWindowToggled")
                DoConnect("MessagesChanged")

                u69.ChatWindow.MessagePosted = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.MessagePosted then
                        nil
                    else
                        if not ChatWindow.MessagePosted:IsA("BindableEvent") then
                            nil
                        else
                            ChatWindow.MessagePosted

                if u69.ChatWindow.MessagePosted then
                    local v1 = u69.ChatWindow.MessagePosted.Event:connect(function(a1) -- Line: 340
                        (game:GetService("Players")):Chat(a1)
                    end)
                    table.insert(u73, v1)
                end

                u67:SetVisible(u68.Visible)
                u67:TopbarEnabledChanged(u68.TopbarEnabled)

                local CoreGuiEnabled = if not ChatWindow then
                    nil
                else
                    if not ChatWindow.CoreGuiEnabled then
                        nil
                    else
                        if not ChatWindow.CoreGuiEnabled:IsA("BindableEvent") then
                            nil
                        else
                            ChatWindow.CoreGuiEnabled

                if CoreGuiEnabled then
                    u69.ChatWindow.CoreGuiEnabled = CoreGuiEnabled
                    CoreGuiEnabled:Fire(u68.CoreGuiEnabled)
                end
            end

            if type(SetCore) == "table" and type(GetCore) == "table" then
                u69.SetCore = {}
                u69.GetCore = {}

                local function addSetCore(a1) -- Line: 362; upvalues: SetCore (val), u69 (upval), u74 (upval)
                    local v1 = if not SetCore then
                        nil
                    else
                        if not SetCore[a1] then
                            nil
                        else
                            if not SetCore[a1]:IsA("BindableEvent") then nil else SetCore[a1]

                    if v1 then
                        u69.SetCore[a1] = v1

                        if u74[a1] then
                            for k, v in pairs(u74[a1]) do
                                v1:Fire(v)
                            end

                            u74[a1] = nil
                        end
                    end
                end

                addSetCore("ChatMakeSystemMessage")
                addSetCore("ChatWindowPosition")
                addSetCore("ChatWindowSize")
                addSetCore("ChatBarDisabled")

                u69.GetCore.ChatWindowPosition = if not GetCore then
                    nil
                else
                    if not GetCore.ChatWindowPosition then
                        nil
                    else
                        if not GetCore.ChatWindowPosition:IsA("BindableFunction") then
                            nil
                        else
                            GetCore.ChatWindowPosition
                u69.GetCore.ChatWindowSize = if not GetCore then
                    nil
                else
                    if not GetCore.ChatWindowSize then
                        nil
                    else
                        if not GetCore.ChatWindowSize:IsA("BindableFunction") then
                            nil
                        else
                            GetCore.ChatWindowSize
                u69.GetCore.ChatBarDisabled = if not GetCore then
                    nil
                else
                    if not GetCore.ChatBarDisabled then
                        nil
                    else
                        if not GetCore.ChatBarDisabled:IsA("BindableFunction") then
                            nil
                        else
                            GetCore.ChatBarDisabled

                return
            end

            if type(SetCore) ~= "nil" or type(GetCore) ~= "nil" then
                error("Both 'SetCore' and 'GetCore' must be tables if provided!")
            end
        end
    end
)

return u67