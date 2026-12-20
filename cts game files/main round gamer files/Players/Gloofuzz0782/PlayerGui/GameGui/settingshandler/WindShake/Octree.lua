-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.newsettings.settingshandler.WindShake.Octree
-- Decompile time: 10.36 ms

local v1
local OctreeNode = require(script.OctreeNode)
local OctreeRegionUtils = require(script.OctreeRegionUtils)
local u8 = {
    {0.25, 0.25, -0.25},
    {-0.25, 0.25, -0.25},
    {0.25, 0.25, 0.25},
    {-0.25, 0.25, 0.25},
    {0.25, -0.25, -0.25},
    {-0.25, -0.25, -0.25},
    {0.25, -0.25, 0.25},
    {-0.25, -0.25, 0.25},
}
local u41 = {ClassName = "Octree"}
u41.__index = u41
local new = OctreeNode.new
local GetNeighborsWithinRadius = OctreeRegionUtils.GetNeighborsWithinRadius

function u41.new() -- Line: 23; upvalues: u41 (val)
    return (setmetatable(
        {MaxDepth = 4, MaxRegionSize = table.create(3, 256), RegionHashMap = {}},
        u41
    ))
end

function u41.ClearNodes(a1) -- Line: 31
    a1.MaxDepth = 4
    a1.MaxRegionSize = table.create(3, 256)

    table.clear(a1.RegionHashMap)
end

function u41.GetAllNodes(a1) -- Line: 37
    local v1 = {}
    local v2 = 0
    local _next = next
    local v3 = nil

    for k, v in _next, a1.RegionHashMap, v3 do
        for i, i2 in ipairs(v) do
            for k2 in next, i2.Nodes do
                v2 = v2 + 1
                v1[v2] = k2
            end
        end
    end

    return v1
end

function u41.CreateNode(a1, a2, a3) -- Line: 53; upvalues: new (val); types: a1: table, a2: vector
    if typeof(a2) ~= "Vector3" then
        error("Bad position value")
    end

    if not a3 then
        error("Bad object value.")
    end

    local v1 = new(a1, a3)
    v1:SetPosition(a2)

    return v1
end

function u41.RadiusSearch(a1, a2, a3)
    -- Line: 67
    -- upvalues: GetNeighborsWithinRadius (val)
    -- types: a1: table, a2: vector, a3: number
    local Position, v1, v2, v3, v4, v5, v6, v7, v8

    if typeof(a2) ~= "Vector3" then
        error("Bad position value")
    end

    if type(a3) ~= "number" then
        error("Bad radius value")
    end

    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    local v9 = {}
    local v10 = {}
    local v11 = 0
    local v12 = 0
    local v13 = a3 + 0.8660254037844386 * a1.MaxRegionSize[1]
    local v14 = v13 * v13 + 1e-09
    local _next = next
    local v15 = nil

    for k, v in _next, a1.RegionHashMap, v15 do
        for i, i2 in ipairs(v) do
            Position = i2.Position
            v1 = Position[1]
            v2 = Position[2]
            v3 = Position[3]
            v4 = X - v1
            v5 = Y - v2
            v6 = Z - v3
            v7 = v4 * v4 + v5 * v5

            if v7 + v6 * v6 <= v14 then
                v7, v8 = GetNeighborsWithinRadius(i2, v16, X, Y, Z, v9, v10, v17.MaxDepth, v11, v12)
                v11 = v7
                v12 = v8
            end
        end
    end

    return v9, v10
end

local function NearestNeighborSort(a1, a2) -- Line: 104
    return a1.Distance2 < a2.Distance2
end

function u41.KNearestNeighborsSearch(a1, a2, a3, a4)
    -- Line: 108
    -- upvalues: GetNeighborsWithinRadius (val), NearestNeighborSort (val)
    -- types: a1: table, a2: vector, a3: number, a4: number
    local Position, v1, v2, v3, v4, v5, v6, v7, v8, v9

    if typeof(a2) ~= "Vector3" then
        error("Bad position value")
    end

    if type(a4) ~= "number" then
        error("Bad radius value")
    end

    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    local v10 = {}
    local v11 = {}
    local v12 = 0
    local v13 = 0
    local v14 = a4 + 0.8660254037844386 * a1.MaxRegionSize[1]
    local v15 = v14 * v14 + 1e-09
    local _next = next
    local v16 = nil

    for k, v in _next, a1.RegionHashMap, v16 do
        for i, i2 in ipairs(v) do
            Position = i2.Position
            v1 = Position[1]
            v2 = Position[2]
            v3 = Position[3]
            v4 = X - v1
            v5 = Y - v2
            v6 = Z - v3
            v7 = v4 * v4 + v5 * v5

            if v7 + v6 * v6 <= v15 then
                v7, v8 = GetNeighborsWithinRadius(i2, v17, X, Y, Z, v10, v11, v18.MaxDepth, v12, v13)
                v12 = v7
                v13 = v8
            end
        end
    end

    v15 = table.create(v13)

    for i3, j in ipairs(v11) do
        v15[i3] = {Distance2 = j, Index = i3}
    end

    table.sort(v15, NearestNeighborSort)

    v12 = math.min(v13, v19)
    v13 = table.create(v12)
    v11 = table.create(v12)

    for k2 = 1, v12 do
        v9 = v15[k2]
        v11[k2] = v9.Distance2
        v13[k2] = v10[v9.Index]
    end

    return v13, v11
end

local function GetOrCreateRegion(a1, a2, a3, a4) -- Line: 165; types: a2: number, a3: number, a4: number
    local Position
    local RegionHashMap = a1.RegionHashMap
    local MaxRegionSize = a1.MaxRegionSize
    local v1 = MaxRegionSize[1]
    local v2 = MaxRegionSize[2]
    local v3 = MaxRegionSize[3]
    local v4 = math.floor(a2 / v1 + 0.5)
    local v5 = math.floor(a3 / v2 + 0.5)
    local v6 = math.floor(a4 / v3 + 0.5)
    local v7 = v4 * 73856093 + v5 * 19351301 + v6 * 83492791
    local v8 = RegionHashMap[v7]

    if not v8 then
        RegionHashMap[v7] = {}
    end

    local v9 = v1 * v4
    local v10 = v2 * v5
    local v11 = v3 * v6

    for i, v in ipairs(v8) do
        Position = v.Position

        if Position[1] == v9 and Position[2] == v10 and Position[3] == v11 then
            return v
        end
    end

    local v12 = v1 / 2
    local v13 = v2 / 2
    local v14 = v3 / 2
    v14 = {
        Depth = 1,
        NodeCount = 0,
        LowerBounds = {v9 - v12, v10 - v13, v11 - v14},
        Nodes = {},
        Position = {v9, v10, v11},
        Size = {v1, v2, v3},
        SubRegions = {},
        UpperBounds = {v9 + v12, v10 + v13, v11 + v14},
    }

    table.insert(v8, v14)

    return v14
end

function u41.GetOrCreateLowestSubRegion(a1, a2, a3, a4)
    -- Line: 210
    -- upvalues: GetOrCreateRegion (val), u8 (val)
    -- types: a1: table, a2: number, a3: number, a4: number
    local Position, Size, SubRegions, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18
    local v19 = GetOrCreateRegion(a1, a2, a3, a4)
    local v20 = v19

    for i = v19.Depth, a1.MaxDepth do
        Position = v20.Position
        v1 = if not (Position[1] < a2) then 2 else 1

        if v9 <= Position[2] then
            v1 = v1 + 4
        end

        if Position[3] <= v18 then
            v1 = v1 + 2
        end

        SubRegions = v20.SubRegions
        v2 = SubRegions[v1]

        if not v2 then
            Size = v20.Size
            v4 = u8[v1]
            v5 = Size[1]
            v6 = Size[2]
            v7 = Size[3]
            v3 = Position[1] + v4[1] * v5
            v8 = Position[2] + v4[2] * v6
            v10 = Position[3] + v4[3] * v7
            v11 = v5 / 2
            v12 = v6 / 2
            v13 = v7 / 2
            v14 = v11 / 2
            v15 = v12 / 2
            v16 = v13 / 2
            v7 = {v3 - v14, v8 - v15, v10 - v16}
            v5 = {v11, v12, v13}
            v13 = {v3 + v14, v8 + v15, v10 + v16}
            v17 = {NodeCount = 0, Depth = v20 and v20.Depth + 1 or 1, LowerBounds = v7}
            v17.Nodes = {}
            v17.Parent = v20
            v17.ParentIndex = v1
            v17.Position = {v3, v8, v10}
            v17.Size = v5
            v17.SubRegions = {}
            v17.UpperBounds = v13
            SubRegions[v1] = v17
        end

        v20 = v2
    end

    return v20
end

return u41