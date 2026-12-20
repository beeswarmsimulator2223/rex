-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.newsettings.settingshandler.WindShake.Octree.OctreeNode
-- Decompile time: 5.48 ms

local u0 = {ClassName = "OctreeNode"}
u0.__index = u0

function u0.new(a1, a2) -- Line: 4; upvalues: u0 (val)
    return (setmetatable(
        {Octree = a1 or error("No octree"), Object = a2 or error("No object")},
        u0
    ))
end

function u0:KNearestNeighborsSearch(a2, a3) -- Line: 17; types: self: table, a2: number, a3: number
    return self.Octree:KNearestNeighborsSearch(self.Position, a2, a3)
end

function u0.GetObject(a1) -- Line: 21
    warn("OctreeNode:GetObject is deprecated.")
    return a1.Object
end

function u0:RadiusSearch(a2) -- Line: 26; types: self: table, a2: number
    return self.Octree:RadiusSearch(self.Position, a2)
end

function u0.GetPosition(a1) -- Line: 30
    warn("OctreeNode:GetPosition is deprecated.")
    return a1.Position
end

function u0.GetRawPosition(a1) -- Line: 35
    return a1.PositionX, a1.PositionY, a1.PositionZ
end

function u0.SetPosition(a1, a2) -- Line: 39; types: a1: table, a2: vector
    local v1

    if a1.Position == a2 then
        return
    end

    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    a1.PositionX = X
    a1.PositionY = Y
    a1.PositionZ = Z
    a1.Position = a2

    if a1.CurrentLowestRegion then
        local CurrentLowestRegion = a1.CurrentLowestRegion
        local LowerBounds = CurrentLowestRegion.LowerBounds
        local UpperBounds = CurrentLowestRegion.UpperBounds

        if LowerBounds[1] <= X
            and X <= UpperBounds[1]
            and LowerBounds[2] <= Y
            and Y <= UpperBounds[2]
            and LowerBounds[3] <= Z
            and Z <= UpperBounds[3] then
            return
        end
    end

    local OrCreateLowestSubRegion = a1.Octree:GetOrCreateLowestSubRegion(X, Y, Z)

    if not a1.CurrentLowestRegion then
        local Nodes_3
        local Parent_4 = OrCreateLowestSubRegion
        v1 = a1

        while Parent_4 do
            Nodes_3 = Parent_4.Nodes

            if not Nodes_3[v1] then
                Nodes_3[v1] = v1
                Parent_4.NodeCount = Parent_4.NodeCount + 1
            end

            Parent_4 = Parent_4.Parent
        end
    else
        local NodeCount, Nodes, Nodes_2, Parent, ParentIndex, SubRegions, v2
        local CurrentLowestRegion_2 = a1.CurrentLowestRegion

        if CurrentLowestRegion_2.Depth ~= OrCreateLowestSubRegion.Depth then
            error("fromLowest.Depth ~= toLowest.Depth")
        end

        if CurrentLowestRegion_2 == OrCreateLowestSubRegion then
            error("fromLowest == toLowest")
        end

        local Parent_2 = CurrentLowestRegion_2
        local Parent_3 = OrCreateLowestSubRegion
        v1 = a1

        while Parent_2 ~= Parent_3 do
            Nodes = Parent_2.Nodes

            if not Nodes[v1] then
                error("CurrentFrom.Nodes doesn't have a node here.")
            end

            NodeCount = Parent_2.NodeCount

            if NodeCount <= 0 then
                error("NodeCount is <= 0.")
            end

            v2 = NodeCount - 1
            Nodes[v1] = nil
            Parent_2.NodeCount = v2
            ParentIndex = Parent_2.ParentIndex

            if v2 <= 0 and ParentIndex then
                Parent = Parent_2.Parent

                if not Parent then
                    error("CurrentFrom.Parent doesn't exist.")
                end

                SubRegions = Parent.SubRegions

                if SubRegions[ParentIndex] ~= Parent_2 then
                    error("Failed equality check.")
                end

                SubRegions[ParentIndex] = nil
            end

            Nodes_2 = Parent_3.Nodes

            if Nodes_2[v1] then
                error("CurrentTo.Nodes already has a node here.")
            end

            Nodes_2[v1] = v1
            Parent_3.NodeCount = Parent_3.NodeCount + 1
            Parent_2 = Parent_2.Parent
            Parent_3 = Parent_3.Parent
        end
    end

    v1.CurrentLowestRegion = OrCreateLowestSubRegion
end

function u0.Destroy(a1) -- Line: 133
    local CurrentLowestRegion = a1.CurrentLowestRegion

    if CurrentLowestRegion then
        local NodeCount, Nodes, Parent, ParentIndex, SubRegions, v1
        local v2 = CurrentLowestRegion
        local v3 = a1

        while v2 do
            Nodes = v2.Nodes

            if not Nodes[v3] then
                error("CurrentFrom.Nodes doesn't have a node here.")
            end

            NodeCount = v2.NodeCount

            if NodeCount <= 0 then
                error("NodeCount is <= 0.")
            end

            v1 = NodeCount - 1
            Nodes[v3] = nil
            v2.NodeCount = v1
            Parent = v2.Parent
            ParentIndex = v2.ParentIndex

            if v1 <= 0 and ParentIndex then
                if not Parent then
                    error("Current.Parent doesn't exist.")
                end

                SubRegions = Parent.SubRegions

                if SubRegions[ParentIndex] ~= v2 then
                    error("Failed equality check.")
                end

                SubRegions[ParentIndex] = nil
            end

            v2 = Parent
        end
    end
end

return u0