-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.BodyMeshSizesConsistent.BodyMeshSizesConsistent
-- Decompile time: 7.58 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getMeshMinMax = require(Parent.util.getMeshMinMax)
local getMeshSize = require(Parent.util.getMeshSize)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getExpectedPartSize = require(Parent.util.getExpectedPartSize)
local getMeshInfo = require(Parent.util.getMeshInfo)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadEnum,
        ValidationEnums.SharedDataMember.consumerConfig,
    },
    conditionalData = {
        ValidationEnums.SharedDataMember.renderMeshesData,
        ValidationEnums.SharedDataMember.outerCagesData,
    },
    expectedFailures = {},
}

local function calculateMeshSizeForPart(a1, a2)
    -- Line: 30
    -- upvalues: getEditableMeshFromContext (val), getMeshSize (val)
    -- types: a1: userdata
    local v1 = {
        fieldName = "MeshId",
        fullName = a1:GetFullName(),
        contentId = a1.MeshId,
        context = a1.Name,
    }
    local v2, v3 = getEditableMeshFromContext(a1, "MeshId", a2)

    if not v2 then
        return false, nil
    end

    v1.editableMesh = v3

    return true, (getMeshSize(v1))
end

local function validateWrapTargetComparison(a1, a2, a3, a4)
    -- Line: 49
    -- upvalues: getMeshInfo (val), Constants (val), ErrorSourceStrings (val), getMeshMinMax (val)
    -- types: a1: vector, a2: userdata
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    v8, _, v9 = getMeshInfo(a2, Constants.MESH_CONTENT_TYPE.RENDER_MESH, a3)

    if not v8 then
        a4:fail(
            ErrorSourceStrings.Keys.BodyMesh_LoadFailed,
            {meshName = a2:GetFullName()},
            a2
        )
        return
    end

    local WrapTarget = a2:FindFirstChildWhichIsA("WrapTarget")

    if not WrapTarget then
        return
    end

    v10, _, v1 = getMeshInfo(WrapTarget, Constants.MESH_CONTENT_TYPE.OUTER_CAGE, a3)

    if not v10 then
        a4:fail(
            ErrorSourceStrings.Keys.BodyMesh_LoadFailed,
            {meshName = WrapTarget:GetFullName()},
            a2
        )
        return
    end

    v9.scale = a1
    v1.scale = a1
    local RenderVsWrapMeshMaxDiff = Constants.RenderVsWrapMeshMaxDiff
    v2, _, v3, v4 = getMeshMinMax(v9, a3)

    if not v2 then
        a4:fetchError("Failed to read mesh: " .. v9.fullName)
        return
    end

    v5, _, v6, v7 = getMeshMinMax(v1, a3)

    if not v5 then
        a4:fetchError("Failed to read mesh: " .. v1.fullName)
        return
    end

    if RenderVsWrapMeshMaxDiff < (v3 - v6).Magnitude
        or RenderVsWrapMeshMaxDiff < (v4 - v7).Magnitude then
        local v11 = v9.fullName .. "." .. v9.fieldName
        local v12 = v1.fullName .. "." .. v1.fieldName

        a4:fail(
            ErrorSourceStrings.Keys.BodyMesh_SizeMismatch,
            {
                meshContext = v11,
                maxDiff = string.format("%.2f", RenderVsWrapMeshMaxDiff),
                otherMeshContext = v12,
            },
            a2
        )
    end
end

function v1.run(a1, a2)
    -- Line: 109
    -- upvalues: ValidationEnums (val), calculateMeshSizeForPart (val), ErrorSourceStrings (val)
    -- upvalues: getExpectedPartSize (val), validateWrapTargetComparison (val), Constants (val)
    local v1, v2, v3
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local v4 = a2.consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend
    local v5 = {}

    if a2.renderMeshesData then
        local Descendants = rootInstance:GetDescendants()
        table.insert(Descendants, rootInstance)

        for i, j in Descendants do
            v1 = a2.renderMeshesData[j.Name]

            if v1 and v1.editable then
                v2 = {MeshId = {instance = v1.editable, created = v1.createdInValidation}}
                v5[j] = v2
            end
        end
    end

    if a2.outerCagesData then
        local Descendants_2 = rootInstance:GetDescendants()
        table.insert(Descendants_2, rootInstance)

        for k, n in Descendants_2 do
            if n:IsA("BaseWrap") and n.Parent then
                v1 = a2.outerCagesData[n.Parent.Name]

                if v1 and v1.editable then
                    v2 = {
                        CageMeshId = {instance = v1.editable, created = v1.createdInValidation},
                    }
                    v5[n] = v2
                end
            end
        end
    end

    local u81 = {assetTypeEnum = assetType, isServer = v4, editableMeshes = v5}
    u81.bypassFlags = {skipPhysicsDataReset = true}

    local function validateSingleMeshPart(a1_2)
        -- Line: 153
        -- upvalues: calculateMeshSizeForPart (upval), u81 (val), a1 (val), ErrorSourceStrings (upval)
        -- upvalues: getExpectedPartSize (upval), validateWrapTargetComparison (upval)
        -- types: a1_2: userdata
        local v1, v2 = calculateMeshSizeForPart(a1_2, u81)

        if v1 and v2 then
            local v3 = getExpectedPartSize(a1_2, u81) / v2
            validateWrapTargetComparison(v3, a1_2, u81, a1)

            return
        end

        a1:fail(
            ErrorSourceStrings.Keys.BodyMesh_LoadFailed,
            {meshName = a1_2:GetFullName()},
            a1_2
        )
    end

    local v6 = Constants.ASSET_TYPE_INFO[assetType]

    if Enum.AssetType.DynamicHead == assetType then
        validateSingleMeshPart(rootInstance)
        return
    end

    if not v6 then
        return
    end

    for k2 in pairs(v6.subParts) do
        v3 = rootInstance:FindFirstChild(k2)

        if v3 then
            validateSingleMeshPart(v3)
        end
    end
end

return v1