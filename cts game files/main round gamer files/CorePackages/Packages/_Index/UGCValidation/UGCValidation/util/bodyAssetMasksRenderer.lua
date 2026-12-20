-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.bodyAssetMasksRenderer
-- Decompile time: 12.97 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local tryYield = require(Parent.util.tryYield)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getAssetMeshesValidationSpaceTransforms = require(Parent.util.AssetCalculator).getAssetMeshesValidationSpaceTransforms
local AssetService = game:GetService("AssetService")
local getFIntUGCValidationBodyAssetMaskHeightPixels = require(Parent.flags.getFIntUGCValidationBodyAssetMaskHeightPixels)
local getFFlagUGCValidateTinyTrianglesIntersectFix = require(Parent.flags.getFFlagUGCValidateTinyTrianglesIntersectFix)
local u33 = {}
u33.__index = u33
u33.viewIds = {
    Front = "Front",
    Back = "Back",
    Left = "Left",
    Right = "Right",
    Top = "Top",
    Bottom = "Bottom",
}

if getFFlagUGCValidateTinyTrianglesIntersectFix() then
    u33.opposingViewIds = {
        Front = u33.viewIds.Back,
        Back = u33.viewIds.Front,
        Left = u33.viewIds.Right,
        Right = u33.viewIds.Left,
        Top = u33.viewIds.Bottom,
        Bottom = u33.viewIds.Top,
    }
end

local v1 = {}
v1[u33.viewIds.Front] = (Vector3.new(0, 0, 1))
v1[u33.viewIds.Back] = (Vector3.new(0, 0, -1))
v1[u33.viewIds.Left] = (Vector3.new(-1, 0, 0))
v1[u33.viewIds.Right] = (Vector3.new(1, 0, 0))
v1[u33.viewIds.Top] = (Vector3.new(0, -1, 0))
v1[u33.viewIds.Bottom] = (Vector3.new(0, 1, 0))
u33.viewDirections = v1
u33.views = nil

function u33.getViewToWorldTransforms() -- Line: 73; upvalues: u33 (val)
    if not u33.views then
        local v1, v2, v3
        u33.views = {}
        local v4 = nil
        local v5 = nil

        for i, j in u33.viewIds, v4, v5 do
            v1 = u33.viewDirections[j]
            v2 = Vector3.new(0, 1, 0)

            if 0.99 < (math.abs((v1:Dot(v2)))) then
                v2 = u33.viewDirections[u33.viewIds.Front]
            end

            v3 = CFrame.lookAlong(Vector3.new(0, 0, 0), v1, v2)
            u33.views[j] = v3
        end
    end

    return u33.views
end

function u33.getViewSpacePositionFromNormalized(a1, a2) -- Line: 92; types: a1: userdata, a2: table
    local v1 = (a1 - Vector2.new(0.5, 0.5)) * Vector2.new(2, -2)
    local v2 = (a2.max - a2.min) / 2

    return a2.min + v2 + v2 * Vector3.new(v1.X, v1.Y, 0)
end

local function populateViewsToRender(a1) -- Line: 104; upvalues: u33 (val); types: a1: table?
    local v1 = u33.getViewToWorldTransforms()
    local v2 = {}

    if not a1 then
        return v1
    end

    for i, j in a1 do
        if j and v1[i] then
            v2[i] = v1[i]
        end
    end

    return v2
end

local function addTransformedTriangle(a1, a2, a3, a4)
    -- Line: 120
    -- types: a1: userdata, a2: number, a3: table, a4: table
    local FaceVertices = a1:GetFaceVertices(a2)
    local v1 = {}

    for i = 1, 3 do
        table.insert(v1, a3.CFrame * ((a1:GetPosition(FaceVertices[i])) * a3.scale))
    end

    table.insert(a4, v1)
end

local function pushTransformedMesh(a1, a2, a3, a4)
    -- Line: 139
    -- upvalues: addTransformedTriangle (val), tryYield (val)
    -- types: a1: userdata, a2: table, a4: table
    for i, j in (a1:GetFaces()) do
        addTransformedTriangle(a1, j, a2, a4)
        tryYield(a3)
    end
end

local function getViewSpaceMesh(a1, a2) -- Line: 152; types: a1: table, a2: Vector2
    local v1, v2
    local v3 = a2:Inverse()
    local v4 = {min = Vector3.new((1 / 0), (1 / 0), (1 / 0)), max = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))}
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a1, v6, v7 do
        v1 = {}

        for k, n in j do
            v2 = v3 * n
            table.insert(v1, v3 * n)

            v4.min = v4.min:Min(v2)
            v4.max = v4.max:Max(v2)
        end

        table.insert(v5, v1)
    end

    return v5, v4
end

local function getNormalizedCoordinates(a1, a2, a3) -- Line: 179; types: a1: table, a2: vector, a3: vector
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (j - a2) / a3)
    end

    return v1
end

local function getIsNormalizedTriangleVisible(a1) -- Line: 193; types: a1: table
    return 0.001 < (a1[2] - a1[1]):Cross(a1[3] - a1[1]).Z
end

local function normalizedSpaceToScreenSpace(a1, a2) -- Line: 204; types: a1: vector, a2: userdata
    return ((Vector2.new(a1.X, a1.Y)) * Vector2.new(0.5, -0.5)
        + Vector2.new(0.5, 0.5))
        * (a2 - Vector2.new(1, 1))
end

local function rasterMesh(a1, a2, a3, a4)
    -- Line: 211
    -- upvalues: AssetService (val), normalizedSpaceToScreenSpace (val), tryYield (val)
    -- types: a1: table, a2: table, a3: number
    local v1, v2
    local v3 = a2.max - a2.min
    local v4 = v3 / 2
    local v5 = a2.min + v4
    local v6 = Vector2.new(v3.X / v3.Y * a3, a3)
    v6 = (v6 * math.min(1024 / (math.max(v6.X, v6.Y)), 1) + Vector2.new(0.5)):Floor()
    local v7 = AssetService:CreateEditableImage({Size = v6})
    local v8 = nil
    local v9 = nil

    for i, j in a1, v8, v9 do
        v1 = {}

        for k, n in j do
            table.insert(v1, (n - v5) / v4)
        end

        v2 = 0.001 < (v1[2] - v1[1]):Cross(v1[3] - v1[1]).Z

        if v2 then
            v2 = {}

            for m, i5 in v1 do
                table.insert(v2, (normalizedSpaceToScreenSpace(i5, v6)))
            end

            v7:DrawTriangle(v2[1], v2[2], v2[3], Color3.new(1, 1, 1), 0)
            tryYield(v10)
        end
    end

    return v7
end

local function createBodyAssetMasks(a1, a2, a3)
    -- Line: 250
    -- upvalues: getAssetMeshesValidationSpaceTransforms (val), getEditableMeshFromContext (val)
    -- upvalues: pushTransformedMesh (val), getViewSpaceMesh (val), getFIntUGCValidationBodyAssetMaskHeightPixels (val)
    -- upvalues: rasterMesh (val)
    -- types: a1: userdata, a2: table
    local v1, v2, v3, v4
    local assetTypeEnum = a3.assetTypeEnum
    local v5 = {}

    if not a1:IsA("MeshPart") then
        for i, j in a1:GetChildren() do
            if j:IsA("MeshPart") then
                table.insert(v5, j)
            end
        end
    elseif a3.assetTypeEnum ~= Enum.AssetType.DynamicHead then
        for k, n in a1:GetChildren() do
            if n:IsA("MeshPart") then
                table.insert(v5, n)
            end
        end
    else
        table.insert(v5, a1)
    end

    local v6 = getAssetMeshesValidationSpaceTransforms(a1, a3)
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for m, i5 in v5, v8, v9 do
        v1, v2 = getEditableMeshFromContext(i5, "MeshId", a3)

        if not v1 then
            v3 = string.format("Failed to load mesh for MeshPart '%s'. Make sure mesh exists and try again.", i5.Name)

            if not a3.isServer then
                return false, {v3}
            else
                error(v3)
            end
        end

        v2:Triangulate()
        pushTransformedMesh(v2, v6[i5.Name], a3, v7)
    end

    if #v7 == 0 then
        return false, {string.format("Mesh for %s has no triangles.", assetTypeEnum.Name)}
    end

    local v10 = {}

    for i6, i7 in a2 do
        v2, v3 = getViewSpaceMesh(v7, i7)
        v4 = rasterMesh(v2, v3, getFIntUGCValidationBodyAssetMaskHeightPixels(), a3)
        v10[i6] = {viewId = i6, mask = v4, view = i7, viewSpaceBounds = v3}
    end

    return true, v10
end

function u33.new(a1, a2, a3)
    -- Line: 312
    -- upvalues: u33 (val), populateViewsToRender (val), createBodyAssetMasks (val)
    -- types: a1: userdata, a2: table?
    local v1 = setmetatable(
        {},
        u33
    )
    local v2, v3 = createBodyAssetMasks(a1, populateViewsToRender(a2), a3)

    if not v2 then
        return false, v3
    end

    v1.bodyAssetMasks = v3

    return true, v1
end

function u33.destroyBodyAssetMasks(a1) -- Line: 327
    for i, j in a1.bodyAssetMasks do
        if j.mask then
            j.mask:Destroy()

            j.mask = nil
        end
    end
end

return u33