-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ChatSelector
-- Decompile time: 11.34 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

RobloxGui:WaitForChild("Modules")

local StarterGui = game:GetService("StarterGui")
game:GetService("UserInputService")
game:GetService("GuiService")

local Players = game:GetService("Players")
local ChatUtil = require(RobloxGui.Modules.ChatUtil)
local ClassicChat = Players.ClassicChat
local BubbleChat = Players.BubbleChat
local VRService = game:GetService("VRService")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagChromeChatGamepadSupportFix = SharedFlags.FFlagChromeChatGamepadSupportFix
local u56 = nil
local u57 = nil
local u58 = {}
local u59 = {}
u59.Visible = not VRService.VREnabled
local u62 = {}

function u62.ToggleVisibility(a1) -- Line: 39; upvalues: u56 (ref), u59 (val)
    if u56 then
        u56:ToggleVisibility()
        return
    end

    u59.Visible = not u59.Visible
end

function u62.SetVisible(a1, a2) -- Line: 47; upvalues: u56 (ref), u59 (val)
    if u56 then
        u56:SetVisible(a2)
        return
    end

    u59.Visible = a2
end

function u62.FocusChatBar(a1) -- Line: 55; upvalues: u56 (ref)
    if u56 then
        u56:FocusChatBar()
    end
end

function u62.FocusSelectChatBar(a1, a2, a3)
    -- Line: 61
    -- upvalues: u56 (ref), FFlagEnableConsoleExpControls (val)
    -- types: a1: table, a2: function?, a3: table?
    if u56 and FFlagEnableConsoleExpControls then
        u56:FocusSelectChatBar(a2, a3)
    end
end

function u62.EnterWhisperState(a1, a2) -- Line: 69; upvalues: u56 (ref)
    if u56 then
        return u56:EnterWhisperState(a2)
    end
end

function u62.GetVisibility(a1) -- Line: 75; upvalues: u56 (ref), u59 (val)
    if u56 then
        return u56:GetVisibility()
    end

    return u59.Visible
end

function u62.GetMessageCount(a1) -- Line: 83; upvalues: u56 (ref)
    if u56 then
        return u56:GetMessageCount()
    end

    return 0
end

function u62.TopbarEnabledChanged(a1, ...) -- Line: 91; upvalues: u56 (ref)
    if u56 then
        return u56:TopbarEnabledChanged(...)
    end
end

function u62.IsFocused(a1, a2) -- Line: 97; upvalues: u56 (ref)
    if u56 then
        return u56:IsFocused(a2)
    end

    return false
end

function u62.ClassicChatEnabled(a1) -- Line: 105; upvalues: u56 (ref), ClassicChat (val)
    if u56 then
        return u56:ClassicChatEnabled()
    end

    return ClassicChat
end

function u62.IsBubbleChatOnly(a1) -- Line: 113; upvalues: u56 (ref), BubbleChat (val), ClassicChat (val)
    if u56 then
        return u56:IsBubbleChatOnly()
    end

    return BubbleChat and not ClassicChat
end

function u62.IsDisabled(a1) -- Line: 120; upvalues: u56 (ref), BubbleChat (val), ClassicChat (val)
    if u56 then
        return u56:IsDisabled()
    end

    return not (BubbleChat or ClassicChat)
end

function u62.HideTemp(a1, a2, a3)
    -- Line: 127
    -- upvalues: u58 (val), u57 (ref), u62 (val)
    -- types: a1: table, a2: string, a3: boolean
    local function isHideTempKeysEmpty() -- Line: 128; upvalues: u58 (upval)
        return next(u58) == nil
    end

    if next(u58) == nil then
        u57 = u62:GetVisibility()
    end

    if not a3 then
        u58[a2] = nil
    else
        u58[a2] = a3
    end

    u62:SetVisible(u57 and next(u58) == nil)
end

u62.ChatBarFocusChanged = ChatUtil.Signal()
u62.ChatWindowToggled = ChatUtil.Signal()
u62.ChatActiveChanged = ChatUtil.Signal()

u62.ChatActiveChanged:connect(function(a1) -- Line: 149; upvalues: u62 (val)
    u62:SetVisible(a1)
end)

u62.VisibilityStateChanged = ChatUtil.Signal()
u62.MessagesChanged = ChatUtil.Signal()
u62.BubbleChatOnlySet = ChatUtil.Signal()
u62.ChatDisabled = ChatUtil.Signal()
local u95 = false
local u96 = {}

local function NonFunc() -- Line: 168
end

StarterGui:RegisterSetCore(
    "ChatMakeSystemMessage",
    function(a1) -- Line: 163; upvalues: u95 (ref), u96 (val)
        if u95 then
            return
        end

        table.insert(u96, a1)
    end
)

StarterGui:RegisterSetCore("ChatWindowPosition", NonFunc)
StarterGui:RegisterGetCore("ChatWindowPosition", NonFunc)
StarterGui:RegisterSetCore("ChatWindowSize", NonFunc)
StarterGui:RegisterGetCore("ChatWindowSize", NonFunc)
StarterGui:RegisterSetCore("ChatBarDisabled", NonFunc)
StarterGui:RegisterGetCore("ChatBarDisabled", NonFunc)

StarterGui:RegisterGetCore(
    "ChatActive",
    function() -- Line: 178; upvalues: u62 (val)
        return u62:GetVisibility()
    end
)

StarterGui:RegisterSetCore(
    "ChatActive",
    function(a1) -- Line: 181; upvalues: u62 (val)
        u62.ChatActiveChanged:fire(a1)
    end
)

local function ConnectSignals(a1, a2, a3) -- Line: 186
    if a1[a3] then
        a1[a3]:connect(function(...) -- Line: 189; upvalues: a2 (val), a3 (val)
            a2[a3]:fire(...)
        end)
    end
end

coroutine.wrap(function()
    -- Line: 193
    -- upvalues: u56 (ref), RobloxGui (val), u62 (val), Players (val), StarterGui (val), u59 (val), u95 (ref), u96 (val)
    u56 = require(RobloxGui.Modules.NewChat)
    local v1 = u56
    local u6 = u62

    if v1.ChatBarFocusChanged then
        local ChatBarFocusChanged = v1.ChatBarFocusChanged
        local u9 = "ChatBarFocusChanged"

        ChatBarFocusChanged:connect(function(...) -- Line: 189; upvalues: u6 (val), u9 (val)
            u6[u9]:fire(...)
        end)
    end

    v1 = u56
    local u15 = u62

    if v1.VisibilityStateChanged then
        local VisibilityStateChanged = v1.VisibilityStateChanged
        local u18 = "VisibilityStateChanged"

        VisibilityStateChanged:connect(function(...) -- Line: 189; upvalues: u15 (val), u18 (val)
            u15[u18]:fire(...)
        end)
    end

    v1 = u56
    local u24 = u62

    if v1.ChatWindowToggled then
        local ChatWindowToggled = v1.ChatWindowToggled
        local u27 = "ChatWindowToggled"

        ChatWindowToggled:connect(function(...) -- Line: 189; upvalues: u24 (val), u27 (val)
            u24[u27]:fire(...)
        end)
    end

    v1 = u56
    local u33 = u62

    if v1.ChatActiveChanged then
        local ChatActiveChanged = v1.ChatActiveChanged
        local u36 = "ChatActiveChanged"

        ChatActiveChanged:connect(function(...) -- Line: 189; upvalues: u33 (val), u36 (val)
            u33[u36]:fire(...)
        end)
    end

    v1 = u56
    local u42 = u62

    if v1.BubbleChatOnlySet then
        local BubbleChatOnlySet = v1.BubbleChatOnlySet
        local u45 = "BubbleChatOnlySet"

        BubbleChatOnlySet:connect(function(...) -- Line: 189; upvalues: u42 (val), u45 (val)
            u42[u45]:fire(...)
        end)
    end

    v1 = u56
    local u51 = u62

    if v1.ChatDisabled then
        local ChatDisabled = v1.ChatDisabled
        local u54 = "ChatDisabled"

        ChatDisabled:connect(function(...) -- Line: 189; upvalues: u51 (val), u54 (val)
            u51[u54]:fire(...)
        end)
    end

    while Players.LocalPlayer == nil do
        Players.ChildAdded:wait()
    end

    local LocalPlayer = Players.LocalPlayer
    local v2 = u56
    local u69 = u62

    if v2.MessagesChanged then
        local MessagesChanged = v2.MessagesChanged
        local u72 = "MessagesChanged"

        MessagesChanged:connect(function(...) -- Line: 189; upvalues: u69 (val), u72 (val)
            u69[u72]:fire(...)
        end)
    end

    StarterGui:RegisterGetCore(
        "UseNewLuaChat",
        function() -- Line: 208
            return true
        end
    )

    u56:SetVisible(u59.Visible)
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, (StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)))

    u95 = true

    for k, v in pairs(u96) do
        pcall(function() -- Line: 215; upvalues: StarterGui (upval), v (val)
            StarterGui:SetCore("ChatMakeSystemMessage", v)
        end)
    end
end)()

return u62