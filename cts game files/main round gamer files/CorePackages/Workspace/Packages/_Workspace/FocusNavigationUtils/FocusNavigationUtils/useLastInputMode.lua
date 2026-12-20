-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useLastInputMode
-- Decompile time: 4.75 ms

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local UserInputService = game:GetService("UserInputService")
local Parent = FocusNavigationUtils.Parent
local React = require(Parent.React)
local useLastInputMethod = require(script.Parent.useLastInputMethod)
local useFocusedTextBox = require(script.Parent.useFocusedTextBox)
local VRService = require(Parent.MockableProxyServices).VRService
local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")
local SharedFlags = require(Parent.SharedFlags)
local FFlagFixSelectionWithWebViews = SharedFlags.FFlagFixSelectionWithWebViews
local FFlagEnableFocusNavTelemetry = SharedFlags.FFlagEnableFocusNavTelemetry
local FFlagUAFocusEntryArrowsOnly = SharedFlags.FFlagUAFocusEntryArrowsOnly
local u44 = {
    Keyboard = "Focus",
    Gamepad = "Focus",
    Mouse = "Cursor",
    Touch = "Cursor",
    None = "None",
}
local u45 = {
    [Enum.KeyCode.Up] = true,
    [Enum.KeyCode.Down] = true,
    [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Right] = true,
    [Enum.KeyCode.W] = true,
    [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true,
    [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Escape] = true,
}
local u64 = {
    [Enum.KeyCode.Up] = true,
    [Enum.KeyCode.Down] = true,
    [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Right] = true,
}

return function()
    -- Line: 49
    -- upvalues: useLastInputMethod (val), u44 (val), useFocusedTextBox (val), React (val), GamepadService (val)
    -- upvalues: FFlagEnableFocusNavTelemetry (val), UserInputService (val), FFlagFixSelectionWithWebViews (val)
    -- upvalues: GuiService (val), u45 (val), FFlagUAFocusEntryArrowsOnly (val), u64 (val), VRService (val)
    local v1 = useLastInputMethod()
    local v2 = u44[v1]
    local u5 = useFocusedTextBox()
    local v3, u11 = React.useState(GamepadService.GamepadCursorEnabled)
    local v4, u16 = React.useState(false)
    local v5 = React.useRef(if v1 ~= "Keyboard" then v2 else "Cursor")
    local u30 = nil

    if FFlagEnableFocusNavTelemetry then
        u30 = React.useRef(nil)
    end

    local v6 = {u5}
    React.useEffect(
        function()
            -- Line: 63
            -- upvalues: UserInputService (upval), FFlagFixSelectionWithWebViews (upval), GuiService (upval)
            -- upvalues: u45 (upval), FFlagUAFocusEntryArrowsOnly (upval), u64 (upval), u5 (val)
            -- upvalues: FFlagEnableFocusNavTelemetry (upval), u30 (ref), u16 (val)
            local u5_2 = UserInputService.InputBegan:Connect(function(a1)
                -- Line: 64
                -- upvalues: FFlagFixSelectionWithWebViews (upval), GuiService (upval), u45 (upval)
                -- upvalues: FFlagUAFocusEntryArrowsOnly (upval), u64 (upval), u5 (upval)
                -- upvalues: FFlagEnableFocusNavTelemetry (upval), u30 (upval), u16 (upval)
                -- types: a1: userdata
                local CoreGuiNavigationEnabled = if not FFlagFixSelectionWithWebViews then
                    true
                else
                    GuiService.CoreGuiNavigationEnabled
                local v1 = u45

                if FFlagUAFocusEntryArrowsOnly and game.GameId == 0 then
                    v1 = u64
                end

                if v1[a1.KeyCode] and u5 == nil and CoreGuiNavigationEnabled then
                    if FFlagEnableFocusNavTelemetry and u30 then
                        u30.current = a1.KeyCode
                    end

                    u16(true)

                    return
                end

                u16(false)
            end)
            return function() -- Line: 83; upvalues: u5_2 (val)
                u5_2:Disconnect()
            end
        end,
        v6
    )

    React.useEffect(
        function() -- Line: 87; upvalues: GamepadService (upval), u11 (val)
            local u8 = (GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled")):Connect(function()
                -- Line: 88
                -- upvalues: u11 (upval), GamepadService (upval)
                u11(GamepadService.GamepadCursorEnabled)
            end)
            return function() -- Line: 92; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    if VRService.VREnabled then
        v2 = "Cursor"
    elseif v1 == "Keyboard" then
        v2 = if v4 then "Focus" else if v5.current ~= "Focus" then "Cursor" else "Focus"
    elseif v1 == "Gamepad" then
        v2 = if not v3 then "Focus" else "Cursor"
    end

    v5.current = v2

    if FFlagEnableFocusNavTelemetry and u30 and v2 == "Focus" and v1 == "Keyboard" then
        return v2, u30.current
    end

    return v2
end