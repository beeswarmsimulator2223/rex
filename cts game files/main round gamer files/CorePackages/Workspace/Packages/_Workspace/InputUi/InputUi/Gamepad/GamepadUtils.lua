-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InputUi.InputUi.Gamepad.GamepadUtils
-- Decompile time: 2.45 ms

local u5 = game:DefineFastFlag("AXSetAngularVelocityIsOptional", false)
local u6 = {}

function u6.normalizeStickByDeadzone(a1, a2) -- Line: 18; types: a1: userdata, a2: number?
    local Magnitude = a1.Magnitude
    local v1 = a2 or 0.2

    if Magnitude < v1 then
        return Vector2.new(0, 0)
    end

    return (Magnitude - v1) / (1 - v1) * a1.Unit
end

function u6.rotateAndZoom(a1, a2, a3, a4, a5)
    -- Line: 28
    -- upvalues: u6 (val), u5 (val)
    -- types: a1: userdata, a2: number, a3: function?, a4: function?, a5: function?
    local v1 = u6.normalizeStickByDeadzone(Vector2.new(a1.Position.X, a1.Position.Y))

    if v1 == Vector2.new(0, 0) then
        return
    end

    if not u5 or a3 then
        a3(0)
    end

    if a4 and 0.5 < (math.abs(v1.X)) then
        a4(a2 * v1.X * 2.0943951023931953)
    end

    if a5 and 0.5 < (math.abs(v1.Y)) then
        a5(a2 * -v1.Y * 10)
    end
end

function u6.mapPositionToDirection(a1) -- Line: 56; upvalues: u6 (val); types: a1: userdata
    local v1 = u6.normalizeStickByDeadzone(a1)
    local X = v1.X
    local Y = v1.Y

    if not (X * X + Y * Y > 0.25) then
        return nil
    end

    local v2 = math.atan2(Y, X)

    if v2 > -2.356194490192345 and v2 <= -0.7853981633974483 then
        return Enum.KeyCode.Down
    end

    if v2 > -0.7853981633974483 and v2 <= 0.7853981633974483 then
        return Enum.KeyCode.Right
    end

    if v2 > 0.7853981633974483 and v2 <= 2.356194490192345 then
        return Enum.KeyCode.Up
    end

    if not (v2 > 2.356194490192345) and not (v2 <= -2.356194490192345) then
        return nil
    end

    return Enum.KeyCode.Left
end

return u6