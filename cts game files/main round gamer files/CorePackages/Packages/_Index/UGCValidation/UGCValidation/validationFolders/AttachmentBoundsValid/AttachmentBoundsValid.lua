-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.AttachmentBoundsValid.AttachmentBoundsValid
-- Decompile time: 6.74 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local Constants = require(Parent.Constants)
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local BoundsCalculator = require(Parent.util.BoundsCalculator)
local BoundsDataUtils = require(Parent.util.BoundsDataUtils)
local MeshSpaceUtils = require(Parent.util.MeshSpaceUtils)
local prettyPrintVector3 = require(Parent.util.prettyPrintVector3)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)
local getFStringUGCValidationAttachmentErrorLink = require(Parent.flags.getFStringUGCValidationAttachmentErrorLink)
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

local function validateInMeshSpace(a1, a2, a3, a4, a5, a6)
    -- Line: 32
    -- upvalues: getAttachmentCFrameInPartSpace (val), BoundsDataUtils (val), ErrorSourceStrings (val)
    -- upvalues: MeshSpaceUtils (val), prettyPrintVector3 (val), getFStringUGCValidationAttachmentErrorLink (val)
    -- types: a1: userdata, a2: userdata, a6: boolean
    local v1 = a4.cframe * getAttachmentCFrameInPartSpace(a1)
    local v2 = BoundsDataUtils.calculateBoundsCenters(a4.boundsData)
    local v3 = BoundsDataUtils.calculateBoundsDimensions(a4.boundsData)

    if v2 and v3 then
        local v4
        local v5 = (v1.Position - v2) / (v3 / 2)

        for i, j in {"X", "Y", "Z"} do
            if not (v5[j] < a3.min[j]) then
                v4 = v5[j]

                if not (a3.max[j] < v4) then
                    continue
                end
            end

            v4 = MeshSpaceUtils.clampAttachmentToBounds(a1, a4, a3, 0.001)
            a5:fail(
                if not a6 then ErrorSourceStrings.Keys.AccessoryAttachmentOutOfBounds else ErrorSourceStrings.Keys.RigAttachmentOutOfBounds,
                {
                    AttachmentName = a1.Name,
                    PartName = a2.Name,
                    CurrentPosition = prettyPrintVector3(a1.CFrame.Position, 3),
                    ClosestValidPosition = prettyPrintVector3(v4.Position, 3),
                    HelpLink = getFStringUGCValidationAttachmentErrorLink(),
                }
            )

            return
        end

        return
    end

    a5:fail(
        ErrorSourceStrings.Keys.AttachmentBoundsCalculationFailed,
        {AttachmentName = a1.Name, PartName = a2.Name}
    )
end

local function checkAll(a1, a2, a3, a4)
    -- Line: 79
    -- upvalues: R15plusUtils (val), validateInMeshSpace (val)
    -- types: a1: userdata
    local v1, v2
    local v3 = a1:FindFirstChild(a2.rigAttachmentToParent.name, (R15plusUtils.checkFlagEnabledForAllowHrd()))

    if not v3 then
        return
    end

    validateInMeshSpace(v3, a1, a2.rigAttachmentToParent.bounds, a3, a4, true)

    local v4, v5, v6 = a1, a3, a4

    for k, v in pairs(a2.otherAttachments) do
        v2 = R15plusUtils.checkFlagEnabledForAllowHrd()
        v1 = v4:FindFirstChild(k, v2)

        if v1 then
            validateInMeshSpace(v1, v4, v.bounds, v5, v6, string.find(k, "RigAttachment$") ~= nil)
        end
    end
end

function v1.run(a1, a2)
    -- Line: 115
    -- upvalues: Constants (val), ValidationEnums (val), BoundsCalculator (val), ErrorSourceStrings (val)
    -- upvalues: checkAll (val)
    local v1, v2, v3, v4
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local v5 = Constants.ASSET_TYPE_INFO[assetType]

    if not v5 then
        return
    end

    local v6 = {}

    if a2.renderMeshesData then
        local v7, v8
        local Descendants = rootInstance:GetDescendants()

        table.insert(Descendants, rootInstance)

        for i, j in Descendants do
            v7 = a2.renderMeshesData[j.Name]

            if v7 and v7.editable then
                v8 = {MeshId = {created = false, instance = v7.editable}}
                v6[j] = v8
            end
        end
    end

    v4, _, v1 = BoundsCalculator.calculateIndividualAssetPartsData(
        rootInstance,
        {
            assetTypeEnum = assetType,
            isServer = a2.consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend,
            editableMeshes = v6,
        }
    )

    if not v4 then
        a1:fail(
            ErrorSourceStrings.Keys.AttachmentBoundsAssetCalculationFailed,
            {InstancePath = rootInstance:GetFullName()}
        )
        return
    end

    if Enum.AssetType.DynamicHead == assetType then
        local v9 = v1[rootInstance.Name]

        if not v9 then
            return
        end

        checkAll(rootInstance, v5.subParts.Head, v9, a1)

        return
    end

    for k, v in pairs(v5.subParts) do
        v2 = rootInstance:FindFirstChild(k)

        if v2 then
            v3 = v1[k]

            if v3 then
                checkAll(v2, v, v3, a1)
            end
        end
    end
end

return v1