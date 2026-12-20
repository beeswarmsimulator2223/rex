-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Controllers.SelectionController
-- Decompile time: 95.33 ms

local Parent = script.Parent.Parent
local GuiService = game:GetService("GuiService")
local GamepadService = game:GetService("GamepadService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Parent_2 = (script:FindFirstAncestor("VirtualCursorModular")).Parent
local SharedFlags = require(Parent_2.SharedFlags)
local FFlagEnableVirtualCursorMoveAssist = SharedFlags.FFlagEnableVirtualCursorMoveAssist
local FIntVirtualCursorMoveAssistLevel = SharedFlags.FIntVirtualCursorMoveAssistLevel
local FIntVirtualCursorMoveAssistHoverSpeed = SharedFlags.FIntVirtualCursorMoveAssistHoverSpeed
local FFlagVirtualCursorInputSink = SharedFlags.FFlagVirtualCursorInputSink
local FIntVirtualCursorMoveAssistSpeedSizeMinScale = SharedFlags.FIntVirtualCursorMoveAssistSpeedSizeMinScale
local FIntVirtualCursorMoveAssistSpeedSizeMaxScale = SharedFlags.FIntVirtualCursorMoveAssistSpeedSizeMaxScale
local FIntVirtualCursorMoveAssistSpeedSmoothingTimeMs = SharedFlags.FIntVirtualCursorMoveAssistSpeedSmoothingTimeMs
local Properties = require(Parent.Properties)
local Util = require(Parent.Util)
local GetMaxSpeed = Util.GetMaxSpeed
local GetUsesInputSink = Util.GetUsesInputSink
local IsCircleContainedInGuiObject = Util.IsCircleContainedInGuiObject
local IsScreenSpaceGuiObject = Util.IsScreenSpaceGuiObject
local IsSelectableGuiObject = Util.IsSelectableGuiObject
local IsSinkingGuiObject = Util.IsSinkingGuiObject
local GetPointRotatedAroundObject = Util.GetPointRotatedAroundObject
local cos = math.cos
local sin = math.sin
local abs = math.abs
local max = math.max
local min = math.min
local sign = math.sign
local u58 = {}
u58.__index = u58

function u58.new(a1, a2, a3) -- Line: 66; upvalues: Properties (val), u58 (val)
    return (setmetatable(
        {
            _isScrolling = false,
            _hoverSlowdown = 1,
            _inputController = a1,
            _cursorController = a2,
            _moveAssistController = a3,
            _selectionRadius = Properties.SelectionRadius,
            _scrolled = {},
        },
        u58
    ))
end

function u58:processScrolling(a2, a3, a4)
    -- Line: 85
    -- upvalues: Properties (val), abs (val), cos (val), sin (val), max (val), min (val), sign (val)
    -- types: self: table, a2: userdata, a3: userdata, a4: number
    if not a2:IsA("ScrollingFrame") or not a2.ScrollingEnabled or self._scrolled[a2] then
        return false
    end

    self._scrolled[a2] = true
    local ScrollVector = self._inputController:GetScrollVector()
    local v1 = Properties.ScrollingSpeed * a4
    local ScrollingRadius = Properties.ScrollingRadius
    local AbsoluteCanvasSize = a2.AbsoluteCanvasSize
    local AbsoluteSize = a2.AbsoluteSize
    local ScrollingDirection = a2.ScrollingDirection
    local v2 = false

    if AbsoluteSize.X < AbsoluteCanvasSize.X then
        v2 = true

        if ScrollingDirection ~= Enum.ScrollingDirection.XY then
            v2 = ScrollingDirection == Enum.ScrollingDirection.X
        end
    end

    local v3 = false

    if AbsoluteSize.Y < AbsoluteCanvasSize.Y then
        v3 = true

        if ScrollingDirection ~= Enum.ScrollingDirection.XY then
            v3 = ScrollingDirection == Enum.ScrollingDirection.Y
        end
    end

    local AbsolutePosition = a2.AbsolutePosition
    local v4 = a2.Rotation / 180 * 3.141592653589793

    if Properties.ThumbstickDeadzone < (abs(ScrollVector.x)) and v2 then
        a2.CanvasPosition = a2.CanvasPosition + Vector2.new(ScrollVector.x * v1, 0)
    end

    if Properties.ThumbstickDeadzone < (abs(ScrollVector.y)) and v3 then
        a2.CanvasPosition = a2.CanvasPosition + Vector2.new(0, ScrollVector.y * v1)
    end

    local v5 = Vector2.new(cos(v4), (sin(v4)))
    local v6 = Vector2.new(-sin(v4), (cos(v4)))
    local v7 = Vector2.new(a3.X, a3.Y) - AbsolutePosition
    local v8 = (v7:Dot(v5)) - AbsoluteSize.X / 2
    local v9 = (v7:Dot(v6)) - AbsoluteSize.Y / 2
    local v10 = (Vector2.new(abs(v8), (abs(v9)))) - AbsoluteSize / 2
    local Magnitude = (Vector2.new(max(v10.X, 0), (max(v10.Y, 0)))).Magnitude
    local v11 = max(v10.X, v10.Y)

    if abs(min(v11, 0) + Magnitude) < ScrollingRadius then
        if (abs(v10.X)) < abs(v10.Y) and v2 then
            a2.CanvasPosition = a2.CanvasPosition + Vector2.new(sign(v8) * v1, 0)
            self._cursorController:SetArrow(sign(v8), 0)

            return true
        end

        v11 = abs(v10.X)

        if abs(v10.Y) <= v11 and v3 then
            a2.CanvasPosition = a2.CanvasPosition + Vector2.new(0, sign(v9) * v1)
            self._cursorController:SetArrow(0, (sign(v9)))

            return true
        end
    end

    return false
end

function u58:getClosestCandidate(a2, a3, a4, a5, a6, a7)
    -- Line: 150
    -- upvalues: FFlagVirtualCursorInputSink (val), GetUsesInputSink (val), IsSelectableGuiObject (val)
    -- upvalues: GetPointRotatedAroundObject (val), IsSinkingGuiObject (val), IsCircleContainedInGuiObject (val)
    -- upvalues: Properties (val)
    -- types: self: table, a2: table, a3: userdata, a4: number, a5: number, a6: table?, a7: userdata?
    local AbsolutePosition, v1, v2, v3, v4, v5, v6
    local closestCandidate = nil
    local occludingCandidate = nil
    local closestDistance = (1 / 0)

    if a6 then
        closestCandidate = a6.closestCandidate
        occludingCandidate = a6.occludingCandidate
        closestDistance = a6.closestDistance
    end

    local v7 = false

    if a7 ~= nil then
        v7 = a7:IsA("CoreGui")
    end

    local v8 = nil
    local v9 = nil
    local v10, v11, v12, v13 = a3, a5, self, a7

    for i, j in a2, v8, v9 do
        if v12:processScrolling(j, v10, v11) then
            v12._isScrolling = true
            return closestCandidate, occludingCandidate, closestDistance
        end

        v1 = false

        if FFlagVirtualCursorInputSink and v13 ~= nil then
            v1 = GetUsesInputSink(j, v7)
        end

        v3 = if not FFlagVirtualCursorInputSink then nil else v1

        if IsSelectableGuiObject(j, v3) then
            AbsolutePosition = j.AbsolutePosition
            v2 = j.AbsolutePosition + j.AbsoluteSize
            v3 = 0
            v4 = if j.AbsoluteRotation == 0 then v10 else GetPointRotatedAroundObject(v10, j)

            if v4.X < AbsolutePosition.X
                or v4.Y < AbsolutePosition.Y
                or v2.X < v4.X
                or v2.Y < v4.Y then
                v5 = if not (v4.X < AbsolutePosition.X) then
                    if not (v2.X < v4.X) then 0 else v4.X - v2.X
                else
                    AbsolutePosition.X - v4.X
                v6 = if not (v4.Y < AbsolutePosition.Y) then
                    if not (v2.Y < v4.Y) then 0 else v4.Y - v2.Y
                else
                    AbsolutePosition.Y - v4.Y
                v3 = math.sqrt((math.pow(v5, 2)) + (math.pow(v6, 2)))
            end

            if v3 < closestDistance or closestCandidate == nil then
                closestCandidate = j
                closestDistance = v3
            end
        end

        if IsSinkingGuiObject(j, if not FFlagVirtualCursorInputSink then nil else v1)
            and IsCircleContainedInGuiObject(v10, Properties.CursorRadius * Properties.OcclusionRadiusScale, j) then
            return closestCandidate, j, closestDistance
        end
    end

    return closestCandidate, occludingCandidate, closestDistance
end

function u58.getSizeAdaptiveHoverSpeed(a1, a2, a3, a4, a5)
    -- Line: 232
    -- upvalues: Properties (val), min (val)
    -- types: a1: table, a2: userdata, a3: number, a4: number, a5: number
    local v1 = Properties.CursorRadius * 2
    local v2 = min(a2.AbsoluteSize.X, a2.AbsoluteSize.Y) / v1
    local v3 = a5 - a4
    local v4 = if not (v3 > 0) then 1 else math.clamp((v2 - a4) / v3, 0, 1)

    return a3 + (1 - a3) * v4
end

function u58:processMoving(a2)
    -- Line: 245
    -- upvalues: GuiService (val), GamepadService (val), FFlagEnableVirtualCursorMoveAssist (val)
    -- upvalues: FIntVirtualCursorMoveAssistLevel (val), Properties (val), GetMaxSpeed (val)
    -- upvalues: FIntVirtualCursorMoveAssistHoverSpeed (val), FIntVirtualCursorMoveAssistSpeedSizeMinScale (val)
    -- upvalues: FIntVirtualCursorMoveAssistSpeedSizeMaxScale (val), IsScreenSpaceGuiObject (val)
    -- upvalues: FIntVirtualCursorMoveAssistSpeedSmoothingTimeMs (val)
    -- types: self: table, a2: number
    local v1
    local v2 = (GuiService:GetScreenResolution()) + GuiService:GetGuiInset()
    local MoveVector = self._inputController:GetMoveVector()
    local GamepadCursorPosition = GamepadService:GetGamepadCursorPosition()
    local v3 = FFlagEnableVirtualCursorMoveAssist and FIntVirtualCursorMoveAssistLevel > 0

    if not v3 or self._isScrolling then
        if FFlagEnableVirtualCursorMoveAssist then
            self._moveAssistController:clearDebugSnapshot()
        end
    elseif Properties.MoveAssistMinInputMagnitude <= MoveVector.Magnitude then
        MoveVector = self._moveAssistController:applyMoveAssist(
            MoveVector,
            {
                cursorPosition = GamepadCursorPosition + (self._cursorController:GetCursorScreenGuiOffset()),
                strengthMultiplier = FIntVirtualCursorMoveAssistLevel / 100,
                candidates = self:getAssistCandidateList(GamepadCursorPosition, Properties.MoveAssistRadius),
            }
        )
    elseif FFlagEnableVirtualCursorMoveAssist then
        self._moveAssistController:clearDebugSnapshot()
    end

    local v4 = MoveVector * GetMaxSpeed()
    local _selectedObject = self._selectedObject

    if not v3 then
        v1 = v4
            * (if _selectedObject ~= nil then
                if not self._isScrolling then
                    Properties.SpeedAdjustmentTarget
                else
                    Properties.ScrollingSlowDown
            else
                1)
    else
        local SpeedAdjustmentTarget = if not (FIntVirtualCursorMoveAssistHoverSpeed > 0) then
            Properties.SpeedAdjustmentTarget
        else
            FIntVirtualCursorMoveAssistHoverSpeed / 100
        local v5 = FIntVirtualCursorMoveAssistSpeedSizeMinScale / 100
        local v6 = FIntVirtualCursorMoveAssistSpeedSizeMaxScale / 100

        if v5 < v6
            and _selectedObject ~= nil
            and not self._isScrolling
            and IsScreenSpaceGuiObject(_selectedObject) then
            SpeedAdjustmentTarget = self:getSizeAdaptiveHoverSpeed(_selectedObject, SpeedAdjustmentTarget, v5, v6)
        end

        local ScrollingSlowDown = if _selectedObject ~= nil then
            if not self._isScrolling then SpeedAdjustmentTarget else Properties.ScrollingSlowDown
        else
            1
        local v7 = FIntVirtualCursorMoveAssistSpeedSmoothingTimeMs / 1000

        if not (v7 > 0) then
            v1 = v4 * ScrollingSlowDown
        else
            local v8 = 1 - (math.exp(-a2 / v7))
            self._hoverSlowdown = self._hoverSlowdown
                + (ScrollingSlowDown - self._hoverSlowdown) * v8
            v1 = v4 * self._hoverSlowdown
        end
    end

    if 0 < v1.Magnitude then
        local v9 = GamepadCursorPosition + v1 * a2
        GamepadCursorPosition = Vector2.new(math.clamp(v9.X, 0, v2.X), (math.clamp(v9.Y, 0, v2.Y)))
    end

    self._cursorController:SetPosition(GamepadCursorPosition)
    GamepadService:SetGamepadCursorPosition(GamepadCursorPosition)
end

function u58.getCandidates(a1, a2, a3)
    -- Line: 344
    -- upvalues: Players (val), CoreGui (val)
    -- types: a1: table, a2: userdata, a3: number
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = if not LocalPlayer then nil else LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local GuiObjectsInCircle = if not PlayerGui then {} else PlayerGui:GetGuiObjectsInCircle(a2, a3)

    return {{CoreGui, (CoreGui:GetGuiObjectsInCircle(a2, a3))}, {PlayerGui, GuiObjectsInCircle}}
end

function u58:processAncestors(a2, a3, a4, a5)
    -- Line: 353
    -- types: self: table, a2: userdata, a3: userdata, a4: userdata, a5: number
    local Parent = a2.Parent

    while Parent do
        if Parent == a3 then
            break
        end

        if self:processScrolling(Parent, a4, a5) then
            self._isScrolling = true
            return
        end

        Parent = Parent.Parent
    end
end

function u58:processCandidates(a2, a3, a4)
    -- Line: 364
    -- upvalues: GuiService (val), FFlagVirtualCursorInputSink (val)
    -- types: self: table, a2: userdata, a3: number, a4: number
    local v1, v2, v3, v4, v5
    local v6 = a2 - GuiService:GetGuiInset()
    local v7 = self:getCandidates(v6, a3)
    local v8 = nil
    local v9 = nil
    local v10 = (1 / 0)
    self._scrolled = {}
    self._isScrolling = false
    local v11, v12 = a3, a4

    for i, v in ipairs(v7) do
        v1 = v[1]
        v5 = if not FFlagVirtualCursorInputSink then nil else v1
        v2, v3, v4 = v13:getClosestCandidate(
            v[2],
            v6,
            v11,
            v12,
            {closestCandidate = v8, occludingCandidate = v9, closestDistance = v10},
            v5
        )
        v8 = v2
        v9 = v3

        if v13._isScrolling then
            return nil, (1 / 0)
        end

        if v8 then
            v13:processAncestors(v8, v1, v6, v12)
        end

        if v13._isScrolling then
            return nil, (1 / 0)
        end

        if v9 and v9 ~= v8 then
            v13:processAncestors(v9, v1, v6, v12)
        end

        if v13._isScrolling then
            return nil, (1 / 0)
        end

        if v9 then
            return v8, v4
        end
    end

    return v8, v10
end

function u58:getAssistCandidateList(a2, a3)
    -- Line: 411
    -- upvalues: GuiService (val), CoreGui (val), FFlagVirtualCursorInputSink (val)
    -- types: self: table, a2: userdata, a3: number
    local v1, v2
    local v3 = a2 - (GuiService:GetGuiInset())
    local v4 = {}
    local v5 = {}
    local v6 = self

    for i, j in self:getCandidates(v3, a3) do
        v1 = nil
        v2 = nil

        for k, n in j[2], v1, v2 do
            if n:IsA("GuiObject") then
                if j[1] ~= CoreGui then
                    table.insert(v5, n)
                else
                    table.insert(if not FFlagVirtualCursorInputSink then v5 else v4, n)
                end
            end
        end
    end

    if FFlagVirtualCursorInputSink then
        return v6:filterAssistCandidates(v4, v5)
    end

    return v6:DEPRECATED_filterAssistCandidates(v5)
end

function u58.filterAssistCandidates(a1, a2, a3)
    -- Line: 443
    -- upvalues: Properties (val), GetUsesInputSink (val), IsSelectableGuiObject (val)
    -- upvalues: IsCircleContainedInGuiObject (val), IsSinkingGuiObject (val)
    -- types: a1: table, a2: table, a3: table
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = {}
    local v8 = Properties.CursorRadius * Properties.OcclusionRadiusScale
    local v9 = {a2, a3}
    local v10 = nil
    local v11 = nil

    for i, j in v9, v10, v11 do
        v1 = nil
        v2 = nil

        for k, n in j, v1, v2 do
            v5 = j == a2
            v3 = GetUsesInputSink(n, v5)

            if IsSelectableGuiObject(n, v3) then
                v4 = n.AbsolutePosition + n.AbsoluteSize * 0.5
                v5 = false

                for m, i5 in v7 do
                    if i5 ~= n and IsCircleContainedInGuiObject(v4, v8, i5) then
                        v5 = true
                        break
                    end
                end

                if not v5 then
                    table.insert(v6, n)
                end
            end

            if IsSinkingGuiObject(n, v3) then
                table.insert(v7, n)
            end
        end
    end

    return v6
end

function u58.DEPRECATED_filterAssistCandidates(a1, a2)
    -- Line: 487
    -- upvalues: Properties (val), IsSelectableGuiObject (val), IsCircleContainedInGuiObject (val)
    -- upvalues: IsSinkingGuiObject (val)
    -- types: a1: table, a2: table
    local v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = Properties.CursorRadius * Properties.OcclusionRadiusScale
    local v6 = nil
    local v7 = nil

    for i, j in a2, v6, v7 do
        if IsSelectableGuiObject(j) then
            v1 = j.AbsolutePosition + j.AbsoluteSize * 0.5
            v2 = false

            for k, n in v4 do
                if n ~= j and IsCircleContainedInGuiObject(v1, v5, n) then
                    v2 = true
                    break
                end
            end

            if not v2 then
                table.insert(v3, j)
            end
        end

        if IsSinkingGuiObject(j) then
            table.insert(v4, j)
        end
    end

    return v3
end

function u58.onRenderStep(a1, a2)
    -- Line: 517
    -- upvalues: GamepadService (val), Players (val), CoreGui (val), GuiService (val)
    -- types: a1: table, a2: number
    a1:processMoving(a2)

    local v1 = a1:processCandidates(GamepadService:GetGamepadCursorPosition(), a1._selectionRadius, a2)

    if v1 ~= a1._selectedObject then
        local LocalPlayer = Players.LocalPlayer
        local PlayerGui = if not LocalPlayer then nil else LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not v1 then
            a1._cursorController:SetHighlight(false)

            GuiService.SelectedObject = nil
            GuiService.SelectedCoreObject = nil
        else
            a1._cursorController:SetHighlight(true)

            if v1:IsDescendantOf(CoreGui) then
                GuiService.SelectedCoreObject = v1
                GuiService.SelectedObject = nil
            elseif PlayerGui and v1:IsDescendantOf(PlayerGui) then
                GuiService.SelectedObject = v1
                GuiService.SelectedCoreObject = nil
            end
        end

        a1._selectedObject = v1
    end
end

return u58