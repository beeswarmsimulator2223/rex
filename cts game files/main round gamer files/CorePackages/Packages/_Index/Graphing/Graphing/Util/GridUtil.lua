-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Util.GridUtil
-- Decompile time: 5.51 ms

local Graphing = script:FindFirstAncestor("Graphing")
local MathUtil = require(Graphing.Util.MathUtil)
local Types = require(Graphing.Types)
local u12 = {}

function u12.getUniformValues(a1, a2, a3, a4) -- Line: 12; types: a2: number, a3: number, a4: table
    local v1

    if a3 < a2 then
        local v2 = a2
        a2 = a3
        a3 = v2
    end

    local Unit = a1.Unit
    local v3 = a1.Offset or 0
    local v4 = {}

    for i = (math.ceil((a2 - v3) / Unit - Unit * 1e-09)), (math.floor((a3 - v3) / Unit + Unit * 1e-09)) do
        v1 = v3 + i * Unit

        if not a4[v1] then
            table.insert(v4, v1)
        end
    end

    return v4
end

function u12.getLogarithmicValues(a1, a2, a3, a4)
    -- Line: 41
    -- upvalues: MathUtil (val)
    -- types: a2: number, a3: number, a4: table
    local v1

    if a3 < a2 then
        local v2 = a2
        a2 = a3
        a3 = v2
    end

    local Base = a1.Base
    local v3 = a1.Subdivision or 0
    local v4 = math.max(a1.MinExponent or -10, (MathUtil.log(Base, a2)))
    local v5 = math.max(v4, (MathUtil.log(Base, a3)))
    local v6 = {}
    local v7 = 0

    for i = (math.floor(v4)), (math.ceil(v5)) do
        v1 = (math.pow(Base, i + 1 - v3))

        for j = (math.pow(Base, i)), (math.pow(Base, i + 1)), v1 do
            if a3 < j then
                break
            end

            if not (j < a2) and j ~= v7 then
                v7 = j

                if not a4[j] then
                    table.insert(v6, j)
                end
            end
        end
    end

    return v6
end

function u12.getValuesValues(a1, a2, a3, a4) -- Line: 85; types: a2: number, a3: number, a4: table
    local v1 = {}

    for i, j in a1.Values do
        if a2 <= j and j <= a3 and not a4[j] then
            table.insert(v1, j)
        end
    end

    return v1
end

function u12.getValues(a1, a2, a3, a4) -- Line: 100; upvalues: Types (val), u12 (val); types: a4: table?
    local v1 = {}

    if a4 then
        for i, j in a4 do
            v1[j] = true
        end
    end

    local v2 = a3.getViewportRect()
    local X = if a1 ~= Types.AXIS_X then v2.Min.Y else v2.Min.X
    local X_2 = if a1 ~= Types.AXIS_X then v2.Max.Y else v2.Max.X

    if a2.Type == Types.SCALE_UNIFORM then
        return (u12.getUniformValues(a2, X, X_2, v1))
    end

    if a2.Type == Types.SCALE_LOGARITHMIC then
        return (u12.getLogarithmicValues(a2, X, X_2, v1))
    end

    if a2.Type == Types.SCALE_VALUES then
        return (u12.getValuesValues(a2, X, X_2, v1))
    end

    assert(false, (("Axis schema %* not supported"):format(a2.Type)))

    return {}
end

function u12.trimRoundingError(a1) -- Line: 136; types: a1: number
    local v1 = string.format("%.10f", a1):gsub("^0*(.-)%.?0*$", "%1")

    if v1 == "" or v1:sub(1, 1) == "." then
        v1 = "0" .. v1
    end

    return v1
end

function u12.getAnchorPointForSide(a1) -- Line: 146; upvalues: Types (val)
    if a1 == Types.SIDE_LEFT then
        return Vector2.new(1, 0.5)
    end

    if a1 == Types.SIDE_RIGHT then
        return Vector2.new(0, 0.5)
    end

    if a1 == Types.SIDE_TOP then
        return Vector2.new(0.5, 1)
    end

    if a1 == Types.SIDE_BOTTOM then
        return Vector2.new(0.5, 0)
    end

    assert(false, (("Side %* not supported"):format(a1)))
end

function u12.getTextAlignmentsFromAnchorPoint(a1) -- Line: 160; types: a1: userdata
    local Left = if a1.X ~= 0 then
        if a1.X ~= 1 then Enum.TextXAlignment.Center else Enum.TextXAlignment.Right
    else
        Enum.TextXAlignment.Left

    if a1.Y == 0 then
        return Left, Enum.TextYAlignment.Top
    end

    if a1.Y == 1 then
        return Left, Enum.TextYAlignment.Bottom
    end

    return Left, Enum.TextYAlignment.Center
end

return u12