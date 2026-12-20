-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.VirtualCursor
-- Decompile time: 9.03 ms

local VirtualCursorModular = script:FindFirstAncestor("VirtualCursorModular")
local Parent = VirtualCursorModular.Parent

game:GetService("CoreGui")

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GamepadService = game:GetService("GamepadService")
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableVirtualCursorMoveAssist = SharedFlags.FFlagEnableVirtualCursorMoveAssist
local FFlagVCWasDisabledFromMenuOpen = SharedFlags.FFlagVCWasDisabledFromMenuOpen
local FFlagEnableVirtualCursorDebugging = SharedFlags.FFlagEnableVirtualCursorDebugging
local InputController = require(VirtualCursorModular.Controllers.InputController)
local CursorController = require(VirtualCursorModular.Controllers.CursorController)
local SelectionController = require(VirtualCursorModular.Controllers.SelectionController)
local MoveAssistController = require(VirtualCursorModular.Controllers.MoveAssistController)
local Enums = require(VirtualCursorModular.Enums)
local u56 = {}
u56.__index = u56

function u56.new()
    -- Line: 59
    -- upvalues: CursorController (val), InputController (val), FFlagEnableVirtualCursorMoveAssist (val)
    -- upvalues: MoveAssistController (val), SelectionController (val), FFlagEnableVirtualCursorDebugging (val)
    -- upvalues: VirtualCursorModular (val), u56 (val)
    local v1
    local v2 = CursorController.new()
    local v3 = InputController.new(v2)
    local v4 = SelectionController.new(v3, v2, if not FFlagEnableVirtualCursorMoveAssist then nil else MoveAssistController.new())
    local v5 = nil

    if FFlagEnableVirtualCursorDebugging and v1 then
        v5 = require(VirtualCursorModular.Controllers.MoveAssistDebugView).new()
    end

    local v6 = {
        _wasDisabledFromOtherInput = false,
        _boundToRenderStep = false,
        _wasDisabledFromMenuOpen = false,
        _cursorPosition = Vector2.new(),
        _cursorController = v2,
        _inputController = v3,
        _selectionController = v4,
        _moveAssistController = v1,
        _moveAssistDebugView = v5,
    }
    local v7 = setmetatable(v6, u56)

    v7:initialize()

    return v7
end

function u56:Destroy() -- Line: 93; upvalues: RunService (val)
    local _lastInputTypeChangedEventConnection = self._lastInputTypeChangedEventConnection

    if _lastInputTypeChangedEventConnection then
        _lastInputTypeChangedEventConnection:Disconnect()

        self._lastInputTypeChangedEventConnection = nil
    end

    local _gamepadCursorEnabledConnection = self._gamepadCursorEnabledConnection

    if _gamepadCursorEnabledConnection then
        _gamepadCursorEnabledConnection:Disconnect()

        self._gamepadCursorEnabledConnection = nil
    end

    local _menuOpenedEventConnection = self._menuOpenedEventConnection

    if _menuOpenedEventConnection then
        _menuOpenedEventConnection:Disconnect()

        self._menuOpenedEventConnection = nil
    end

    if self._boundToRenderStep then
        RunService:UnbindFromRenderStep("VirtualCursorStepped")

        self._boundToRenderStep = false
    end

    if self._inputController then
        self._inputController:Destroy()
    end

    if self._cursorController then
        self._cursorController:Destroy()
    end

    if self._moveAssistDebugView then
        self._moveAssistDebugView:Destroy()

        self._moveAssistDebugView = nil
    end
end

function u56:UpdateGamepadCursor() -- Line: 131; upvalues: GamepadService (val), UserInputService (val)
    if GamepadService.GamepadCursorEnabled then
        self:EnableVirtualCursor((UserInputService:GetMouseLocation()))
        return
    end

    self:EnableSelectionPreview()
end

function u56:initialize()
    -- Line: 141
    -- upvalues: UserInputService (val), GamepadService (val), FFlagEnableVirtualCursorDebugging (val)
    self._lastInputTypeChangedEventConnection = UserInputService.LastInputTypeChanged:Connect(function(a1)
        -- Line: 143
        -- upvalues: GamepadService (upval), self (val), FFlagEnableVirtualCursorDebugging (upval)
        if a1 == Enum.UserInputType.Gamepad1 or a1 == Enum.UserInputType.Focus then
            if a1 == Enum.UserInputType.Gamepad1 and self._wasDisabledFromOtherInput then
                GamepadService.GamepadCursorEnabled = true
                self._wasDisabledFromOtherInput = false
            end
        elseif GamepadService.GamepadCursorEnabled then
            GamepadService.GamepadCursorEnabled = false
            self._wasDisabledFromOtherInput = true
        elseif a1 == Enum.UserInputType.Gamepad1 and self._wasDisabledFromOtherInput then
            GamepadService.GamepadCursorEnabled = true
            self._wasDisabledFromOtherInput = false
        end

        if FFlagEnableVirtualCursorDebugging then
            print("LastInputTypeChanged", a1, "GamepadCursorEnabled", GamepadService.GamepadCursorEnabled, "_wasDisabledFromOtherInput", self._wasDisabledFromOtherInput)
        end
    end)
    self._gamepadCursorEnabledConnection = (GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled")):Connect(function()
        -- Line: 169
        -- upvalues: self (val)
        self:UpdateGamepadCursor()
    end)

    self:UpdateGamepadCursor()
end

function u56:onRenderStep(a2) -- Line: 176; types: self: table, a2: number
    self._selectionController:onRenderStep(a2)

    local _moveAssistDebugView = self._moveAssistDebugView
    local _moveAssistController = self._moveAssistController

    if _moveAssistDebugView and _moveAssistController then
        _moveAssistDebugView:update(_moveAssistController._debugSnapshot, (self._cursorController:GetCursorScreenGuiOffset()))
    end
end

function u56:EnableVirtualCursor(a2)
    -- Line: 186
    -- upvalues: GamepadService (val), Enums (val), RunService (val), GuiService (val)
    -- upvalues: FFlagVCWasDisabledFromMenuOpen (val)
    -- types: self: table, a2: userdata
    self._cursorController:Enable(a2)
    GamepadService:SetGamepadCursorPosition(a2)
    self._inputController:SetBehavior(Enums.Behavior.VirtualCursor)

    if not self._boundToRenderStep then
        RunService:BindToRenderStep(
            "VirtualCursorStepped",
            Enum.RenderPriority.Input.Value + 1,
            function(a1) -- Line: 192; upvalues: self (val); types: a1: number
                self:onRenderStep(a1)
            end
        )

        self._boundToRenderStep = true
    end

    self._menuOpenedEventConnection = GuiService.MenuOpened:Connect(function()
        -- Line: 198
        -- upvalues: GamepadService (upval), FFlagVCWasDisabledFromMenuOpen (upval), self (val)
        GamepadService.GamepadCursorEnabled = false

        if FFlagVCWasDisabledFromMenuOpen then
            self._wasDisabledFromMenuOpen = true
        end
    end)
end

function u56:EnableSelectionPreview()
    -- Line: 206
    -- upvalues: Enums (val), RunService (val), GuiService (val), FFlagVCWasDisabledFromMenuOpen (val)
    local _menuOpenedEventConnection = self._menuOpenedEventConnection

    if _menuOpenedEventConnection then
        _menuOpenedEventConnection:Disconnect()

        self._menuOpenedEventConnection = nil
    end

    self._cursorController:Disable()
    self._inputController:SetBehavior(Enums.Behavior.SelectionPreview)

    if self._boundToRenderStep then
        RunService:UnbindFromRenderStep("VirtualCursorStepped")

        self._boundToRenderStep = false
    end

    GuiService.SelectedObject = nil

    if not FFlagVCWasDisabledFromMenuOpen or not self._wasDisabledFromMenuOpen then
        GuiService.SelectedCoreObject = nil
    end

    if FFlagVCWasDisabledFromMenuOpen then
        self._wasDisabledFromMenuOpen = false
    end
end

return u56.new()