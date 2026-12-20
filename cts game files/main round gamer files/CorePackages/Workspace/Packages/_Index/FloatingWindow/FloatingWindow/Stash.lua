-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FloatingWindow.FloatingWindow.Stash
-- Decompile time: 5.30 ms

require(script.Parent.Corner)

local Edge = require(script.Parent.Edge)
local Geometry = require(script.Parent.Geometry)

require(script.Parent.Types)

local u20 = {}

local function hiddenFractionPastEdge(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: Edge (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local v1 = a3 / 2

    if a4 == Edge.Left then
        return (v1.X - a1.X) / a3.X
    end

    return (a1.X + v1.X - a2.X) / a3.X
end

function u20.resolveEdge(a1, a2, a3, a4)
    -- Line: 44
    -- upvalues: Edge (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local v1, v2
    local v3 = nil
    local minimumHiddenFraction = a4.minimumHiddenFraction
    local edges = a4.edges
    local v4 = nil
    local v5 = nil
    local v6, v7, v8 = a3, a1, a2

    for i, j in edges, v4, v5 do
        v2 = v6 / 2
        v1 = if j ~= Edge.Left then
            (v7.X + v2.X - v8.X) / v6.X
        else
            (v2.X - v7.X) / v6.X

        if minimumHiddenFraction < v1 then
            v3 = j
            minimumHiddenFraction = v1
        end
    end

    return v3
end

function u20.target(a1, a2, a3, a4, a5, a6)
    -- Line: 58
    -- upvalues: Geometry (val), Edge (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a6: number
    local v1 = Geometry.clampCenter(a1, a2, a3)
    local v2 = a3 / 2

    if a5 == Edge.Left then
        return Vector2.new(a4.visiblePixels - v2.X - a6, v1.Y)
    end

    return Vector2.new(a2.X + v2.X - a4.visiblePixels + a6, v1.Y)
end

function u20.clampCenter(a1, a2, a3, a4)
    -- Line: 74
    -- upvalues: Geometry (val), Edge (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local v1 = Geometry.centerLimits(a2, a3)

    if table.find(a4.edges, Edge.Left) ~= nil then
        v1.left = (-1 / 0)
    end

    if table.find(a4.edges, Edge.Right) ~= nil then
        v1.right = (1 / 0)
    end

    return Geometry.clampToLimits(a1, v1)
end

local function stashedSpot(a1, a2, a3, a4)
    -- Line: 85
    -- upvalues: u20 (val), Geometry (val), Edge (val)
    -- types: a1: table, a2: table
    local v1 = u20.target(a2.center, a2.boundsSize, a2.windowSize, a3, a4, a2.screenInset(a4))
    local v2 = Geometry.normalizedCenter(v1, a2.boundsSize)

    return {
        center = v1,
        corner = a1.corner,
        edge = a4,
        normalizedPosition = Vector2.new(if a4 ~= Edge.Left then 1 else 0, v2.Y),
    }
end

local function allowedEdge(a1, a2) -- Line: 96
    if a1 ~= nil and table.find(a2.edges, a1) ~= nil then
        return a1
    end

    return nil
end

function u20.follow(a1, a2) -- Line: 103; upvalues: u20 (val); types: a1: table
    local edge = a1.dock.edge
    local v1 = if edge == nil then
        nil
    else
        if table.find(a2.edges, edge) ~= nil then edge else nil

    if v1 ~= nil then
        return u20.target(a1.center, a1.boundsSize, a1.windowSize, a2, v1, a1.screenInset(v1))
    end

    return u20.clampCenter(a1.center, a1.boundsSize, a1.windowSize, a2)
end

function u20.release(a1, a2, a3) -- Line: 111; upvalues: u20 (val), stashedSpot (val); types: a1: table, a2: table
    local v1 = u20.resolveEdge(a2.center, a2.boundsSize, a2.windowSize, a3)

    if v1 == nil then
        return a1
    end

    return (stashedSpot(a1, a2, a3, v1))
end

function u20.rest(a1, a2, a3) -- Line: 119; upvalues: stashedSpot (val); types: a1: table, a2: table
    local v1
    local edge = a2.dock.edge

    if (if edge == nil then nil else if table.find(a3.edges, edge) ~= nil then edge else nil)
        == nil then
        return a1
    end

    return (stashedSpot(a1, a2, a3, v1))
end

return u20