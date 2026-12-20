-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.MeshSizePropertyCorrect.MeshSizePropertyCorrect
-- Decompile time: 4.17 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local floatEquals = require(Parent.util.floatEquals)
local getMeshSize = require(Parent.util.getMeshSize)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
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
    conditionalData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
}

local function vector3Equals(a1, a2) -- Line: 27; upvalues: floatEquals (val); types: a1: vector, a2: vector
    return floatEquals(a1.X, a2.X, 1e-05)
        and floatEquals(a1.Y, a2.Y, 1e-05) and floatEquals(a1.Z, a2.Z, 1e-05)
end

local function validateSingleMeshPart(a1, a2, a3)
    -- Line: 32
    -- upvalues: getEditableMeshFromContext (val), ErrorSourceStrings (val), getMeshSize (val), floatEquals (val)
    -- types: a1: userdata
    local v1 = {
        fieldName = "MeshId",
        fullName = a1:GetFullName(),
        contentId = a1.MeshId,
        context = a1.Name,
    }
    local v2, v3 = getEditableMeshFromContext(a1, "MeshId", a2)

    if not v2 then
        a3:fail(
            ErrorSourceStrings.Keys.MeshSize_LoadFailed,
            {meshName = a1.Name},
            a1
        )
        return
    end

    v1.editableMesh = v3
    local v4 = getMeshSize(v1)
    local MeshSize = a1.MeshSize

    if not floatEquals(MeshSize.X, v4.X, 1e-05)
        or not floatEquals(MeshSize.Y, v4.Y, 1e-05)
        or not floatEquals(MeshSize.Z, v4.Z, 1e-05) then
        a3:fail(
            ErrorSourceStrings.Keys.MeshSize_Mismatch,
            {meshName = a1.Name},
            a1
        )
    end
end

function v1.run(a1, a2) -- Line: 55; upvalues: ValidationEnums (val), validateSingleMeshPart (val), Constants (val)
    local v1
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local v2 = a2.consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend

    if a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.IEC then
        return
    end

    local v3 = {}

    if a2.renderMeshesData then
        local v4
        local Descendants = rootInstance:GetDescendants()

        table.insert(Descendants, rootInstance)

        for i, j in Descendants do
            v4 = a2.renderMeshesData[j.Name]

            if v4 and v4.editable then
                v1 = {MeshId = {created = false, instance = v4.editable}}
                v3[j] = v1
            end
        end
    end

    local v5 = {assetTypeEnum = assetType, isServer = v2, editableMeshes = v3}

    if Enum.AssetType.DynamicHead == assetType then
        validateSingleMeshPart(rootInstance, v5, a1)
        return
    end

    local v6 = Constants.ASSET_TYPE_INFO[assetType]

    if not v6 then
        return
    end

    for k in pairs(v6.subParts) do
        v1 = rootInstance:FindFirstChild(k)

        if v1 then
            validateSingleMeshPart(v1, v5, a1)
        end
    end
end

return v1