-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursor.VirtualCursor.OnRenderStep
-- Decompile time: 34.40 ms

local Parent = script.Parent
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local GamepadService = game:GetService("GamepadService")
local CoreGui = game:GetService("CoreGui")
local u22 = nil
local Input = require(Parent.Input)
local Interface = require(Parent.Interface)
local Properties = require(Parent.Properties)
local isCircleContainedInGuiObject = require(Parent.isCircleContainedInGuiObject)
local isSelectableGuiObject = require(Parent.isSelectableGuiObject)
local RotatePointAroundObject = require(Parent.RotatePointAroundObject)
local u41 = 1
local u42 = false
local sin = math.sin
local cos = math.cos
local abs = math.abs
local max = math.max
local min = math.min
local sign = math.sign
local abs_2 = math.abs
local u50 = {}
local u51 = nil
local u52 = nil
local u53 = (1 / 0)

local function contains(a1, a2, a3) -- Line: 37
    local v1 = false

    if a2.x <= a1.x then
        v1 = false

        if a2.y <= a1.y then
            v1 = false

            if a1.x <= a3.x then
                v1 = a1.y <= a3.y
            end
        end
    end

    return v1
end

local function handleScrollingFrame(a1, a2, a3)
    -- Line: 41
    -- upvalues: u50 (val), Input (val), Properties (val), abs_2 (val), cos (val), sin (val), max (val), min (val)
    -- upvalues: sign (val), Interface (val)
    if not a1:IsA("ScrollingFrame") or not a1.ScrollingEnabled or u50[a1] then
        return false
    end

    u50[a1] = true
    local Thumbstick2Vector = Input:GetThumbstick2Vector()
    local v1 = Properties.ScrollingSpeed * a3
    local ScrollingRadius = Properties.ScrollingRadius
    local AbsoluteCanvasSize = a1.AbsoluteCanvasSize
    local AbsoluteSize = a1.AbsoluteSize
    local ScrollingDirection = a1.ScrollingDirection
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

    local AbsoluteSize_2 = a1.AbsoluteSize
    local AbsolutePosition = a1.AbsolutePosition
    local v4 = a1.Rotation / 180 * 3.141592653589793

    if Properties.ThumbstickDeadzone < (abs_2(Thumbstick2Vector.x)) and v2 then
        a1.CanvasPosition = a1.CanvasPosition + Vector2.new(Thumbstick2Vector.x * v1, 0)
    end

    if Properties.ThumbstickDeadzone < (abs_2(Thumbstick2Vector.y)) and v3 then
        a1.CanvasPosition = a1.CanvasPosition + Vector2.new(0, Thumbstick2Vector.y * v1)
    end

    local v5 = Vector2.new(cos(v4), (sin(v4)))
    local v6 = Vector2.new(-sin(v4), (cos(v4)))
    local v7 = Vector2.new(a2.X, a2.Y) - AbsolutePosition
    local v8 = (v7:Dot(v5)) - AbsoluteSize_2.X / 2
    local v9 = (v7:Dot(v6)) - AbsoluteSize_2.Y / 2
    local v10 = (Vector2.new(abs_2(v8), (abs_2(v9)))) - AbsoluteSize_2 / 2
    local Magnitude = (Vector2.new(max(v10.x, 0), (max(v10.y, 0)))).Magnitude
    local v11 = max(v10.x, v10.y)

    if abs_2(min(v11, 0) + Magnitude) < ScrollingRadius then
        if (abs_2(v10.x)) < abs_2(v10.y) and v2 then
            a1.CanvasPosition = a1.CanvasPosition + Vector2.new(sign(v8) * v1, 0)
            Interface:SetArrow(sign(v8), 0)

            return true
        end

        v11 = abs_2(v10.x)

        if abs_2(v10.y) <= v11 and v3 then
            a1.CanvasPosition = a1.CanvasPosition + Vector2.new(0, sign(v9) * v1)
            Interface:SetArrow(0, (sign(v9)))

            return true
        end
    end

    return false
end

local function findClosestOrOccludingGuiObject(a1, a2, a3, a4)
    -- Line: 106
    -- upvalues: handleScrollingFrame (val), u42 (ref), isSelectableGuiObject (val), u51 (ref)
    -- upvalues: RotatePointAroundObject (val), u53 (ref), isCircleContainedInGuiObject (val), Properties (val)
    -- upvalues: u52 (ref)
    -- types: a1: userdata, a2: table
    local AbsolutePosition, v1, v2, v3, v4, v5, v6
    local v7, v8 = a3, a4

    for i, v in ipairs(a2) do
        if handleScrollingFrame(v, v7, v8) then
            u42 = true
            return
        end

        v6 = isSelectableGuiObject(v)

        if v6 and not u51 then
            u51 = v
        end

        if v6 then
            AbsolutePosition = v.AbsolutePosition
            v1 = v.AbsolutePosition + v.AbsoluteSize
            v2 = 0
            v3 = if v.AbsoluteRotation == 0 then v7 else RotatePointAroundObject(v7, v)

            if v3.x < AbsolutePosition.x
                or v3.y < AbsolutePosition.y
                or v1.x < v3.x
                or v1.y < v3.y then
                v4 = if not (v3.x < AbsolutePosition.x) then
                    if not (v1.x < v3.x) then 0 else v3.x - v1.x
                else
                    AbsolutePosition.x - v3.x
                v5 = if not (v3.y < AbsolutePosition.y) then
                    if not (v1.y < v3.y) then 0 else v3.y - v1.y
                else
                    AbsolutePosition.y - v3.y
                v2 = math.sqrt((math.pow(v4, 2)) + (math.pow(v5, 2)))
            end

            if v2 < u53 then
                u51 = v
                u53 = v2
            end
        end

        if v.Visible
            and v.Active
            and v.Interactable
            and isCircleContainedInGuiObject(v7, Properties.CursorRadius * Properties.OcclusionRadiusScale, v) then
            u52 = v
            return
        end
    end
end

local function handleScrollingInAncestors(a1, a2, a3, a4)
    -- Line: 161
    -- upvalues: handleScrollingFrame (val), u42 (ref)
    -- types: a1: userdata, a2: userdata
    local Parent = a1.Parent

    while Parent do
        if Parent == a2 then
            break
        end

        if handleScrollingFrame(Parent, a3, a4) then
            u42 = true
            return
        end

        Parent = Parent.Parent
    end
end

local function processCursorPosition(a1, a2, a3)
    -- Line: 172
    -- upvalues: u50 (val), u51 (ref), u52 (ref), u53 (ref), GuiService (val), u22 (ref), Players (val), CoreGui (val)
    -- upvalues: u42 (ref), findClosestOrOccludingGuiObject (val), handleScrollingInAncestors (val)
    local v1
    table.clear(u50)

    u51 = nil
    u52 = nil
    u53 = (1 / 0)
    local v2 = a1 - GuiService:GetGuiInset()

    if u22 == nil then
        u22 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    end

    local GuiObjectsInCircle = if not u22 then {} else u22:GetGuiObjectsInCircle(v2, a2)
    local GuiObjectsInCircle_2 = CoreGui:GetGuiObjectsInCircle(v2, a2)
    u42 = false
    local v3 = a3

    for i, v in ipairs({{CoreGui, GuiObjectsInCircle_2}, {u22, GuiObjectsInCircle}}) do
        v1 = v[1]
        findClosestOrOccludingGuiObject(v1, v[2], v2, v3)

        if u42 then
            return nil
        end

        if u51 then
            handleScrollingInAncestors(u51, v1, v2, v3)
        end

        if u42 then
            return nil
        end

        if u52 and u52 ~= u51 then
            handleScrollingInAncestors(u52, v1, v2, v3)
        end

        if u42 then
            return nil
        end

        if u52 then
            return u51
        end
    end

    return u51
end

local function getMaxSpeed() -- Line: 237; upvalues: GuiService (val), Properties (val)
    return GuiService:GetScreenResolution().Magnitude * Properties.MaxSpeedRelative
end

return function(a1, a2)
    -- Line: 242
    -- upvalues: GuiService (val), Input (val), GamepadService (val), u41 (ref), Interface (val), u42 (ref)
    -- upvalues: Properties (val), processCursorPosition (val), CoreGui (val), u22 (ref)
    local v1
    local v2 = (GuiService:GetScreenResolution()) + GuiService:GetGuiInset()
    local ThumbstickVector = Input:GetThumbstickVector()
    local GamepadCursorPosition = GamepadService:GetGamepadCursorPosition()

    Vector2.new()

    if a1.SelectedObject == nil then
        u41 = 1
        Interface:SetCursorHighlight(false)
    end

    if u42 then
        u41 = Properties.ScrollingSlowDown
    end

    local v3 = ThumbstickVector
        * (GuiService:GetScreenResolution().Magnitude * Properties.MaxSpeedRelative)
        * u41

    if 0 < v3.Magnitude then
        v1 = GamepadCursorPosition + v3 * a2
        GamepadCursorPosition = Vector2.new(math.clamp(v1.x, 0, v2.x), (math.clamp(v1.y, 0, v2.y)))
    end

    Interface:SetCursorPosition(GamepadCursorPosition)
    GamepadService:SetGamepadCursorPosition(GamepadCursorPosition)

    a1.CursorPosition = GamepadCursorPosition
    v1 = processCursorPosition(GamepadCursorPosition, Properties.SelectionRadius, a2)

    if v1 ~= a1.PreviouslySelectedObject then
        a1.PreviouslySelectedObject = v1
        Interface:SetCursorHighlight(v1 ~= nil)

        if not v1 then
            a1.SelectedObject = nil
            u41 = 1
        elseif v1 ~= a1.SelectedObject then
            a1.SelectedObject = v1
            u41 = Properties.SpeedAdjustmentTarget
        end

        if a1.SelectedObject == nil then
            GuiService.SelectedObject = nil
            GuiService.SelectedCoreObject = nil

            return
        end

        if a1.SelectedObject:IsDescendantOf(CoreGui) then
            GuiService.SelectedCoreObject = a1.SelectedObject
            GuiService.SelectedObject = nil

            return
        end

        if a1.SelectedObject:IsDescendantOf(u22) then
            GuiService.SelectedObject = a1.SelectedObject
            GuiService.SelectedCoreObject = nil
        end
    end
end