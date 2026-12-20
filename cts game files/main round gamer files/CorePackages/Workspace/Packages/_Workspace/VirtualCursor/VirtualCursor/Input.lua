-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursor.VirtualCursor.Input
-- Decompile time: 35.28 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local GamepadService = game:GetService("GamepadService")

game:GetService("CoreGui"):WaitForChild("RobloxGui")

local FFlagVirtualCursorForTVRemoteKeycodes = require(Parent.SharedFlags).FFlagVirtualCursorForTVRemoteKeycodes
local Properties = require(Parent_2.Properties)
local Interface = require(Parent_2.Interface)
local getDirectionalMoveVector = require(Parent_2.getDirectionalMoveVector)
local v1 = {}
local u47 = Vector2.new()
local u49 = Vector2.new()
local u50 = false
local u51 = false
local u52 = nil

os.clock()

local u55 = nil
local u56 = nil
local u57 = nil
local u58 = false
local u59 = {}

local function processThumbstickInput(a1) -- Line: 34; upvalues: Properties (val)
    local v1 = 0
    local v2 = 0

    if Properties.ThumbstickDeadzone <= a1.Magnitude then
        local v3 = math.atan2(a1.y, a1.x)
        local v4 = math.abs((math.cos(v3)) * Properties.ThumbstickDeadzone)
        local v5 = math.abs((math.sin(v3)) * Properties.ThumbstickDeadzone)
        v1 = (math.max(math.abs(a1.x) - v4, 0)) / (1 - v4)
            * math.sign(a1.x)
        v2 = (math.max(math.abs(a1.y) - v5, 0)) / (1 - v5)
            * math.sign(a1.y)
    end

    return Vector2.new(v1, -v2)
end

local function onThumbstick2Input(a1, a2, a3) -- Line: 47; upvalues: u49 (ref)
    if a2 == Enum.UserInputState.Change then
        u49 = Vector2.new(a3.Position.x, a3.Position.y * -1)
        return Enum.ContextActionResult.Sink
    end

    u49 = Vector2.new()

    return Enum.ContextActionResult.Pass
end

local function getRectCenter(a1) -- Line: 58; types: a1: userdata
    return (a1.Min + a1.Max) / 2
end

local function processPreviewEnabled(a1)
    -- Line: 62
    -- upvalues: u51 (ref), u52 (ref), Interface (val), GuiService (val), u57 (ref)
    -- types: a1: boolean
    local v1

    if not a1 then
        if not a1 and u51 then
            Interface:DisableUI()

            u51 = false
        end
    elseif not u51 then
        if not u52 then
            v1 = Interface
            local SelectionRect2D_2 = GuiService.SelectedObject.SelectionRect2D

            v1:EnableUI((SelectionRect2D_2.Min + SelectionRect2D_2.Max) / 2)
        else
            v1 = Interface
            local SelectionRect2D = u52.SelectionRect2D

            v1:EnableUI((SelectionRect2D.Min + SelectionRect2D.Max) / 2)
        end

        u51 = true
    elseif not a1 and u51 then
        Interface:DisableUI()

        u51 = false
    end

    if u57 then
        u57:Disconnect()
    end

    if u51 and GuiService.SelectedObject then
        local SelectedObject = GuiService.SelectedObject
        u57 = (SelectedObject:GetPropertyChangedSignal("SelectionRect2D")):Connect(function()
            -- Line: 83
            -- upvalues: SelectedObject (val), u51 (upval), Interface (upval)
            if SelectedObject and u51 then
                local v1 = Interface
                local SelectionRect2D = SelectedObject.SelectionRect2D

                v1:TweenCursorPosition((SelectionRect2D.Min + SelectionRect2D.Max) / 2)
            end
        end)
    end

    if a1 then
        v1 = Interface
        local SelectionRect2D_3 = GuiService.SelectedObject.SelectionRect2D

        v1:TweenCursorPosition((SelectionRect2D_3.Min + SelectionRect2D_3.Max) / 2)
    end
end

local function onThumbstick1Input()
    -- Line: 95
    -- upvalues: GuiService (val), UserInputService (val), processThumbstickInput (val), u58 (ref)
    -- upvalues: processPreviewEnabled (val), u51 (ref), Interface (val), u57 (ref)
    if not GuiService.SelectedObject then
        if u51 then
            Interface:DisableUI()

            u51 = false
        end

        if u57 then
            u57:Disconnect()
        end

        if u51 and GuiService.SelectedObject then
            local SelectedObject = GuiService.SelectedObject
            u57 = (SelectedObject:GetPropertyChangedSignal("SelectionRect2D")):Connect(function()
                -- Line: 83
                -- upvalues: SelectedObject (val), u51 (upval), Interface (upval)
                if SelectedObject and u51 then
                    local v1 = Interface
                    local SelectionRect2D = SelectedObject.SelectionRect2D

                    v1:TweenCursorPosition((SelectionRect2D.Min + SelectionRect2D.Max) / 2)
                end
            end)
        end

        return
    end

    local GamepadState = UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)
    local zero = Vector2.zero

    for i, j in GamepadState do
        if j.KeyCode == Enum.KeyCode.Thumbstick1 then
            zero = processThumbstickInput(j.Position)
        end
    end

    if u58 and zero == Vector2.zero then
        u58 = false
    end

    local v1 = false

    if zero ~= Vector2.zero then
        v1 = u58 and GuiService.SelectedCoreObject == nil
    end

    processPreviewEnabled(v1)
end

local function onDirectionalButtonsInput(a1, a2, a3)
    -- Line: 120
    -- upvalues: FFlagVirtualCursorForTVRemoteKeycodes (val), u50 (ref), u59 (val), u47 (ref)
    -- upvalues: getDirectionalMoveVector (val)
    -- types: a1: string, a3: userdata
    if FFlagVirtualCursorForTVRemoteKeycodes and u50 then
        local Pass = Enum.ContextActionResult.Pass

        if a2 == Enum.UserInputState.Begin then
            u59[a3.KeyCode] = a3.Position.Z
            Pass = Enum.ContextActionResult.Sink
        elseif a2 ~= Enum.UserInputState.Change then
            u59[a3.KeyCode] = nil
        else
            u59[a3.KeyCode] = a3.Position.Z
            Pass = Enum.ContextActionResult.Sink
        end

        u47 = getDirectionalMoveVector(u59)

        return Pass
    end

    return Enum.ContextActionResult.Pass
end

local function onSelectedObjectChanged()
    -- Line: 140
    -- upvalues: u58 (ref), onThumbstick1Input (val), u52 (ref), GuiService (val)
    u58 = true
    onThumbstick1Input()

    u52 = GuiService.SelectedObject
end

UserInputService.InputBegan:Connect(function(a1)
    -- Line: 148
    -- upvalues: u50 (ref), FFlagVirtualCursorForTVRemoteKeycodes (val), GuiService (val), Interface (val)
    if not u50 then
        return
    end

    if a1.UserInputType == Enum.UserInputType.Gamepad1 then
        if a1.KeyCode == Enum.KeyCode.ButtonA
            or FFlagVirtualCursorForTVRemoteKeycodes and a1.KeyCode == Enum.KeyCode.ButtonCenter then
            if GuiService.SelectedObject or GuiService.SelectedCoreObject then
                Interface:PlayCursorTweenActivate()
            end
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 164
    -- upvalues: u50 (ref), FFlagVirtualCursorForTVRemoteKeycodes (val), Interface (val), onThumbstick1Input (val)
    if not u50 then
        if a1.UserInputType == Enum.UserInputType.Gamepad1
            and a1.KeyCode == Enum.KeyCode.Thumbstick1 then
            onThumbstick1Input()
        end

        return
    end

    if a1.UserInputType ~= Enum.UserInputType.Gamepad1 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.ButtonA then
        Interface:PlayCursorTweenDefault()
        return
    end

    if FFlagVirtualCursorForTVRemoteKeycodes and a1.KeyCode == Enum.KeyCode.ButtonCenter then
        Interface:PlayCursorTweenDefault()
    end
end)

UserInputService.InputChanged:Connect(function(a1) -- Line: 183; upvalues: u50 (ref), onThumbstick1Input (val)
    if u50 then
        return
    end

    if a1.UserInputType == Enum.UserInputType.Gamepad1
        and a1.KeyCode == Enum.KeyCode.Thumbstick1 then
        onThumbstick1Input()
    end
end)

function v1.GetThumbstickVector(a1) -- Line: 194; upvalues: u47 (ref)
    return u47
end

function v1.GetThumbstick2Vector(a1) -- Line: 198; upvalues: u49 (ref)
    return u49
end

function v1.EnablePreview(a1) -- Line: 202; upvalues: u55 (ref), GuiService (val), onSelectedObjectChanged (val)
    u55 = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(onSelectedObjectChanged)
end

function v1.DisablePreview(a1) -- Line: 207; upvalues: u55 (ref)
    if u55 then
        u55:Disconnect()

        u55 = nil
    end
end

function v1.EnableInput(a1)
    -- Line: 214
    -- upvalues: u56 (ref), GamepadService (val), u47 (ref), processThumbstickInput (val), ContextActionService (val)
    -- upvalues: onThumbstick2Input (val), FFlagVirtualCursorForTVRemoteKeycodes (val), onDirectionalButtonsInput (val)
    -- upvalues: u50 (ref)
    u56 = GamepadService.GamepadThumbstick1Changed:Connect(function(a1)
        -- Line: 215
        -- upvalues: u47 (upval), processThumbstickInput (upval)
        u47 = processThumbstickInput(a1)
    end)
    local Value = Enum.ContextActionPriority.High.Value
    local Thumbstick1 = Enum.KeyCode.Thumbstick1

    ContextActionService:BindCoreActionAtPriority(
        "VirtualCursorThumbstick1Movement",
        function(a1, a2, a3) -- Line: 221
        end,
        false,
        Value,
        Thumbstick1
    )

    ContextActionService:BindCoreActionAtPriority("VirtualCursorThumbstick2Movement", onThumbstick2Input, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Thumbstick2)

    if FFlagVirtualCursorForTVRemoteKeycodes then
        ContextActionService:BindCoreActionAtPriority("VirtualCursorDirectionalButtonsMovement", onDirectionalButtonsInput, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonUp, Enum.KeyCode.ButtonDown, Enum.KeyCode.ButtonLeft, Enum.KeyCode.ButtonRight)
    end

    u50 = true
end

function v1.DisableInput(a1)
    -- Line: 251
    -- upvalues: u56 (ref), u47 (ref), u49 (ref), ContextActionService (val)
    -- upvalues: FFlagVirtualCursorForTVRemoteKeycodes (val), u59 (val), u50 (ref)
    if u56 then
        u56:Disconnect()

        u56 = nil
    end

    u47 = Vector2.new()
    u49 = Vector2.new()

    ContextActionService:UnbindCoreAction("VirtualCursorThumbstick1Movement")
    ContextActionService:UnbindCoreAction("VirtualCursorThumbstick2Movement")

    if FFlagVirtualCursorForTVRemoteKeycodes then
        ContextActionService:UnbindCoreAction("VirtualCursorDirectionalButtonsMovement")
        table.clear(u59)
    end

    if Enum.UserInputState.Cancel ~= Enum.UserInputState.Change then
        u49 = Vector2.new()
        local Pass = Enum.ContextActionResult.Pass
    else
        u49 = Vector2.new((nil).Position.x, (nil).Position.y * -1)
        local Sink = Enum.ContextActionResult.Sink
    end

    u50 = false
end

return v1