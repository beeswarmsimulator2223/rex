-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FloatingWindow.FloatingWindow.Geometry
-- Decompile time: 4.49 ms

local Corner = require(script.Parent.Corner)
local u5 = {}

function u5.hasPositiveSize(a1) -- Line: 15; types: a1: userdata
    local v1 = false

    if 0 < a1.X then
        v1 = 0 < a1.Y
    end

    return v1
end

function u5.resolveCenter(a1, a2) -- Line: 19; types: a1: Vector2, a2: userdata
    return Vector2.new(a1.X.Scale * a2.X + a1.X.Offset, a1.Y.Scale * a2.Y + a1.Y.Offset)
end

function u5.centerLimits(a1, a2) -- Line: 23; types: a1: userdata, a2: userdata
    local v1 = a2 / 2
    return {
        left = v1.X,
        right = a1.X - v1.X,
        top = v1.Y,
        bottom = a1.Y - v1.Y,
    }
end

local function clampAxis(a1, a2, a3) -- Line: 34; types: a1: number, a2: number, a3: number
    if a3 <= a2 then
        return (a2 + a3) / 2
    end

    return (math.clamp(a1, a2, a3))
end

function u5.clampToLimits(a1, a2) -- Line: 41; types: a1: userdata, a2: table
    local new = Vector2.new
    local X = a1.X
    local left = a2.left
    local right = a2.right
    local v1 = if not (right <= left) then
        math.clamp(X, left, right)
    else
        (left + right) / 2
    local Y = a1.Y
    local top = a2.top
    local bottom = a2.bottom

    return new(v1, if not (bottom <= top) then math.clamp(Y, top, bottom) else (top + bottom) / 2)
end

function u5.clampCenter(a1, a2, a3) -- Line: 45; upvalues: u5 (val); types: a1: userdata, a2: userdata, a3: userdata
    return u5.clampToLimits(a1, u5.centerLimits(a2, a3))
end

local function cornerFromSides(a1, a2) -- Line: 49; upvalues: Corner (val); types: a1: boolean, a2: boolean
    if a1 then
        if a2 then
            return Corner.TopLeft
        end

        return Corner.BottomLeft
    end

    if a2 then
        return Corner.TopRight
    end

    return Corner.BottomRight
end

local function isLeftCorner(a1) -- Line: 56; upvalues: Corner (val)
    local v1 = true

    if a1 ~= Corner.TopLeft then
        v1 = a1 == Corner.BottomLeft
    end

    return v1
end

local function isTopCorner(a1) -- Line: 60; upvalues: Corner (val)
    local v1 = true

    if a1 ~= Corner.TopLeft then
        v1 = a1 == Corner.TopRight
    end

    return v1
end

function u5.nearestCorner(a1, a2) -- Line: 65; upvalues: Corner (val); types: a1: userdata, a2: userdata
    local v1 = a1.X < a2.X / 2
    local v2 = a1.Y <= a2.Y / 2

    if v1 then
        if v2 then
            return Corner.TopLeft
        end

        return Corner.BottomLeft
    end

    if v2 then
        return Corner.TopRight
    end

    return Corner.BottomRight
end

function u5.fixedAxisCorner(a1, a2, a3, a4)
    -- Line: 72
    -- upvalues: u5 (val), Corner (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local v1 = u5.nearestCorner(a1, a2)
    local v2 = u5.centerLimits(a2, a3)
    local v3 = v2.left < v2.right
    local v4 = v2.top < v2.bottom
    local v5 = if not v3 then a4 else v1
    local v6 = true

    if v5 ~= Corner.TopLeft then
        v6 = v5 == Corner.BottomLeft
    end

    local v7 = if not v4 then a4 else v1
    v5 = true

    if v7 ~= Corner.TopLeft then
        v5 = v7 == Corner.TopRight
    end

    if v6 then
        if v5 then
            return Corner.TopLeft
        end

        return Corner.BottomLeft
    end

    if v5 then
        return Corner.TopRight
    end

    return Corner.BottomRight
end

function u5.cornerTarget(a1, a2, a3)
    -- Line: 82
    -- upvalues: u5 (val), Corner (val)
    -- types: a1: userdata, a2: userdata
    local v1 = u5.centerLimits(a1, a2)
    local v2 = true

    if a3 ~= Corner.TopLeft then
        v2 = a3 == Corner.BottomLeft
    end

    local left = if not v2 then v1.right else v1.left
    local v3 = true

    if a3 ~= Corner.TopLeft then
        v3 = a3 == Corner.TopRight
    end

    return u5.clampToLimits(Vector2.new(left, if not v3 then v1.bottom else v1.top), v1)
end

function u5.normalizedCenter(a1, a2) -- Line: 90; types: a1: userdata, a2: userdata
    return Vector2.new(math.clamp(a1.X / a2.X, 0, 1), (math.clamp(a1.Y / a2.Y, 0, 1)))
end

function u5.normalizedCornerPosition(a1) -- Line: 97; upvalues: Corner (val)
    local v1 = true

    if a1 ~= Corner.TopLeft then
        v1 = a1 == Corner.BottomLeft
    end

    local v2 = true

    if a1 ~= Corner.TopLeft then
        v2 = a1 == Corner.TopRight
    end

    return Vector2.new(if not v1 then 1 else 0, if not v2 then 1 else 0)
end

return u5