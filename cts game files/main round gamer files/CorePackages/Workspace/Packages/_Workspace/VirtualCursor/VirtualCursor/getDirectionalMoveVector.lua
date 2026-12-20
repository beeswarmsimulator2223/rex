-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursor.VirtualCursor.getDirectionalMoveVector
-- Decompile time: 2.85 ms

local function getDirectionForKeycode(a1, a2) -- Line: 7; types: a2: number
    if a1 == Enum.KeyCode.ButtonUp then
        return Vector2.new(0, -a2)
    end

    if a1 == Enum.KeyCode.ButtonDown then
        return Vector2.new(0, a2)
    end

    if a1 == Enum.KeyCode.ButtonLeft then
        return Vector2.new(-a2, 0)
    end

    if a1 == Enum.KeyCode.ButtonRight then
        return Vector2.new(a2, 0)
    end

    return Vector2.zero
end

return function(a1) -- Line: 20; upvalues: getDirectionForKeycode (val); types: a1: table
    local zero = Vector2.zero

    for i, j in a1 do
        zero = zero + getDirectionForKeycode(i, j)
    end

    if 1 < zero.Magnitude then
        zero = zero.Unit
    end

    return zero
end