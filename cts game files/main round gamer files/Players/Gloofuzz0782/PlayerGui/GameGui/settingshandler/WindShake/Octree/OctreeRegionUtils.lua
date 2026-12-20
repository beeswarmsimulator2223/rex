-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.newsettings.settingshandler.WindShake.Octree.OctreeRegionUtils
-- Decompile time: 3.82 ms

local GetNeighborsWithinRadius
local v1 = {}

function GetNeighborsWithinRadius(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 16
    -- upvalues: GetNeighborsWithinRadius (val)
    local Position, PositionX, PositionY, PositionZ, v1, v2, v3, v4, v5, v6, v7

    if not a8 then
        error("Missing MaxDepth.")
    end

    local v8 = a2 + 0.8660254037844386 * (a1.Size[1] / 2)
    local v9 = v8 * v8 + 1e-06
    v8 = a2 * a2
    local _next = next
    local SubRegions = a1.SubRegions
    local v10 = nil
    local v11, v12, v13, v14, v15, v16, v17, v18, v19 = a9, a10, a3, a4, a5, a8, a6, a7, a2

    for k, v in _next, SubRegions, v10 do
        Position = v.Position
        v2 = Position[1]
        v3 = Position[2]
        v4 = Position[3]
        v1 = v13 - v2
        v2 = v14 - v3
        v3 = v15 - v4
        v5 = v1 * v1 + v2 * v2

        if v5 + v3 * v3 <= v9 then
            if v.Depth ~= v16 then
                v5, v6 = GetNeighborsWithinRadius(v, v19, v13, v14, v15, v17, v18, v16, v11, v12)
                v11 = v5
                v12 = v6
            else
                for k2 in next, v.Nodes do
                    PositionX = k2.PositionX
                    PositionY = k2.PositionY
                    PositionZ = k2.PositionZ
                    v7 = PositionX - v13
                    v3 = PositionY - v14
                    v2 = PositionZ - v15
                    v1 = v7 * v7 + v3 * v3 + v2 * v2

                    if v1 <= v8 then
                        v11 = v11 + 1
                        v12 = v12 + 1
                        v17[v11] = k2.Object
                        v18[v12] = v1
                    end
                end
            end
        end
    end

    return v11, v12
end

v1.GetNeighborsWithinRadius = GetNeighborsWithinRadius

return v1