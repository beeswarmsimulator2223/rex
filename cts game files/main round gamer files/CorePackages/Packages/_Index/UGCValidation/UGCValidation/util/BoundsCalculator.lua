-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.BoundsCalculator
-- Decompile time: 14.19 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ConstantsInterface = require(Parent.ConstantsInterface)
local AssetCalculator = require(Parent.util.AssetCalculator)
local getPartNamesInHierarchyOrder = require(Parent.util.getPartNamesInHierarchyOrder)
local getMeshVerts = require(Parent.util.getMeshVerts)
local getMeshInfo = require(Parent.util.getMeshInfo)
local BoundsDataUtils = require(Parent.util.BoundsDataUtils)
local getExpectedPartSize = require(Parent.util.getExpectedPartSize)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)
local u45 = {}

local function orientSingleAssetToWorldAxes(a1, a2, a3)
    -- Line: 32
    -- upvalues: AssetCalculator (val)
    -- types: a1: table, a3: function
    if a2 ~= Enum.AssetType.LeftArm
        and a2 ~= Enum.AssetType.RightArm
        and a2 ~= Enum.AssetType.LeftLeg
        and a2 ~= Enum.AssetType.RightLeg then
        return
    end

    for i, j in (AssetCalculator.calculateStraightenedLimb(a2, a1, a3)) do
        a1[i] = j
    end
end

local function orientFullBodyArmsLegsToWorldAxes(a1, a2)
    -- Line: 53
    -- upvalues: orientSingleAssetToWorldAxes (val), getPartNamesInHierarchyOrder (val), ConstantsInterface (val)
    -- upvalues: R15plusUtils (val), getAttachmentCFrameInPartSpace (val)
    -- types: a1: table, a2: function
    local function orientAndMoveParts(a1_2, a2_2)
        -- Line: 54
        -- upvalues: orientSingleAssetToWorldAxes (upval), a1 (val), a2 (val), getPartNamesInHierarchyOrder (upval)
        -- upvalues: ConstantsInterface (upval), R15plusUtils (upval), getAttachmentCFrameInPartSpace (upval)
        -- types: a2_2: string
        local v1
        orientSingleAssetToWorldAxes(a1, a1_2, a2)

        local v2 = getPartNamesInHierarchyOrder(a1_2)
        local v3 = a2(v2[1])
        local v4 = ConstantsInterface.getRigAttachmentToParent(a1_2, v3.Name)
        local v5 = v3:FindFirstChild(v4, (R15plusUtils.checkFlagEnabledForAllowHrd()))

        assert(v5)

        local v6 = a1[v3.Name] * getAttachmentCFrameInPartSpace(v5)
        local v7 = a2(a2_2)

        assert(v7)

        local v8 = v7:FindFirstChild(v4, (R15plusUtils.checkFlagEnabledForAllowHrd()))
        assert(v8)

        local v9 = (a1[v7.Name] * getAttachmentCFrameInPartSpace(v8)).Position
            - v6.Position

        for i, j in v2 do
            v1 = CFrame.new(a1[j].Position + v9)
            a1[j] = v1 * a1[j].Rotation
        end
    end

    orientAndMoveParts(Enum.AssetType.LeftArm, "UpperTorso")
    orientAndMoveParts(Enum.AssetType.RightArm, "UpperTorso")
    orientAndMoveParts(Enum.AssetType.LeftLeg, "LowerTorso")
    orientAndMoveParts(Enum.AssetType.RightLeg, "LowerTorso")
end

local function calculateBoundsDataForPart(a1, a2, a3, a4, a5)
    -- Line: 89
    -- upvalues: getExpectedPartSize (val), getMeshVerts (val), BoundsDataUtils (val), ConstantsInterface (val)
    -- upvalues: R15plusUtils (val), getAttachmentCFrameInPartSpace (val)
    -- types: a2: userdata, a3: userdata
    local v1, v2, v3
    assert(a1 ~= nil ~= (a5 ~= nil))

    local MeshSize = a2.MeshSize
    local v4 = getExpectedPartSize(a2, a4) / MeshSize
    local v5 = nil

    if a5 then
        if a5.meshData and a5.meshData[a2.MeshId] then
            local verts = a5.meshData[a2.MeshId].verts

            if verts then
                v5 = verts
            end
        end

        if not v5 then
            return false, {"Verts not found in data cache"}
        end
    end

    if not v5 then
        local v6, v7
        v3, v6, v7 = getMeshVerts(a1, a4)

        if not v3 then
            return v3, v6
        end

        v5 = v7
    end

    v3 = {}

    for i, j in v5 do
        BoundsDataUtils.expandMeshBounds(v3, a3:PointToWorldSpace(j * v4))
    end

    for k, n in ConstantsInterface.getAttachments(nil, a2.Name) do
        if string.match(n, "RigAttachment$") ~= nil then
            v2 = R15plusUtils.checkFlagEnabledForAllowHrd()
            v1 = v8:FindFirstChild(n, v2)

            assert(v1)
            BoundsDataUtils.expandRigAttachmentBounds(v3, (v9 * getAttachmentCFrameInPartSpace(v1)).Position)
        end
    end

    BoundsDataUtils.setOverallBounds(v3)

    return true, nil, v3
end

local function buildValidationContextFromRenderMeshes(a1, a2, a3) -- Line: 147; types: a1: userdata, a3: table
    local v1, v2
    local v3 = {}
    local Descendants = a1:GetDescendants()

    table.insert(Descendants, a1)

    for i, j in Descendants do
        v1 = a3[j.Name]

        if v1 and v1.editable then
            v2 = {
                MeshId = {instance = v1.editable, created = v1.createdInValidation or false},
            }
            v3[j] = v2
        end
    end

    return {assetTypeEnum = a2, editableMeshes = v3}
end

local function calculateAllPartsBoundsData(a1, a2, a3, a4)
    -- Line: 168
    -- upvalues: getMeshInfo (val), Constants (val), calculateBoundsDataForPart (val)
    -- types: a1: table, a2: function
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local v10 = nil
    local v11 = nil
    local v12, v13, v14 = a2, a4, a3

    for i, j in a1, v10, v11 do
        v1 = v12(i)
        v2 = nil

        if not v13 then
            v6, v7, v8 = getMeshInfo(v1, Constants.MESH_CONTENT_TYPE.RENDER_MESH, v14)
            v3 = v6

            if not v3 then
                return v3, v7
            end

            v2 = v8
        end

        v3, v4, v5 = calculateBoundsDataForPart(v2, v1, j, v14, v13)

        if not v3 then
            return v3, v4
        end

        v9[i] = v5
    end

    return true, nil, v9
end

local function calculateTotalBoundsForAsset(a1, a2, a3)
    -- Line: 199
    -- upvalues: calculateAllPartsBoundsData (val), BoundsDataUtils (val)
    -- types: a1: table, a2: function
    local v1, v2, v3 = calculateAllPartsBoundsData(a1, a2, a3)

    if not v1 then
        return v1, v2
    end

    local v4 = {}

    for i, j in v3 do
        v4 = BoundsDataUtils.combineBounds(v4, j)
    end

    return true, nil, v4
end

local function calculatePartBounds(a1, a2)
    -- Line: 218
    -- upvalues: calculateTotalBoundsForAsset (val)
    -- types: a1: userdata
    local v1 = {}
    v1[a1.Name] = (CFrame.new())
    local v2, v3, v4 = calculateTotalBoundsForAsset(
        v1,
        function(a1_2) -- Line: 223; upvalues: a1 (val); types: a1_2: string
            assert(a1_2 == a1.Name)
            return a1
        end,
        a2
    )

    if not v2 then
        return v2, v3
    end

    return true, nil, v4
end

function u45.calculateAssetBounds(a1, a2)
    -- Line: 237
    -- upvalues: calculatePartBounds (val), AssetCalculator (val), orientSingleAssetToWorldAxes (val)
    -- upvalues: calculateTotalBoundsForAsset (val)
    -- types: a1: userdata
    local assetTypeEnum = a2.assetTypeEnum
    assert(assetTypeEnum)

    if assetTypeEnum == Enum.AssetType.DynamicHead then
        return calculatePartBounds(a1, a2)
    end

    local v1 = AssetCalculator.calculateAllTransformsForAsset(assetTypeEnum, a1)

    local function findMeshHandle(a1_2) -- Line: 250; upvalues: a1 (val); types: a1_2: string
        return (a1:FindFirstChild(a1_2))
    end

    orientSingleAssetToWorldAxes(v1, assetTypeEnum, findMeshHandle)

    local v2, v3, v4 = calculateTotalBoundsForAsset(v1, findMeshHandle, a2)

    if not v2 then
        return v2, v3
    end

    return true, nil, v4
end

function u45.calculateIndividualAssetPartsData(a1, a2)
    -- Line: 266
    -- upvalues: AssetCalculator (val), orientSingleAssetToWorldAxes (val), calculateAllPartsBoundsData (val)
    -- types: a1: userdata
    local v1
    local assetTypeEnum = a2.assetTypeEnum

    assert(assetTypeEnum)

    local v2 = AssetCalculator.calculateAllTransformsForAsset(assetTypeEnum, a1)

    local function findMeshHandle(a1_2) -- Line: 275; upvalues: assetTypeEnum (val), a1 (val); types: a1_2: string
        if assetTypeEnum == Enum.AssetType.DynamicHead then
            return a1
        end

        return (a1:FindFirstChild(a1_2))
    end

    orientSingleAssetToWorldAxes(v2, assetTypeEnum, findMeshHandle)

    local v3, v4, v5 = calculateAllPartsBoundsData(v2, findMeshHandle, a2)

    if not v3 then
        return v3, v4
    end

    local v6 = {}

    for i, j in v5 do
        v1 = {boundsData = j, cframe = v2[i]}
        v6[i] = v1
    end

    return true, nil, v6
end

function u45.calculateIndividualFullBodyPartsData(a1, a2, a3, a4)
    -- Line: 300
    -- upvalues: AssetCalculator (val), orientFullBodyArmsLegsToWorldAxes (val), calculateAllPartsBoundsData (val)
    -- types: a4: boolean
    local v1

    local function findMeshHandle(a1_2) -- Line: 306; upvalues: a1 (val); types: a1_2: string
        return a1[a1_2]
    end

    local v2 = AssetCalculator.calculateAllTransformsForFullBody(a1)

    if a4 then
        orientFullBodyArmsLegsToWorldAxes(v2, findMeshHandle)
    end

    local v3, v4, v5 = calculateAllPartsBoundsData(v2, findMeshHandle, a2, a3)

    if not v3 then
        return v3, v4
    end

    local v6 = {}

    for i, j in v5 do
        v1 = {boundsData = j, cframe = v2[i]}
        v6[i] = v1
    end

    return true, nil, v6
end

function u45.calculateFullBodyBounds(a1, a2)
    -- Line: 329
    -- upvalues: AssetCalculator (val), orientFullBodyArmsLegsToWorldAxes (val), calculateTotalBoundsForAsset (val)
    local function findMeshHandle(a1_2) -- Line: 333; upvalues: a1 (val); types: a1_2: string
        return a1[a1_2]
    end

    local v1 = AssetCalculator.calculateAllTransformsForFullBody(a1)

    orientFullBodyArmsLegsToWorldAxes(v1, findMeshHandle)

    local v2, v3, v4 = calculateTotalBoundsForAsset(v1, findMeshHandle, a2)

    if not v2 then
        return v2, v3
    end

    return true, nil, v4
end

function u45.calculateAssetBoundsFromData(a1, a2, a3)
    -- Line: 347
    -- upvalues: buildValidationContextFromRenderMeshes (val), u45 (val)
    -- types: a1: userdata, a3: table
    return u45.calculateAssetBounds(a1, (buildValidationContextFromRenderMeshes(a1, a2, a3)))
end

function u45.calculateFullBodyBoundsFromData(a1, a2)
    -- Line: 356
    -- upvalues: buildValidationContextFromRenderMeshes (val), u45 (val)
    -- types: a2: table
    local v1 = next(a1)

    if not v1 then
        return false, {"No body parts provided"}
    end

    return u45.calculateFullBodyBounds(a1, (buildValidationContextFromRenderMeshes(a1[v1].Parent, nil, a2)))
end

function u45.calculateIndividualAssetPartsDataFromData(a1, a2, a3)
    -- Line: 369
    -- upvalues: buildValidationContextFromRenderMeshes (val), u45 (val)
    -- types: a1: userdata, a3: table
    return u45.calculateIndividualAssetPartsData(a1, (buildValidationContextFromRenderMeshes(a1, a2, a3)))
end

function u45.calculateIndividualFullBodyPartsDataFromData(a1, a2)
    -- Line: 379
    -- upvalues: buildValidationContextFromRenderMeshes (val), u45 (val)
    -- types: a2: table
    local v1 = next(a1)

    if not v1 then
        return false, {"No body parts provided"}
    end

    return u45.calculateIndividualFullBodyPartsData(a1, buildValidationContextFromRenderMeshes(a1[v1].Parent, nil, a2), nil, true)
end

return u45