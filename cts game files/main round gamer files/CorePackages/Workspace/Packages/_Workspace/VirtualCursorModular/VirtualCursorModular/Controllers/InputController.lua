-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Controllers.InputController
-- Decompile time: 38.27 ms

local Parent = script.Parent.Parent
local ContextActionService = game:GetService("ContextActionService")
local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Util = require(Parent.Util)
local ProcessThumbstickInput = Util.ProcessThumbstickInput
local GetRectCenter = Util.GetRectCenter
local GetThumbstickInputFromDirectionalInput = Util.GetThumbstickInputFromDirectionalInput
local Enums = require(Parent.Enums)
local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 37; upvalues: Enums (val), u32 (val)
    return (setmetatable(
        {
            _enabled = false,
            _cursorController = a1,
            _moveVector = Vector2.new(),
            _scrollVector = Vector2.new(),
            _behavior = Enums.Behavior.SelectionPreview,
            _activeDirections = {},
        },
        u32
    ))
end

function u32.Destroy(a1) -- Line: 56
    if a1._selectedObjectChangedConnection then
        a1._selectedObjectChangedConnection:Disconnect()
    end

    if a1._gamepadSelectionRect2DChangedConnection then
        a1._gamepadSelectionRect2DChangedConnection:Disconnect()
    end

    if a1._selectedRectChangedConnection then
        a1._selectedRectChangedConnection:Disconnect()
    end

    if a1._inputBeganConnection then
        a1._inputBeganConnection:Disconnect()
    end

    if a1._inputEndedConnection then
        a1._inputEndedConnection:Disconnect()
    end
end

function u32:OnMove(a2, a3)
    -- Line: 78
    -- upvalues: Enums (val), GuiService (val), ProcessThumbstickInput (val), GetRectCenter (val)
    -- types: self: table, a3: userdata?
    if self._behavior ~= Enums.Behavior.SelectionPreview
        or GuiService.SelectedObject == nil then
        return Enum.ContextActionResult.Pass
    end

    if a3 then
        self._moveVector = ProcessThumbstickInput(Vector2.new(a3.Position.X, a3.Position.Y))
    end

    local v1 = true

    if GuiService.SelectedCoreObject ~= nil then
        v1 = GuiService.SelectedObject ~= nil
    end

    local v2 = self._moveVector ~= Vector2.zero
    local v3 = v1 and v2

    if not v3 or self._cursorController:GetEnabled() then
        if not v3 and self._cursorController:GetEnabled() then
            self._cursorController:Disable()
        end
    elseif self._previousSelection then
        self._cursorController:Enable((GetRectCenter(self._previousSelection.SelectionRect2D)))
    elseif GuiService.SelectedObject then
        self._cursorController:Enable((GetRectCenter(GuiService.SelectedObject.SelectionRect2D)))
    end

    local _selectedRectChangedConnection = self._selectedRectChangedConnection

    if _selectedRectChangedConnection then
        _selectedRectChangedConnection:Disconnect()

        self._selectedRectChangedConnection = nil
    end

    if v3 and GuiService.SelectedObject then
        local SelectedObject = GuiService.SelectedObject
        self._selectedRectChangedConnection = (SelectedObject:GetPropertyChangedSignal("SelectionRect2D")):Connect(function()
            -- Line: 119
            -- upvalues: SelectedObject (val), self (val), Enums (upval), GetRectCenter (upval)
            if SelectedObject and self._behavior == Enums.Behavior.SelectionPreview then
                self._cursorController:TweenPosition((GetRectCenter(SelectedObject.SelectionRect2D)))
            end
        end)

        self._cursorController:TweenPosition((GetRectCenter(GuiService.SelectedObject.SelectionRect2D)))
    end

    return Enum.ContextActionResult.Pass
end

function u32:OnScroll(a2, a3) -- Line: 132; upvalues: Enums (val); types: self: table, a3: userdata?
    if self._behavior == Enums.Behavior.VirtualCursor then
        if a2 == Enum.UserInputState.Change and a3 then
            self._scrollVector = (Vector2.new(a3.Position.X, a3.Position.Y))
                * Vector2.new(1, -1)
            return Enum.ContextActionResult.Sink
        end

        self._scrollVector = Vector2.zero
    end

    return Enum.ContextActionResult.Pass
end

function u32:OnActivate(a2, a3) -- Line: 145; upvalues: GuiService (val); types: self: table, a3: userdata?
    if a2 ~= Enum.UserInputState.Begin then
        if a2 == Enum.UserInputState.End then
            if GuiService.SelectedObject or GuiService.SelectedCoreObject then
                self._cursorController:PlayTweenDefault()
            end
        end
    elseif GuiService.SelectedObject or GuiService.SelectedCoreObject then
        self._cursorController:PlayTweenActivate()
    end

    return Enum.ContextActionResult.Pass
end

function u32:OnDirectionalButtons(a2, a3)
    -- Line: 159
    -- upvalues: Enums (val), GetThumbstickInputFromDirectionalInput (val), ProcessThumbstickInput (val)
    -- types: self: table, a3: userdata?
    if self._behavior == Enums.Behavior.VirtualCursor and a3 then
        local KeyCode = a3.KeyCode

        if KeyCode ~= Enum.KeyCode.ButtonUp
            and KeyCode ~= Enum.KeyCode.ButtonDown
            and KeyCode ~= Enum.KeyCode.ButtonLeft
            and KeyCode ~= Enum.KeyCode.ButtonRight then
            return Enum.ContextActionResult.Pass
        end

        local Pass = Enum.ContextActionResult.Pass

        if a2 == Enum.UserInputState.Begin then
            self._activeDirections[a3.KeyCode] = a3.Position.Z
            Pass = Enum.ContextActionResult.Sink
        elseif a2 ~= Enum.UserInputState.Change then
            self._activeDirections[a3.KeyCode] = nil
        else
            self._activeDirections[a3.KeyCode] = a3.Position.Z
            Pass = Enum.ContextActionResult.Sink
        end

        local zero = Vector2.zero

        for i, j in self._activeDirections do
            zero = zero + GetThumbstickInputFromDirectionalInput(i, j)
        end

        if 1 < zero.Magnitude then
            zero = zero.Unit
        end

        self._moveVector = ProcessThumbstickInput(zero)

        return Pass
    end

    return Enum.ContextActionResult.Pass
end

function u32.GetMoveVector(a1) -- Line: 205
    return a1._moveVector
end

function u32.GetScrollVector(a1) -- Line: 209
    return a1._scrollVector
end

function u32.SetBehavior(a1, a2)
    -- Line: 213
    -- upvalues: Enums (val), ContextActionService (val), GamepadService (val), ProcessThumbstickInput (val)
    -- upvalues: UserInputService (val), GuiService (val)
    local _behavior = a1._behavior
    a1._behavior = a2

    if _behavior == Enums.Behavior.VirtualCursor then
        a1._moveVector = Vector2.new()
        a1._scrollVector = Vector2.new()

        table.clear(a1._activeDirections)
        ContextActionService:UnbindCoreAction(Enums.Action.DirectionalMove)
        ContextActionService:UnbindCoreAction(Enums.Action.Scroll)

        local _gamepadThumbstick1ChangedConnection = a1._gamepadThumbstick1ChangedConnection

        if _gamepadThumbstick1ChangedConnection then
            _gamepadThumbstick1ChangedConnection:Disconnect()

            a1._gamepadThumbstick1ChangedConnection = nil
        end

        local _inputBeganConnection = a1._inputBeganConnection

        if _inputBeganConnection then
            _inputBeganConnection:Disconnect()

            a1._inputBeganConnection = nil
        end

        local _inputEndedConnection = a1._inputEndedConnection

        if _inputEndedConnection then
            _inputEndedConnection:Disconnect()

            a1._inputEndedConnection = nil
        end

        a1:OnScroll(Enum.UserInputState.Cancel, nil)
    elseif _behavior == Enums.Behavior.SelectionPreview then
        ContextActionService:UnbindCoreAction(Enums.Action.Move)

        local _selectedObjectChangedConnection = a1._selectedObjectChangedConnection

        if _selectedObjectChangedConnection then
            _selectedObjectChangedConnection:Disconnect()

            a1._selectedObjectChangedConnection = nil
        end

        local _selectedRectChangedConnection = a1._selectedRectChangedConnection

        if _selectedRectChangedConnection then
            _selectedRectChangedConnection:Disconnect()

            a1._selectedRectChangedConnection = nil
        end
    end

    if a1._behavior ~= Enums.Behavior.VirtualCursor then
        if a1._behavior == Enums.Behavior.SelectionPreview then
            a1._selectedObjectChangedConnection = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
                -- Line: 301
                -- upvalues: a1 (val), GuiService (upval)
                a1:OnMove(Enum.UserInputState.Change, nil)

                a1._previousSelection = GuiService.SelectedObject
            end)
            local Move_2 = Enums.Action.Move
            local Value_3 = Enum.ContextActionPriority.High.Value
            local Thumbstick1 = Enum.KeyCode.Thumbstick1

            ContextActionService:BindCoreActionAtPriority(
                Move_2,
                function(a1_2, a2, a3) -- Line: 308; upvalues: a1 (val); types: a1_2: string, a3: userdata
                    return a1:OnMove(a2, a3)
                end,
                false,
                Value_3,
                Thumbstick1
            )
        end

        return
    end

    local Scroll_2 = Enums.Action.Scroll
    local Value = Enum.ContextActionPriority.High.Value
    local Thumbstick2 = Enum.KeyCode.Thumbstick2

    ContextActionService:BindCoreActionAtPriority(
        Scroll_2,
        function(a1_2, a2, a3) -- Line: 263; upvalues: a1 (val); types: a1_2: string, a3: userdata
            return a1:OnScroll(a2, a3)
        end,
        false,
        Value,
        Thumbstick2
    )

    local DirectionalMove_2 = Enums.Action.DirectionalMove
    local Value_2 = Enum.ContextActionPriority.High.Value
    local ButtonUp = Enum.KeyCode.ButtonUp
    local ButtonDown = Enum.KeyCode.ButtonDown
    local ButtonLeft = Enum.KeyCode.ButtonLeft
    local ButtonRight = Enum.KeyCode.ButtonRight

    ContextActionService:BindCoreActionAtPriority(
        DirectionalMove_2,
        function(a1_2, a2, a3) -- Line: 273; upvalues: a1 (val); types: a1_2: string, a3: userdata
            return a1:OnDirectionalButtons(a2, a3)
        end,
        false,
        Value_2,
        ButtonUp,
        ButtonDown,
        ButtonLeft,
        ButtonRight
    )

    a1._gamepadThumbstick1ChangedConnection = GamepadService.GamepadThumbstick1Changed:Connect(function(a1_2)
        -- Line: 284
        -- upvalues: a1 (val), ProcessThumbstickInput (upval)
        a1._moveVector = ProcessThumbstickInput(a1_2)
    end)
    a1._inputBeganConnection = UserInputService.InputBegan:Connect(function(a1_2, a2) -- Line: 289; upvalues: a1 (val)
        if a1_2.KeyCode == Enum.KeyCode.ButtonA
            or a1_2.KeyCode == Enum.KeyCode.ButtonCenter then
            a1:OnActivate(Enum.UserInputState.Begin, a1_2)
        end
    end)
    a1._inputEndedConnection = UserInputService.InputEnded:Connect(function(a1_2, a2) -- Line: 295; upvalues: a1 (val)
        if a1_2.KeyCode == Enum.KeyCode.ButtonA
            or a1_2.KeyCode == Enum.KeyCode.ButtonCenter then
            a1:OnActivate(Enum.UserInputState.End, a1_2)
        end
    end)
end

return u32