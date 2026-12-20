-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.AssetOpacityValid.AssetOpacityValid
-- Decompile time: 13.30 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local AssetCalculator = require(Parent.util.AssetCalculator)
local RasterUtil = require(Parent.util.RasterUtil)
local TransparencyUtil = require(Parent.util.TransparencyUtil)
local tryYield = require(Parent.util.tryYield)
local ConstantsTransparencyValidation = require(Parent.ConstantsTransparencyValidation)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
}

local function getViews() -- Line: 27; upvalues: ConstantsTransparencyValidation (val)
    return {
        {
            axis1 = Vector3.new(1, 0, 0),
            axis2 = Vector3.new(0, 1, 0),
            normal = Vector3.new(0, 0, 1),
            viewId = ConstantsTransparencyValidation.CAMERA_ANGLES.Front,
        },
        {
            axis1 = Vector3.new(1, 0, 0),
            axis2 = Vector3.new(0, 1, 0),
            normal = Vector3.new(0, 0, -1),
            viewId = ConstantsTransparencyValidation.CAMERA_ANGLES.Back,
        },
        {
            axis1 = Vector3.new(0, 0, 1),
            axis2 = Vector3.new(0, 1, 0),
            normal = Vector3.new(-1, 0, 0),
            viewId = ConstantsTransparencyValidation.CAMERA_ANGLES.Left,
        },
        {
            axis1 = Vector3.new(0, 0, 1),
            axis2 = Vector3.new(0, 1, 0),
            normal = Vector3.new(1, 0, 0),
            viewId = ConstantsTransparencyValidation.CAMERA_ANGLES.Right,
        },
        {
            axis1 = Vector3.new(1, 0, 0),
            axis2 = Vector3.new(0, 0, 1),
            normal = Vector3.new(0, -1, 0),
            viewId = ConstantsTransparencyValidation.CAMERA_ANGLES.Top,
        },
        {
            axis1 = Vector3.new(1, 0, 0),
            axis2 = Vector3.new(0, 0, 1),
            normal = Vector3.new(0, 1, 0),
            viewId = ConstantsTransparencyValidation.CAMERA_ANGLES.Bottom,
        },
    }
end

local function getAspectRatio(a1, a2)
    -- Line: 68
    -- upvalues: ConstantsTransparencyValidation (val)
    -- types: a1: vector, a2: string
    if a2 ~= ConstantsTransparencyValidation.CAMERA_ANGLES.Front
        and a2 ~= ConstantsTransparencyValidation.CAMERA_ANGLES.Back then
        if a2 ~= ConstantsTransparencyValidation.CAMERA_ANGLES.Left
            and a2 ~= ConstantsTransparencyValidation.CAMERA_ANGLES.Right then
            return a1.X / a1.Z
        end

        return a1.Z / a1.Y
    end

    return a1.X / a1.Y
end

local function getScaleFactor(a1, a2)
    -- Line: 84
    -- upvalues: ConstantsTransparencyValidation (val)
    -- types: a1: vector, a2: string
    local ASSET_TRANSPARENCY_RASTER_SIZE, ASSET_TRANSPARENCY_RASTER_SIZE_2
    local v1 = if a2 == ConstantsTransparencyValidation.CAMERA_ANGLES.Front then
        a1.X / a1.Y
    else
        if a2 ~= ConstantsTransparencyValidation.CAMERA_ANGLES.Back then
            if a2 == ConstantsTransparencyValidation.CAMERA_ANGLES.Left then
                a1.Z / a1.Y
            else
                if a2 ~= ConstantsTransparencyValidation.CAMERA_ANGLES.Right then
                    a1.X / a1.Z
                else
                    a1.Z / a1.Y
        else
            a1.X / a1.Y

    if v1 > 1 then
        ASSET_TRANSPARENCY_RASTER_SIZE_2 = ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE
            / v1
        ASSET_TRANSPARENCY_RASTER_SIZE = ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE
    else
        ASSET_TRANSPARENCY_RASTER_SIZE = if not (v1 < 1) then
            ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE
        else
            ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE * v1
        ASSET_TRANSPARENCY_RASTER_SIZE_2 = ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE
    end

    local v2 = Vector2.new(ASSET_TRANSPARENCY_RASTER_SIZE / ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE, ASSET_TRANSPARENCY_RASTER_SIZE_2 / ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE)
    local v3 = math.max(v2.X, v2.Y)

    if v3 > 1 then
        return v2 / v3
    end

    return v2
end

local function addTransformedTriangle(a1, a2, a3, a4, a5)
    -- Line: 111
    -- upvalues: TransparencyUtil (val)
    -- types: a4: Vector2, a5: vector
    local v1 = {orderedVerts = {}}
    local FaceVertices = a1:GetFaceVertices(a3)
    local v2, v3, v4, v5 = TransparencyUtil.transformTriangleToWorld(a1:GetPosition(FaceVertices[1]), a1:GetPosition(FaceVertices[2]), a1:GetPosition(FaceVertices[3]), a4, a5)

    table.insert(v1.orderedVerts, v2)
    table.insert(v1.orderedVerts, v3)
    table.insert(v1.orderedVerts, v4)

    v1.normal = v5
    table.insert(a2, v1)

    return v1
end

local function updateMinMaxBounds(a1, a2) -- Line: 134
    local X = a1.min.X
    local X_2 = a1.max.X
    local Y = a1.min.Y
    local Y_2 = a1.max.Y
    local Z = a1.min.Z
    local Z_2 = a1.max.Z
    local v1 = a2.orderedVerts[1]
    local v2 = a2.orderedVerts[2]
    local v3 = a2.orderedVerts[3]
    local v4 = math.min(v1.X, v2.X, v3.X, X)
    local v5 = math.max(v1.X, v2.X, v3.X, X_2)
    local v6 = math.min(v1.Y, v2.Y, v3.Y, Y)
    local v7 = math.max(v1.Y, v2.Y, v3.Y, Y_2)
    local v8 = math.min(v1.Z, v2.Z, v3.Z, Z)
    local v9 = math.max(v1.Z, v2.Z, v3.Z, Z_2)
    a1.min = Vector3.new(v4, v6, v8)
    a1.max = Vector3.new(v5, v7, v9)
end

local function getOpacity(a1) -- Line: 157
    local v1, v2, v3, v4, v5
    local v6 = a1:ReadPixelsBuffer(Vector2.new(0, 0), a1.Size)
    local v7 = 0
    local v8 = 0
    local v9 = buffer.len(v6) - 1

    for i = 0, v9, 4 do
        v3 = buffer.readu8(v6, i)
        v1 = i + 1
        v4 = buffer.readu8(v6, v1)
        v2 = i + 2
        v5 = buffer.readu8(v6, v2)

        if v3 == 0 and v4 == 0 and v5 == 0 then
            v8 = v8 + 1
        end

        v7 = v7 + 1
    end

    if v7 == 0 then
        return false, 0
    end

    return true, 1 - v8 / v7
end

local u51 = {
    [Enum.AssetType.LeftArm] = true,
    [Enum.AssetType.RightArm] = true,
    [Enum.AssetType.LeftLeg] = true,
    [Enum.AssetType.RightLeg] = true,
}

function v1.run(a1, a2)
    -- Line: 187
    -- upvalues: ValidationEnums (val), ErrorSourceStrings (val), AssetCalculator (val), u51 (val)
    -- upvalues: addTransformedTriangle (val), updateMinMaxBounds (val), tryYield (val), getViews (val)
    -- upvalues: ConstantsTransparencyValidation (val), getScaleFactor (val), RasterUtil (val), getOpacity (val)
    local editable, v1, v2, v3, v4, v5, v6, v7, v8
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local renderMeshesData = a2.renderMeshesData
    local v9 = {
        shouldYield = a2.consumerConfig.validationEnv ~= ValidationEnums.ValidationEnv.Backend,
        lastTickSeconds = tick(),
    }
    local v10 = {}

    if not rootInstance:IsA("MeshPart") then
        for i, j in rootInstance:GetChildren() do
            if j:IsA("MeshPart") then
                table.insert(v10, j)
            end
        end
    elseif assetType ~= Enum.AssetType.DynamicHead then
        for k, n in rootInstance:GetChildren() do
            if n:IsA("MeshPart") then
                table.insert(v10, n)
            end
        end
    else
        table.insert(v10, rootInstance)
    end

    local v11 = {}

    for m, i5 in v10 do
        if i5.Transparency ~= 0 then
            table.insert(v11, i5.Name)
        end
    end

    if #v11 > 0 then
        for i14, i15 in v11 do
            a1:fail(
                ErrorSourceStrings.Keys.AssetOpacity_NonZeroTransparency,
                {PartName = i15}
            )
        end

        return
    end

    local v12 = AssetCalculator.calculateAllTransformsForAsset(assetType, rootInstance)

    if u51[assetType] then
        for i6, i7 in (AssetCalculator.calculateStraightenedLimb(
            assetType,
            v12,
            function(a1) -- Line: 232; upvalues: rootInstance (val); types: a1: string
                return (rootInstance:FindFirstChild(a1))
            end
        )) do
            v12[i6] = i7
        end
    end

    local v13 = {}
    local v14 = {min = Vector3.new((1 / 0), (1 / 0), (1 / 0)), max = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))}
    local v15 = nil
    local v16 = nil
    local v17 = a1

    for i8, i9 in v10, v15, v16 do
        v1 = renderMeshesData[i9.Name]

        if not v1 then
            v17:fail(
                ErrorSourceStrings.Keys.AssetOpacity_MeshLoadFailed,
                {PartName = i9.Name}
            )
            return
        end

        editable = v1.editable
        editable:Triangulate()

        v3 = i9.Size / i9.MeshSize
        v4 = v12[i9.Name] or CFrame.new()

        for i10, i11 in (editable:GetFaces()) do
            updateMinMaxBounds(v14, (addTransformedTriangle(editable, v13, i11, v4, v3)))
            tryYield(v9)
        end
    end

    if (v14.max - v14.min).Magnitude == 0 then
        v17:fail(
            ErrorSourceStrings.Keys.AssetOpacity_ZeroSize,
            {AssetName = assetType.Name}
        )
        return
    end

    v15 = getViews()
    v16 = nil
    local v18 = nil

    for i12, i13 in v15, v16, v18 do
        if #v13 ~= 0 then
            v2 = v14.max - v14.min
            v3 = v14.min + v2 / 2
            v5 = RasterUtil.rasterMesh(v13, (Vector2.new(ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE, ConstantsTransparencyValidation.ASSET_TRANSPARENCY_RASTER_SIZE)) * getScaleFactor(v2, i13.viewId), i13, v3, v2, v9)
            v6 = ConstantsTransparencyValidation.ASSET_TRANSPARENCY_THRESHOLDS[assetType][i13.viewId]
            v7, v8 = getOpacity(v5)

            if v7 then
                if v8 < v6 then
                    v17:fail(
                        ErrorSourceStrings.Keys.AssetOpacity_BelowThreshold,
                        {
                            AssetName = assetType.Name,
                            ViewName = i13.viewId,
                            Opacity = string.format("%.2f", v8),
                            Threshold = string.format("%.2f", v6),
                        }
                    )
                end
            else
                v17:fail(
                    ErrorSourceStrings.Keys.AssetOpacity_Invisible,
                    {AssetName = assetType.Name}
                )
            end

            v5:Destroy()
        else
            v17:fail(
                ErrorSourceStrings.Keys.AssetOpacity_NoTriangles,
                {AssetName = assetType.Name}
            )
        end
    end
end

return v1