-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.AssetCalculator
-- Decompile time: 14.62 ms

local Parent = script.Parent.Parent
local Cryo = require(Parent.Parent.Cryo)
local ConstantsInterface = require(Parent.ConstantsInterface)

require(Parent.util.Types)

local canBeNormalized = require(Parent.util.canBeNormalized)
local getPartNamesInHierarchyOrder = require(Parent.util.getPartNamesInHierarchyOrder)
local AssetTraversalUtils = require(Parent.util.AssetTraversalUtils)
local getMeshScales = require(Parent.util.getMeshScales)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)
local u38 = {root = "LowerTorso"}
u38.children = {
    UpperTorso = {
        children = {
            Head = AssetTraversalUtils.assetHierarchy[Enum.AssetType.DynamicHead],
            LeftUpperArm = AssetTraversalUtils.assetHierarchy[Enum.AssetType.LeftArm],
            RightUpperArm = AssetTraversalUtils.assetHierarchy[Enum.AssetType.RightArm],
        },
    },
    LeftUpperLeg = AssetTraversalUtils.assetHierarchy[Enum.AssetType.LeftLeg],
    RightUpperLeg = AssetTraversalUtils.assetHierarchy[Enum.AssetType.RightLeg],
}
local u57 = {root = "HumanoidRootPart", children = {LowerTorso = u38}}
local u59 = {}

local function calculateCFrame(a1, a2) -- Line: 60; upvalues: canBeNormalized (val); types: a1: vector, a2: vector
    local v1 = a1 - a2

    if not canBeNormalized(v1) then
        return
    end

    local Unit = v1.Unit
    local Unit_2 = Unit:Cross((Vector3.new(0, 0, 1))).Unit

    if not canBeNormalized(Unit_2) then
        Unit_2 = Unit:Cross(if not (Unit.Z < 0) then Vector3.new(-0, -1, -0) else Vector3.new(0, 1, 0)).Unit
    end

    return CFrame.fromMatrix(a1, Unit_2, Unit, (Unit_2:Cross(Unit)).Unit)
end

local function calculatePartTransformInHierarchy(a1, a2, a3, a4, a5)
    -- Line: 79
    -- upvalues: ConstantsInterface (val), R15plusUtils (val), getAttachmentCFrameInPartSpace (val)
    -- types: a1: userdata, a2: string?, a3: userdata, a4: function, a5: table?
    local v1 = if not a5 then
        CFrame.new()
    else
        if not a5[a1.Name] then CFrame.new() else a5[a1.Name]

    if not a2 then
        return v1
    end

    local v2 = a4(a2)
    assert(v2)

    local v3 = ConstantsInterface.getRigAttachmentToParent(nil, a1.Name)
    local v4 = v2:FindFirstChild(v3, (R15plusUtils.checkFlagEnabledForAllowHrd()))

    assert(v4)

    local v5 = a1:FindFirstChild(v3, (R15plusUtils.checkFlagEnabledForAllowHrd()))
    assert(v5)

    return a3 * getAttachmentCFrameInPartSpace(v4) * v1
        * getAttachmentCFrameInPartSpace(v5):Inverse()
end

local function calculateHierarchyTransforms(a1, a2, a3)
    -- Line: 112
    -- upvalues: calculatePartTransformInHierarchy (val)
    -- types: a2: function, a3: table?
    local calculateAllTransformsInternal
    local u3 = {}

    function calculateAllTransformsInternal(a1, a2_2, a3_2, a4)
        -- Line: 119
        -- upvalues: a2 (val), calculatePartTransformInHierarchy (upval), a3 (val), u3 (val)
        -- upvalues: calculateAllTransformsInternal (val)
        -- types: a1: string, a2_2: string?, a4: userdata
        local v1 = a2(a1)
        assert(v1)

        local v2 = calculatePartTransformInHierarchy(v1, a2_2, a4, a2, a3)
        u3[v1.Name] = v2

        if not a3_2.children then
            return
        end

        for i, j in a3_2.children do
            calculateAllTransformsInternal(i, a1, j, v2)
        end
    end

    calculateAllTransformsInternal(a1.root, nil, a1, CFrame.new())

    return u3
end

local function calculateLocalSpaceTransform(a1, a2) -- Line: 140; types: a1: userdata, a2: userdata
    local v1 = (a1.Rotation:Inverse()) * a2.Rotation
    return CFrame.new((a1.Rotation:Inverse()) * (a2.Position - a1.Position)) * v1
end

local function calculateAssetCFrameFromPartsCFrames(a1, a2)
    -- Line: 147
    -- upvalues: getPartNamesInHierarchyOrder (val), calculateCFrame (val)
    -- types: a2: table
    local v1 = getPartNamesInHierarchyOrder(a1)
    return calculateCFrame(a2[v1[1]].Position, a2[v1[3]].Position)
end

local function assertTypesToOrient(a1) -- Line: 158
    local v1 = true

    if a1 ~= Enum.AssetType.LeftArm then
        v1 = true

        if a1 ~= Enum.AssetType.RightArm then
            v1 = true

            if a1 ~= Enum.AssetType.LeftLeg then
                v1 = a1 == Enum.AssetType.RightLeg
            end
        end
    end

    assert(v1)
end

local function getAttachmentCFrame(a1, a2, a3)
    -- Line: 167
    -- upvalues: R15plusUtils (val), getAttachmentCFrameInPartSpace (val)
    -- types: a1: userdata, a2: string, a3: userdata
    local v1 = a1:FindFirstChild(a2, (R15plusUtils.checkFlagEnabledForAllowHrd()))
    assert(v1)

    return a3 * getAttachmentCFrameInPartSpace(v1)
end

function u59.calculatePartCFrameFromRigAttachments(a1, a2, a3)
    -- Line: 174
    -- upvalues: ConstantsInterface (val), R15plusUtils (val), getAttachmentCFrameInPartSpace (val)
    -- upvalues: AssetTraversalUtils (val), calculateCFrame (val)
    -- types: a2: userdata, a3: userdata
    local v1 = true

    if a1 ~= Enum.AssetType.LeftArm then
        v1 = true

        if a1 ~= Enum.AssetType.RightArm then
            v1 = true

            if a1 ~= Enum.AssetType.LeftLeg then
                v1 = a1 == Enum.AssetType.RightLeg
            end
        end
    end

    assert(v1)

    local v2 = ConstantsInterface.getRigAttachmentToParent(a1, a2.Name)

    if v2 == "" then
        return
    end

    local v3 = a2:FindFirstChild(v2, (R15plusUtils.checkFlagEnabledForAllowHrd()))
    assert(v3)

    v1 = a3 * getAttachmentCFrameInPartSpace(v3)
    v3 = AssetTraversalUtils.getAssetRigChild(a1, a2.Name)

    if not v3 then
        return
    end

    local v4 = a2:FindFirstChild(ConstantsInterface.getRigAttachmentToParent(a1, v3), (R15plusUtils.checkFlagEnabledForAllowHrd()))
    assert(v4)

    return calculateCFrame(v1.Position, (a3 * getAttachmentCFrameInPartSpace(v4)).Position)
end

function u59.calculateStraightenedLimb(a1, a2, a3)
    -- Line: 198
    -- upvalues: Cryo (val), getPartNamesInHierarchyOrder (val), AssetTraversalUtils (val), u59 (val)
    -- upvalues: ConstantsInterface (val), R15plusUtils (val), getAttachmentCFrameInPartSpace (val)
    -- types: a2: table, a3: function
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = true

    if a1 ~= Enum.AssetType.LeftArm then
        v9 = true

        if a1 ~= Enum.AssetType.RightArm then
            v9 = true

            if a1 ~= Enum.AssetType.LeftLeg then
                v9 = a1 == Enum.AssetType.RightLeg
            end
        end
    end

    assert(v9)

    local v10 = Cryo.Dictionary.join(a2)
    local Position_2 = nil
    local v11 = CFrame.new()
    local v12, v13 = a3, a1

    for i, j in getPartNamesInHierarchyOrder(a1) do
        v1 = v12(j)
        v2 = v11
        v3 = AssetTraversalUtils.getAssetRigChild(v13, j)

        if not (v3 == nil) then
            v2 = u59.calculatePartCFrameFromRigAttachments(v13, v1, v14[j]) or v2
        end

        v6 = v14[j]
        v7 = (v2.Rotation:Inverse()) * v6.Rotation
        v8 = (v2.Rotation:Inverse()) * (v6.Position - v2.Position)
        v10[j] = CFrame.new(v8) * v7

        if Position_2 then
            v5 = ConstantsInterface.getRigAttachmentToParent(v13, j)
            v6 = v10[j]
            v7 = v1:FindFirstChild(v5, (R15plusUtils.checkFlagEnabledForAllowHrd()))

            assert(v7)

            v5 = Position_2 - (v6 * (getAttachmentCFrameInPartSpace(v7))).Position
            v7 = CFrame.new(v10[j].Position + v5)
            v10[j] = v7 * v10[j].Rotation
        end

        if not v4 then
            v11 = v2
            v5 = ConstantsInterface.getRigAttachmentToParent(v13, v3)
            v6 = v10[j]
            v7 = v1:FindFirstChild(v5, (R15plusUtils.checkFlagEnabledForAllowHrd()))

            assert(v7)

            Position_2 = (v6 * getAttachmentCFrameInPartSpace(v7)).Position
        end
    end

    return v10
end

function u59.calculateAssetCFrame(a1, a2)
    -- Line: 251
    -- upvalues: u59 (val), calculateAssetCFrameFromPartsCFrames (val)
    -- types: a2: userdata
    local v1 = u59.calculateAllTransformsForAsset(a1, a2)

    if Enum.AssetType.DynamicHead == a1 then
        return v1.Head
    end

    if Enum.AssetType.Torso == a1 then
        return v1.LowerTorso
    end

    return calculateAssetCFrameFromPartsCFrames(a1, v1)
end

function u59.calculateAllTransformsForAsset(a1, a2)
    -- Line: 262
    -- upvalues: calculateHierarchyTransforms (val), AssetTraversalUtils (val)
    -- types: a2: userdata
    if Enum.AssetType.DynamicHead == a1 then
        return {Head = CFrame.new()}
    end

    return (calculateHierarchyTransforms(
        AssetTraversalUtils.assetHierarchy[a1],
        function(a1) -- Line: 267; upvalues: a2 (val); types: a1: string
            return (a2:FindFirstChild(a1))
        end
    ))
end

function u59.calculateAllTransformsForFullBody(a1, a2)
    -- Line: 274
    -- upvalues: u57 (val), u38 (val), calculateHierarchyTransforms (val)
    -- types: a2: table?
    return (calculateHierarchyTransforms(
        if not a2 then u38 else u57,
        function(a1_2) -- Line: 278; upvalues: a1 (val); types: a1_2: string
            return a1[a1_2]
        end,
        a2
    ))
end

function u59.calculatePartsLocalToAsset(a1, a2)
    -- Line: 286
    -- upvalues: getPartNamesInHierarchyOrder (val), calculateCFrame (val)
    -- types: a2: table
    local v1, v2, v3
    local v4 = true

    if a1 ~= Enum.AssetType.LeftArm then
        v4 = true

        if a1 ~= Enum.AssetType.RightArm then
            v4 = true

            if a1 ~= Enum.AssetType.LeftLeg then
                v4 = a1 == Enum.AssetType.RightLeg
            end
        end
    end

    assert(v4)

    v4 = getPartNamesInHierarchyOrder(a1)
    local v5 = calculateCFrame(a2[v4[1]].Position, a2[v4[3]].Position)
    v4 = {}
    local v6 = a2

    for i, j in getPartNamesInHierarchyOrder(a1) do
        if not v5 then
            v3 = v6[j]
        else
            v1 = v6[j]
            v2 = (v5.Rotation:Inverse()) * v1.Rotation
            v3 = CFrame.new((v5.Rotation:Inverse()) * (v1.Position - v5.Position))
                * v2
        end

        v4[j] = v3
    end

    return v4
end

function u59.getBodyPartsToParents() -- Line: 308; upvalues: u38 (val)
    local calculateAllTransformsInternal
    local u0 = {}

    function calculateAllTransformsInternal(a1, a2, a3)
        -- Line: 311
        -- upvalues: u0 (val), calculateAllTransformsInternal (val)
        -- types: a1: string, a2: string?
        u0[a1] = a2 or "HumanoidRootPart"

        if not a3.children then
            return
        end

        for i, j in a3.children do
            calculateAllTransformsInternal(i, a1, j)
        end
    end

    local root = u38.root
    u0[root] = "HumanoidRootPart"

    if not u38.children then
        return u0
    end

    for i, j in u38.children do
        calculateAllTransformsInternal(i, root, j)
    end

    return u0
end

function u59.getAssetMeshesValidationSpaceTransforms(a1, a2)
    -- Line: 327
    -- upvalues: u59 (val), getMeshScales (val)
    -- types: a1: userdata
    local v1
    local assetTypeEnum = a2.assetTypeEnum

    assert(assetTypeEnum)

    local v2 = {}

    if assetTypeEnum ~= Enum.AssetType.DynamicHead then
        for i, j in a1:GetChildren() do
            if j:IsA("MeshPart") then
                table.insert(v2, j.Name)
            end
        end
    else
        table.insert(v2, a1.Name)
    end

    local v3 = u59.calculateAllTransformsForAsset(assetTypeEnum, a1)

    local function findMeshHandle(a1_2) -- Line: 348; upvalues: assetTypeEnum (val), a1 (val); types: a1_2: string
        if assetTypeEnum == Enum.AssetType.DynamicHead then
            return a1
        end

        return (a1:FindFirstChild(a1_2))
    end

    if assetTypeEnum ~= Enum.AssetType.DynamicHead
        and assetTypeEnum ~= Enum.AssetType.Torso then
        for k, n in (u59.calculateStraightenedLimb(assetTypeEnum, v3, findMeshHandle)) do
            v3[k] = n
        end
    end

    local v4 = getMeshScales(v2, findMeshHandle, a2)
    local v5 = {}

    for m, i5 in v2 do
        v1 = {CFrame = v3[i5], scale = v4[i5]}
        v5[i5] = v1
    end

    return v5
end

return u59