-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursor.VirtualCursor.VirtualCursorMain
-- Decompile time: 13.61 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GamepadService = game:GetService("GamepadService")

game:GetService("CoreGui"):WaitForChild("RobloxGui")

local FFlagVCWasDisabledFromMenuOpen = require(Parent.SharedFlags).FFlagVCWasDisabledFromMenuOpen
local Input = require(Parent_2:WaitForChild("Input"))
local Interface = require(Parent_2:WaitForChild("Interface"))
local OnRenderStep = require(Parent_2:WaitForChild("OnRenderStep"))
local u54 = nil
local u55 = nil
local u56 = nil
local u57 = false
local u58 = false

local function enableVirtualCursor(a1)
    -- Line: 38
    -- upvalues: u54 (ref), Interface (val), GamepadService (val), Input (val), RunService (val), u56 (ref)
    -- upvalues: GuiService (val), FFlagVCWasDisabledFromMenuOpen (val), u58 (ref)
    if not u54 then
        return
    end

    local v1 = a1 or u54.CursorPosition
    u54.Enabled = true
    u54.CursorPosition = v1

    Interface:EnableUI(v1)
    GamepadService:SetGamepadCursorPosition(v1)
    Input:EnableInput()
    Input:DisablePreview()
    RunService:BindToRenderStep("VirtualCursorStepped", Enum.RenderPriority.Input.Value + 1, u54.OnRenderStep)

    u56 = GuiService.MenuOpened:Connect(function()
        -- Line: 58
        -- upvalues: FFlagVCWasDisabledFromMenuOpen (upval), u58 (upval), GamepadService (upval)
        if FFlagVCWasDisabledFromMenuOpen then
            u58 = true
        end

        GamepadService.GamepadCursorEnabled = false
    end)
end

local function disableVirtualCursor()
    -- Line: 66
    -- upvalues: u54 (ref), u56 (ref), Interface (val), Input (val), RunService (val)
    -- upvalues: FFlagVCWasDisabledFromMenuOpen (val), u58 (ref), GuiService (val)
    if not u54.Enabled then
        return
    end

    u56:Disconnect()

    u56 = nil
    u54.PreviouslySelectedObject = nil

    Interface:DisableUI()
    Input:DisableInput()
    Input:EnablePreview()
    RunService:UnbindFromRenderStep("VirtualCursorStepped")

    if u54.SelectedObject then
        if FFlagVCWasDisabledFromMenuOpen and not u58 then
            GuiService.SelectedCoreObject = nil
        end

        GuiService.SelectedObject = nil

        if not FFlagVCWasDisabledFromMenuOpen then
            GuiService.SelectedCoreObject = nil
        end

        u54.SelectedObject = nil
    end

    if FFlagVCWasDisabledFromMenuOpen then
        u58 = false
    end

    u54.Enabled = false
end

local u61 = {}
u61.__index = u61

function u61.GetEnabled(a1) -- Line: 103
    return a1.Enabled
end

function u61.new()
    -- Line: 107
    -- upvalues: OnRenderStep (val), u55 (ref), UserInputService (val), GamepadService (val), u57 (ref), Input (val)
    -- upvalues: u61 (val), u54 (ref)
    local u0 = {Enabled = false}
    u0.CursorPosition = Vector2.new()

    function u0.OnRenderStep(a1) -- Line: 115; upvalues: OnRenderStep (upval), u0 (val)
        OnRenderStep(u0, a1)
    end

    u55 = UserInputService.LastInputTypeChanged:Connect(function(a1)
        -- Line: 119
        -- upvalues: GamepadService (upval), u57 (upval)
        if a1 ~= Enum.UserInputType.Gamepad1
            and a1 ~= Enum.UserInputType.Focus
            and GamepadService.GamepadCursorEnabled then
            GamepadService.GamepadCursorEnabled = false
            u57 = true

            return
        end

        if a1 == Enum.UserInputType.Gamepad1 and u57 then
            GamepadService.GamepadCursorEnabled = true
            u57 = false
        end
    end)

    Input:EnablePreview()
    setmetatable(u0, u61)

    u54 = u0

    return u0
end

;(GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled")):Connect(function()
    -- Line: 142
    -- upvalues: GamepadService (val), u54 (ref), UserInputService (val), enableVirtualCursor (val)
    -- upvalues: disableVirtualCursor (val)
    local GamepadCursorEnabled = GamepadService.GamepadCursorEnabled

    if u54 then
        if GamepadCursorEnabled then
            enableVirtualCursor((UserInputService:GetMouseLocation()))
            return
        end

        disableVirtualCursor()
    end
end)

return (u61.new())