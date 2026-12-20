-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateAccurateBoundingBoxRasterMethod
-- Decompile time: 33.79 ms

local AssetService = game:GetService("AssetService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local bodyAssetMasksRenderer = require(Parent.util.bodyAssetMasksRenderer)
local nelderMead = require(Parent.util.nelderMead)
local SummedAreaTable = require(Parent.util.SummedAreaTable)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local AssetCalculator = require(Parent.util.AssetCalculator)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getMeshVerts = require(Parent.util.getMeshVerts)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)

require(Parent.util.Types)

local FloatVector = require(Parent.util.FloatVector)
local Extents = require(Parent.util.Extents)
local tryYield = require(Parent.util.tryYield)
local validateAccurateBoundingBoxFlags = require(Parent.flags.validateAccurateBoundingBoxFlags)
local getFFlagUGCValidateTinyTrianglesIntersectFix = require(Parent.flags.getFFlagUGCValidateTinyTrianglesIntersectFix)

local function getHeadNeckAttachmentMeshLocalPosition(a1)
    -- Line: 39
    -- upvalues: getAttachmentCFrameInPartSpace (val)
    -- types: a1: userdata
    local NeckRigAttachment = a1:FindFirstChild("NeckRigAttachment", true)

    if not NeckRigAttachment then
        return nil
    end

    return (getAttachmentCFrameInPartSpace(NeckRigAttachment)).Position
        / (a1.Size / a1.MeshSize)
end

local function projectMeshLocalPointToImageRow(a1, a2) -- Line: 53; types: a1: vector
    local v1 = a2.view:Inverse() * a1
    local viewSpaceBounds = a2.viewSpaceBounds
    local v2 = (viewSpaceBounds.max.Y + viewSpaceBounds.min.Y) / 2
    local v3 = (viewSpaceBounds.max.Y - viewSpaceBounds.min.Y) / 2
    local v4 = (v1.Y - v2) / v3
    local Size = a2.mask.Size

    return (v4 * -0.5 + 0.5) * (Size.Y - 1)
end

local function cloneMaskZeroedBelowRow(a1, a2)
    -- Line: 69
    -- upvalues: AssetService (val)
    -- types: a1: userdata, a2: number
    local v1
    local Size = a1.Size
    local X = Size.X
    local Y = Size.Y
    local v2 = a1:ReadPixelsBuffer(Vector2.zero, Size)
    local v3 = math.max(0, (math.min(Y, (math.floor(a2)) + 1)))

    if v3 < Y then
        v1 = v3 * X * 4
        local v4 = (Y - v3) * X * 4

        buffer.fill(v2, v1, 0, v4)
    end

    v1 = AssetService:CreateEditableImage({Size = Size})
    v1:WritePixelsBuffer(Vector2.zero, Size, v2)

    return v1
end

local function sampleAreaTable(a1, a2, a3, a4, a5) -- Line: 89
    local v1 = Vector2.new(a2, a4)
    local v2 = Vector2.new(a3, a5)
    local v3 = v1 * a1.size

    return (a1:GetAreaDensityContinuous(v3, v2 * a1.size - v3))
end

local function shrinkBounds(a1, a2, a3) -- Line: 101; upvalues: FloatVector (val); types: a2: function, a3: userdata
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11

    local function v12(a1) -- Line: 102; types: a1: number
        if a1 % 2 == 0 then
            return a1 - 1
        end

        return a1 + 1
    end

    for i = 1, 4 do
        v10 = if i % 2 ~= 0 then i + 1 else i - 1
        v9 = v1[v10]
        v11 = 1 / v8[if i >= 3 then "Y" else "X"]
        v3 = FloatVector.new(v1)
        v4 = v2(v1)
        v5 = v1[i]

        while true do
            if not (v11 <= math.abs(v5 - v9)) then
                break
            end

            v6 = (v5 + v9) / 2
            v3[i] = v6
            v7 = v2(v3)

            if not (v7 < v4) then
                v9 = v6
            else
                v3[i] = v6 + (v9 - v6) * 0.01

                if 0 < v2(v3) - v7 then
                    v9 = v5
                end

                v5 = v6
                v4 = v7
            end
        end

        v1[i] = v5
    end
end

local function createSimplex(a1, a2) -- Line: 146; upvalues: FloatVector (val); types: a2: number
    local v1 = {}
    table.insert(v1, a1)
    table.insert(v1, a1 + (FloatVector.new(a2, 0, 0, 0)))
    table.insert(v1, a1 + (FloatVector.new(0, a2, 0, 0)))
    table.insert(v1, a1 + (FloatVector.new(0, 0, a2, 0)))
    table.insert(v1, a1 + (FloatVector.new(0, 0, 0, a2)))

    return v1
end

local function calculateMinimumBoundsForView(a1, a2)
    -- Line: 156
    -- upvalues: FloatVector (val), createSimplex (val), SummedAreaTable (val), validateAccurateBoundingBoxFlags (val)
    -- upvalues: nelderMead (val), tryYield (val), shrinkBounds (val)
    local v1 = createSimplex(FloatVector.new(0, 1, 0, 1), 0.9)
    local mask = a1.mask
    local Size = mask.Size
    local u19 = SummedAreaTable.new(
        Size,
        function(a1) -- Line: 165
            if not (0 < a1.R) and not (0 < a1.G) and not (0 < a1.B) then
                return 0
            end

            return 1
        end
    )

    u19:BuildSummedAreaTable(mask)

    local AreaDensity = u19:GetAreaDensity(Vector2.zero, Size)

    if AreaDensity <= 0 then
        return false,
            {
                string.format("%s asset not visible from the %s, cannot determine quality of asset bounding box", a2.assetTypeEnum.Name, a1.viewId),
            }
    end

    local u40 = validateAccurateBoundingBoxFlags.targetPercentage()
    local u43 = validateAccurateBoundingBoxFlags.percentageWeight()

    local function v2(a1) -- Line: 189; upvalues: u19 (val), AreaDensity (val), u40 (val), u43 (val)
        local v1, v2
        assert(a1:getSize() == 4)

        local v3 = 0

        if a1[1] <= a1[2] and a1[3] <= a1[4] then
            local v4 = a1[1]
            v1 = a1[2]
            v2 = a1[3]
            local v5 = a1[4]
            local v6 = Vector2.new(v4, v2)
            local v7 = Vector2.new(v1, v5)
            local v8 = v6 * u19.size
            v3 = u19:GetAreaDensityContinuous(v8, v7 * u19.size - v8)
        end

        v1 = math.abs(v3 / AreaDensity * 100 - u40) * u43
        v2 = Vector2.new(a1[2] - a1[1], a1[4] - a1[3])

        return v1 + (v2.X + v2.Y)
    end

    local u47 = validateAccurateBoundingBoxFlags.maxIterations()
    local u58 = (Vector2.new(1 / Size.X, 1 / Size.Y)).Magnitude
        * (validateAccurateBoundingBoxFlags.convergedLength())
    local v3 = nelderMead.new(
        v1,
        v2,
        function(a1, a2_2)
            -- Line: 209
            -- upvalues: u47 (val), nelderMead (upval), u58 (val), tryYield (upval), a2 (val)
            -- types: a1: table, a2_2: number
            if u47 <= a2_2 or (nelderMead.calculateMaxLengthBetweenVertices(a1)) <= u58 then
                return true
            end

            tryYield(a2)

            return false
        end
    )

    v3:evaluate()

    local v4 = v3.simplex[1]
    shrinkBounds(v4, v2, Size)

    v4 = FloatVector.new(math.clamp(v4[1], 0, 1), math.clamp(v4[2], 0, 1), math.clamp(v4[3], 0, 1), (math.clamp(v4[4], 0, 1)))

    return true, v4
end

local function transformIsAlignedWithAxis(a1, a2) -- Line: 242; types: a1: Vector2, a2: vector
    if a2:FuzzyEq((a1.XVector:Abs())) or a2:FuzzyEq((a1.YVector:Abs())) then
        return true
    end

    return false
end

local function alignedExtentsFromReprojectedPoint(a1, a2)
    -- Line: 252
    -- upvalues: Extents (val)
    -- types: a1: vector, a2: Vector2
    local v1
    local v2 = {X = (-1 / 0), Y = (-1 / 0), Z = (-1 / 0)}
    local v3 = {X = (1 / 0), Y = (1 / 0), Z = (1 / 0)}
    local v4 = a2.XVector:Abs()

    if not Vector3.new(1, 0, 0):FuzzyEq(v4) then
        v4 = a2.YVector:Abs()
        v1 = not not Vector3.new(1, 0, 0):FuzzyEq(v4)
    else
        v1 = true
    end

    if v1 then
        v2.X = math.max(v2.X, a1.X)
        v3.X = math.min(v3.X, a1.X)
    end

    v4 = a2.XVector:Abs()

    if not Vector3.new(0, 1, 0):FuzzyEq(v4) then
        v4 = a2.YVector:Abs()
        v1 = not not Vector3.new(0, 1, 0):FuzzyEq(v4)
    else
        v1 = true
    end

    if v1 then
        v2.Y = math.max(v2.Y, a1.Y)
        v3.Y = math.min(v3.Y, a1.Y)
    end

    v4 = a2.XVector:Abs()

    if not Vector3.new(0, 0, 1):FuzzyEq(v4) then
        v4 = a2.YVector:Abs()
        v1 = not not Vector3.new(0, 0, 1):FuzzyEq(v4)
    else
        v1 = true
    end

    if v1 then
        v2.Z = math.max(v2.Z, a1.Z)
        v3.Z = math.min(v3.Z, a1.Z)
    end

    return Extents.fromMinMax(Vector3.new(v3.X, v3.Y, v3.Z), (Vector3.new(v2.X, v2.Y, v2.Z)))
end

local function calculateValidBounds(a1, a2)
    -- Line: 279
    -- upvalues: Extents (val), getFFlagUGCValidateTinyTrianglesIntersectFix (val), calculateMinimumBoundsForView (val)
    -- upvalues: bodyAssetMasksRenderer (val), alignedExtentsFromReprojectedPoint (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = Extents.new()
    local v13 = if not getFFlagUGCValidateTinyTrianglesIntersectFix() then nil else {}

    for i, j in a1 do
        v1, v2 = calculateMinimumBoundsForView(j, a2)

        if not v1 then
            return false, v2
        end

        v11 = v2
        v3 = Vector2.new(v11[2], v11[3])
        v4 = Vector2.new(v11[1], v11[4])
        v5 = bodyAssetMasksRenderer.getViewSpacePositionFromNormalized(v3, j.viewSpaceBounds)
        v5 = j.view * v5
        v6 = bodyAssetMasksRenderer.getViewSpacePositionFromNormalized(v4, j.viewSpaceBounds)
        v6 = j.view * v6
        v7 = alignedExtentsFromReprojectedPoint(v5, j.view)
        v8 = alignedExtentsFromReprojectedPoint(v6, j.view)

        if not getFFlagUGCValidateTinyTrianglesIntersectFix() then
            v12 = v12:unionExtents(v7):unionExtents(v8)
        else
            v9 = Extents.new():unionExtents(v7):unionExtents(v8)
            v10 = bodyAssetMasksRenderer.opposingViewIds[i]

            if not v13[v10] then
                v13[i] = v9
            else
                v13[v10] = (v9:intersectExtents(v13[v10]))
            end
        end
    end

    if getFFlagUGCValidateTinyTrianglesIntersectFix() then
        for k, n in v13 do
            v12 = v12:unionExtents(n)
        end

        assert((v12:isValid()))
    end

    return true, v12
end

local function worldSpacePositionFromPointInMeshPart(a1, a2) -- Line: 336; types: a1: vector, a2: userdata
    return a2.CFrame * (a1 * (a2.Size / a2.MeshSize))
end

local function getHighestInflatingPointInEachAxis(a1, a2, a3, a4, a5)
    -- Line: 353
    -- upvalues: getMeshVerts (val)
    -- types: a2: table, a3: table, a4: function
    local negative, positive, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
    local v17 = {
        X = {positive = {inflationScale = 0}, negative = {inflationScale = 0}},
        Y = {positive = {inflationScale = 0}, negative = {inflationScale = 0}},
        Z = {positive = {inflationScale = 0}, negative = {inflationScale = 0}},
    }
    local v18 = a1:size()
    local v19 = nil
    local v20 = nil
    local v21, v22, v23, v24 = a5, a2, a1, a4

    for i, j in a3, v19, v20 do
        v1, v2, v3 = getMeshVerts(
            {editableMesh = j, fullName = i},
            v21
        )

        if not v1 then
            return false, v2
        end

        v4 = v22[i]
        v5 = nil
        v6 = nil

        for k, n in v3, v5, v6 do
            v7 = v4.CFrame * (n * v4.scale)
            v9 = v24(i)
            v8 = v9.CFrame * (n * (v9.Size / v9.MeshSize))
            v9 = (v7 - v23.max) / v18
            v10 = (v23.min - v7) / v18
            v11 = {"X", "Y", "Z"}
            v12 = nil
            v13 = nil

            for m, i5 in v11, v12, v13 do
                v14 = v17[i5]
                positive = v14.positive
                v15 = v9[i5]

                if positive.inflationScale < v15 then
                    positive.furthestPointWorldSpace = v8
                    positive.inflationScale = v15
                end

                negative = v14.negative
                v16 = v10[i5]

                if negative.inflationScale < v16 then
                    negative.furthestPointWorldSpace = v8
                    negative.inflationScale = v16
                end
            end
        end
    end

    return true, v17
end

local function getBodyPartAssetEditableMeshes(a1, a2)
    -- Line: 413
    -- upvalues: getEditableMeshFromContext (val)
    -- types: a1: userdata
    local v1, v2, v3
    local v4 = {}

    if not a1:IsA("MeshPart") then
        for i, j in a1:GetChildren() do
            if j:IsA("MeshPart") then
                table.insert(v4, j)
            end
        end
    elseif a2.assetTypeEnum ~= Enum.AssetType.DynamicHead then
        for k, n in a1:GetChildren() do
            if n:IsA("MeshPart") then
                table.insert(v4, n)
            end
        end
    else
        table.insert(v4, a1)
    end

    local v5 = {}
    local v6 = nil
    local v7 = nil

    for m, i5 in v4, v6, v7 do
        v3, v1 = getEditableMeshFromContext(i5, "MeshId", a2)

        if not v3 then
            v2 = string.format("Failed to load mesh for MeshPart '%s'. Make sure mesh exists and try again.", i5.Name)

            if not a2.isServer then
                return false, {v2}
            else
                error(v2)
            end
        end

        v5[i5.Name] = v1
    end

    return true, v5
end

local function tryReportInflationError(a1, a2)
    -- Line: 448
    -- upvalues: FailureReasonsAccumulator (val), validateAccurateBoundingBoxFlags (val)
    -- types: a1: table
    local inflationScale, inflationScale_2, v1, v2, v3, v4, v5
    local v6 = FailureReasonsAccumulator.new()
    local v7 = validateAccurateBoundingBoxFlags.AssetTypeToAxisThresholds[a2]
    local v8 = {"X", "Y", "Z"}
    local v9 = nil
    local v10 = nil
    local v11, v12 = a1, a2

    for i, j in v8, v9, v10 do
        v5 = v11[j]
        v1 = v5.negative.inflationScale + v5.positive.inflationScale
        v2 = v7[j]

        if v2 < v1 then
            v3 = {}
            inflationScale = v5.positive.inflationScale

            if v2 * 0.2 < inflationScale then
                table.insert(v3, v5.positive.furthestPointWorldSpace)
            end

            inflationScale_2 = v5.negative.inflationScale

            if v2 * 0.2 < inflationScale_2 then
                table.insert(v3, v5.negative.furthestPointWorldSpace)
            end

            v4 = ""

            if #v3 > 0 then
                v4 = " near "
                    .. string.format("{%.4f, %.4f, %.4f}", v3[1].X, v3[1].Y, v3[1].Z)

                if #v3 > 1 then
                    v4 = v4
                        .. string.format(", and {%.4f, %.4f, %.4f}", v3[2].X, v3[2].Y, v3[2].Z)
                end
            end

            v6:updateReasons(
                false,
                {
                    string.format("Detected low visibility geometry%s that increases %s bounding box size by %.2f%% (threshold is %.2f%%) in the %s axis. Remove the geometry or increase its size so that it is more visible", v4, v12.Name, v1 * 100, v2 * 100, j),
                }
            )
        end
    end

    return v6
end

local u81 = {}
local u82 = nil

function u81.getBoundsViewsForAssetType(a1) -- Line: 506; upvalues: u82 (ref), bodyAssetMasksRenderer (val)
    if not u82 then
        local function v1() -- Line: 508; upvalues: bodyAssetMasksRenderer (upval)
            local v1 = {}

            for i, j in bodyAssetMasksRenderer.viewIds do
                v1[j] = true
            end

            return v1
        end

        local v2 = {}

        for i, j in bodyAssetMasksRenderer.viewIds do
            v2[j] = true
        end

        v2[bodyAssetMasksRenderer.viewIds.Left] = false
        v2[bodyAssetMasksRenderer.viewIds.Bottom] = false
        local v3 = {}

        for k, n in bodyAssetMasksRenderer.viewIds do
            v3[n] = true
        end

        v3[bodyAssetMasksRenderer.viewIds.Right] = false
        v3[bodyAssetMasksRenderer.viewIds.Bottom] = false
        local v4 = {}

        for m, i5 in bodyAssetMasksRenderer.viewIds do
            v4[i5] = true
        end

        v4[bodyAssetMasksRenderer.viewIds.Left] = false
        v4[bodyAssetMasksRenderer.viewIds.Bottom] = false
        local v5 = {}

        for i6, i7 in bodyAssetMasksRenderer.viewIds do
            v5[i7] = true
        end

        v5[bodyAssetMasksRenderer.viewIds.Right] = false
        v5[bodyAssetMasksRenderer.viewIds.Bottom] = false
        u82 = {
            [Enum.AssetType.DynamicHead] = nil,
            [Enum.AssetType.Torso] = nil,
            [Enum.AssetType.LeftArm] = v2,
            [Enum.AssetType.RightArm] = v3,
            [Enum.AssetType.LeftLeg] = v4,
            [Enum.AssetType.RightLeg] = v5,
        }
    end

    return u82[a1]
end

function u81.validate(a1, a2, a3)
    -- Line: 545
    -- upvalues: u81 (val), validateAccurateBoundingBoxFlags (val), getAttachmentCFrameInPartSpace (val)
    -- upvalues: bodyAssetMasksRenderer (val), projectMeshLocalPointToImageRow (val), cloneMaskZeroedBelowRow (val)
    -- upvalues: calculateValidBounds (val), AssetCalculator (val), getBodyPartAssetEditableMeshes (val)
    -- upvalues: getHighestInflatingPointInEachAxis (val), tryReportInflationError (val), Analytics (val)
    -- types: a1: userdata
    local v1, v2
    local assetTypeEnum = a3.assetTypeEnum

    assert(assetTypeEnum)

    local function findMeshHandle(a1_2) -- Line: 553; upvalues: assetTypeEnum (val), a1 (val); types: a1_2: string
        if assetTypeEnum == Enum.AssetType.DynamicHead then
            return a1
        end

        return (a1:FindFirstChild(a1_2))
    end

    local v3 = u81.getBoundsViewsForAssetType(assetTypeEnum)
    local bodyAssetMasks = {}

    if not v3 then
        bodyAssetMasks = a2.bodyAssetMasks
    else
        for i, j in v3 do
            if j then
                assert(a2.bodyAssetMasks[i])

                bodyAssetMasks[i] = a2.bodyAssetMasks[i]
            end
        end
    end

    local v4 = {}

    if assetTypeEnum == Enum.AssetType.DynamicHead
        and validateAccurateBoundingBoxFlags.neckAttachmentCrop() then
        local NeckRigAttachment = a1:FindFirstChild("NeckRigAttachment", true)
        local v5 = if NeckRigAttachment then
            (getAttachmentCFrameInPartSpace(NeckRigAttachment)).Position
                / (a1.Size / a1.MeshSize)
        else
            nil

        if v5 then
            local mask, v6, v7, v8, v9
            v2 = validateAccurateBoundingBoxFlags.neckAttachmentCropMargin()
            v1 = {}
            local v10 = nil
            local v11 = nil

            for k, n in bodyAssetMasks, v10, v11 do
                v6 = false

                if k ~= bodyAssetMasksRenderer.viewIds.Top then
                    v6 = k ~= bodyAssetMasksRenderer.viewIds.Bottom
                end

                if not v6 then
                    v1[k] = n
                else
                    v7 = projectMeshLocalPointToImageRow(v5, n)
                    mask = n.mask
                    v8 = cloneMaskZeroedBelowRow(mask, v7 + v2 * (mask.Size.Y - 1) / 2)

                    table.insert(v4, v8)

                    v9 = {
                        mask = v8,
                        view = n.view,
                        viewSpaceBounds = n.viewSpaceBounds,
                        viewId = n.viewId,
                    }
                    v1[k] = v9
                end
            end

            bodyAssetMasks = v1
        end
    end

    v2, v1 = (function()
        -- Line: 611
        -- upvalues: calculateValidBounds (upval), bodyAssetMasks (ref), a3 (val), AssetCalculator (upval), a1 (val)
        -- upvalues: getBodyPartAssetEditableMeshes (upval), getHighestInflatingPointInEachAxis (upval)
        -- upvalues: findMeshHandle (val), tryReportInflationError (upval), assetTypeEnum (val), Analytics (upval)
        local v1, v2 = calculateValidBounds(bodyAssetMasks, a3)

        if not v1 then
            return false, v2
        end

        local v3 = v2
        local v4 = AssetCalculator.getAssetMeshesValidationSpaceTransforms(a1, a3)
        local v5, v6 = getBodyPartAssetEditableMeshes(a1, a3)
        v2 = v6

        if not v5 then
            return false, v2
        end

        v5, v6 = getHighestInflatingPointInEachAxis(v3, v4, v2, findMeshHandle, a3)
        v2 = v6

        if not v5 then
            return false, v2
        end

        v6 = tryReportInflationError(v2, assetTypeEnum)

        if not v6:getFinalResults() then
            Analytics.reportFailure(Analytics.ErrorType.validateAccurateBoundingBox, nil, a3)
        end

        return v6:getFinalResults()
    end)()

    for m, i5 in v4 do
        i5:Destroy()
    end

    return v2, v1
end

return u81