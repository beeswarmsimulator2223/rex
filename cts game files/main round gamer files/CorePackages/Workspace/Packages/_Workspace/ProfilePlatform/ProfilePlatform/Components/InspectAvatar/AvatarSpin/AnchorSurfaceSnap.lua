-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.AnchorSurfaceSnap
-- Decompile time: 8.51 ms

require(script.Parent.ItemAnchors)

local u5 = {}

local function perpendicularAxes(a1) -- Line: 21; types: a1: vector
    local Unit = a1:Cross(if not ((math.abs(a1.Y)) < 0.9) then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)).Unit
    return Unit, a1:Cross(Unit).Unit
end

local function medoid(a1) -- Line: 28; types: a1: table
    local v1
    local v2 = a1[1]
    local v3 = (1 / 0)
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = 0

        for k, n in a1 do
            v1 = v1 + (j - n).Magnitude
        end

        if v1 < v3 then
            v2 = j
            v3 = v1
        end
    end

    return v2
end

local function isSnappable(a1) -- Line: 44
    local part = a1.part
    return part:IsDescendantOf(a1.target) and part:FindFirstChildWhichIsA("SpecialMesh") == nil
end

function u5.snapAnchor(a1, a2, a3, a4)
    -- Line: 49
    -- upvalues: medoid (val)
    -- types: a1: userdata, a3: userdata, a4: vector
    local v1, v2, v3
    local part = a2.part

    if not part:IsDescendantOf(a2.target) or not (part:FindFirstChildWhichIsA("SpecialMesh") == nil) then
        return a2
    end

    local part_2 = a2.part
    local v4 = part_2.CFrame:PointToWorldSpace(a2.offset)
    local normal = a2.normal
    local v5 = if not normal then a4 - v4 else a3:VectorToWorldSpace(normal)

    if v5.Magnitude < 1e-06 then
        return a2
    end

    local Unit = v5.Unit
    local Unit_2 = Unit:Cross(if not ((math.abs(Unit.Y)) < 0.9) then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)).Unit
    local v6 = Unit:Cross(Unit_2).Unit
    local v7 = part_2.Size.Magnitude / 2
    local v8 = RaycastParams.new()
    v8.FilterType = Enum.RaycastFilterType.Include
    v8.FilterDescendantsInstances = {a2.target}
    local v9 = {}
    local v10, v11 = a1, a2

    for i = 0, 6 do
        for j = 0, 6 do
            v1 = (i / 6 * 2 - 1) * v7
            v2 = (j / 6 * 2 - 1) * v7
            v3 = v10:Raycast(v4 + Unit * (v7 * 2) + Unit_2 * v1 + v6 * v2, -Unit * (v7 * 4), v8)

            if v3 then
                table.insert(v9, v3.Position)
            end
        end
    end

    if #v9 == 0 then
        return v11
    end

    local v12 = table.clone(v11)
    v12.offset = part_2.CFrame:PointToObjectSpace((medoid(v9)) + Unit * 0.02)

    return v12
end

function u5.snap(a1, a2, a3, a4)
    -- Line: 94
    -- upvalues: u5 (val)
    -- types: a1: userdata, a2: table, a3: userdata, a4: vector
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a2, v3, v4 do
        v1 = {}

        for k, n in j.anchors do
            table.insert(v1, (u5.snapAnchor(v5, n, v6, v7)))
        end

        table.insert(
            v2,
            {itemId = j.itemId, anchors = v1}
        )
    end

    return v2
end

return u5