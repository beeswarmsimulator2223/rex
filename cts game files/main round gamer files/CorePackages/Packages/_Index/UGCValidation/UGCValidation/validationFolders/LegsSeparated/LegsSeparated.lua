-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.LegsSeparated.LegsSeparated
-- Decompile time: 10.35 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local BoundsDataUtils = require(Parent.util.BoundsDataUtils)
local BoundsCalculator = require(Parent.util.BoundsCalculator)
local getFFlagUGCValidateHeadAboveTorso = require(Parent.flags.getFFlagUGCValidateHeadAboveTorso)
local GetFStringUGCValidateLegHipAttachmentRange = require(Parent.flags.GetFStringUGCValidateLegHipAttachmentRange)
local GetFStringUGCValidateAllowedLegOverlapMultiplier = require(Parent.flags.GetFStringUGCValidateAllowedLegOverlapMultiplier)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.FULL_BODY,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.renderMeshesData,
    },
}

if getFFlagUGCValidateHeadAboveTorso() then
    v1.conditionalData = {ValidationEnums.SharedDataMember.fullBodyPartsMetrics}
end

v1.expectedFailures = {}

local function validateAttachmentPosition(a1, a2, a3)
    -- Line: 42
    -- upvalues: GetFStringUGCValidateLegHipAttachmentRange (val), ErrorSourceStrings (val)
    -- types: a2: userdata
    local v1

    if a3 == Enum.AssetType.RightLeg then
        v1 = a2.RightUpperLeg.Size.X * GetFStringUGCValidateLegHipAttachmentRange.asNumber()

        if not (v1 < a2.RightUpperLeg.RightHipRigAttachment.CFrame.Position.X) then
            return
        end

        a1:fail(
            ErrorSourceStrings.Keys.LegsSeparated_HipAttachmentOutOfRange,
            {
                attachmentPath = "RightUpperLeg.RightHipRigAttachment.CFrame.Position.X",
                comparison = "greater than",
                currentValue = string.format("%.2f", a2.RightUpperLeg.RightHipRigAttachment.CFrame.Position.X),
                cutoff = string.format("%.2f", v1),
            }
        )

        return
    end

    if a3 == Enum.AssetType.LeftLeg then
        v1 = -a2.LeftUpperLeg.Size.X
            * GetFStringUGCValidateLegHipAttachmentRange.asNumber()

        if a2.LeftUpperLeg.LeftHipRigAttachment.CFrame.Position.X < v1 then
            a1:fail(
                ErrorSourceStrings.Keys.LegsSeparated_HipAttachmentOutOfRange,
                {
                    attachmentPath = "LeftUpperLeg.LeftHipRigAttachment.CFrame.Position.X",
                    comparison = "less than",
                    currentValue = string.format("%.2f", a2.LeftUpperLeg.LeftHipRigAttachment.CFrame.Position.X),
                    cutoff = string.format("%.2f", v1),
                }
            )
        end
    end
end

local function calculateBounds(a1, a2) -- Line: 73; upvalues: BoundsDataUtils (val); types: a1: table, a2: table
    local v1 = {}

    for i, j in a2 do
        v1 = BoundsDataUtils.combineBounds(v1, a1[j].boundsData)
    end

    return v1
end

local function buildEditableMeshesFromSharedData(a1) -- Line: 81
    local v1
    local v2 = {}

    for i, j in a1.renderMeshesData do
        v1 = a1.rootInstance:FindFirstChild(i, true)

        if v1 and j.editable then
            v2[v1] = {MeshId = {created = false, instance = j.editable}}
        end
    end

    return v2
end

local function createAllBodyPartsFromRootInstance(a1) -- Line: 92; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("MeshPart") then
            v1[j.Name] = j
        end
    end

    return v1
end

local function checkLegOverlap(a1, a2)
    -- Line: 102
    -- upvalues: calculateBounds (val), Constants (val), BoundsDataUtils (val)
    -- upvalues: GetFStringUGCValidateAllowedLegOverlapMultiplier (val), ErrorSourceStrings (val)
    -- types: a2: table
    local v1 = calculateBounds(
        a2,
        {
            Constants.NAMED_R15_BODY_PARTS.LeftUpperLeg,
            Constants.NAMED_R15_BODY_PARTS.LeftLowerLeg,
            Constants.NAMED_R15_BODY_PARTS.LeftFoot,
        }
    )
    local v2 = BoundsDataUtils.calculateBoundsCenters(v1)
    local v3 = BoundsDataUtils.calculateBoundsDimensions(v1)
    local v4 = calculateBounds(
        a2,
        {
            Constants.NAMED_R15_BODY_PARTS.RightUpperLeg,
            Constants.NAMED_R15_BODY_PARTS.RightLowerLeg,
            Constants.NAMED_R15_BODY_PARTS.RightFoot,
        }
    )
    local v5 = BoundsDataUtils.calculateBoundsCenters(v4)
    local v6 = BoundsDataUtils.calculateBoundsDimensions(v4)

    if v2 and v3 and v5 and v6 then
        local v7 = v5.X - v2.X
        local v8 = (v3.X + v6.X) * 0.5 - v7

        if v8 <= 0 then
            return
        end

        local v9 = v3.X * GetFStringUGCValidateAllowedLegOverlapMultiplier.asNumber()
        local v10 = v6.X * GetFStringUGCValidateAllowedLegOverlapMultiplier.asNumber()

        if v9 < v8 or v10 < v8 then
            a1:fail(
                ErrorSourceStrings.Keys.LegsSeparated_LegsOverlap,
                {
                    overlap = string.format("%.2f", v8),
                    leftMax = string.format("%.2f", v9),
                    rightMax = string.format("%.2f", v10),
                }
            )
        end
    end
end

local function validateFullBodySeparation(a1, a2)
    -- Line: 140
    -- upvalues: getFFlagUGCValidateHeadAboveTorso (val), checkLegOverlap (val)
    -- upvalues: createAllBodyPartsFromRootInstance (val), buildEditableMeshesFromSharedData (val)
    -- upvalues: ValidationEnums (val), BoundsCalculator (val), ErrorSourceStrings (val)
    if getFFlagUGCValidateHeadAboveTorso() then
        local fullBodyPartsMetrics = a2.fullBodyPartsMetrics

        if fullBodyPartsMetrics and next(fullBodyPartsMetrics) then
            checkLegOverlap(a1, fullBodyPartsMetrics)
            return
        end

        return
    end

    local v1 = createAllBodyPartsFromRootInstance(a2.rootInstance)
    local v2 = buildEditableMeshesFromSharedData(a2)
    local v3, v4, v5 = BoundsCalculator.calculateIndividualFullBodyPartsData(
        v1,
        {
            isServer = a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.Backend,
            editableMeshes = v2,
        },
        nil,
        false
    )

    if not v3 then
        a1:fail(
            ErrorSourceStrings.Keys.LegsSeparated_BoundsCalculationFailed,
            {details = if not v4 then "Unknown error" else table.concat(v4, "; ")}
        )
        return
    end

    checkLegOverlap(a1, v5)
end

local function getAssetTypeFromUploadEnum(a1) -- Line: 167
    if a1.uploadEnum and a1.uploadEnum.assetType then
        return a1.uploadEnum.assetType
    end

    return nil
end

function v1.run(a1, a2)
    -- Line: 174
    -- upvalues: ValidationEnums (val), validateFullBodySeparation (val), validateAttachmentPosition (val)
    local assetType

    if a2.uploadCategory == ValidationEnums.UploadCategory.FULL_BODY then
        validateFullBodySeparation(a1, a2)
        return
    end

    if not (if not a2.uploadEnum then
        nil
    else
        if not a2.uploadEnum.assetType then nil else a2.uploadEnum.assetType) then
        return
    end

    if assetType ~= Enum.AssetType.RightLeg and assetType ~= Enum.AssetType.LeftLeg then
        return
    end

    validateAttachmentPosition(a1, a2.rootInstance, assetType)
end

return v1