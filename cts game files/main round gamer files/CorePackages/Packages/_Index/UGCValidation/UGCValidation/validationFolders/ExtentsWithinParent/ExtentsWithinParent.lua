-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.ExtentsWithinParent.ExtentsWithinParent
-- Decompile time: 7.08 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local BoundsCalculator = require(Parent.util.BoundsCalculator)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)
local getFFlagUGCValidateHeadAboveTorso = require(Parent.flags.getFFlagUGCValidateHeadAboveTorso)
local SharedDataMember = ValidationEnums.SharedDataMember
local v1 = {categories = {ValidationEnums.UploadCategory.TORSO_AND_LIMBS}}

if getFFlagUGCValidateHeadAboveTorso() then
    table.insert(v1.categories, ValidationEnums.UploadCategory.FULL_BODY)
end

v1.requiredData = {
    ValidationEnums.SharedDataMember.rootInstance,
    ValidationEnums.SharedDataMember.uploadEnum,
}
v1.conditionalData = {SharedDataMember.renderMeshesData}

if getFFlagUGCValidateHeadAboveTorso() then
    table.insert(v1.conditionalData, SharedDataMember.fullBodyPartsMetrics)
end

v1.expectedFailures = {}
local u66 = {
    [Enum.AssetType.Torso] = true,
    [Enum.AssetType.LeftArm] = true,
    [Enum.AssetType.RightArm] = true,
    [Enum.AssetType.RightLeg] = true,
    [Enum.AssetType.LeftLeg] = true,
}
local u77 = {UpperTorso = true}
local u79 = {[Enum.AssetType.LeftLeg] = true, [Enum.AssetType.RightLeg] = true}

local function validateBasedOnBBoxes(a1, a2, a3, a4, a5)
    -- Line: 52
    -- upvalues: ErrorSourceStrings (val)
    -- types: a1: userdata, a2: userdata, a3: table, a4: string
    local boundsData = a3[a1.Name].boundsData
    local boundsData_2 = a3[a2.Name].boundsData
    local v1 = true

    if boundsData_2.maxOverall
        and boundsData.maxOverall
        and boundsData.maxOverall.Y < boundsData_2.maxOverall.Y then
        a5:fail(
            ErrorSourceStrings.Keys.Extents_PartAboveParent,
            {lowerPart = a2.Name, upperPart = a1.Name, attachmentName = a4},
            a2
        )

        v1 = false
    end

    if boundsData.minOverall
        and boundsData_2.minOverall
        and boundsData.minOverall.Y < boundsData_2.minOverall.Y then
        a5:fail(
            ErrorSourceStrings.Keys.Extents_ParentBelowPart,
            {upperPart = a1.Name, lowerPart = a2.Name, attachmentName = a4},
            a1
        )

        v1 = false
    end

    return v1
end

local function validateBasedOnAttachmentYPos(a1, a2, a3, a4)
    -- Line: 84
    -- upvalues: R15plusUtils (val), getAttachmentCFrameInPartSpace (val), ErrorSourceStrings (val)
    -- types: a1: userdata, a2: userdata, a3: string
    local v1 = a2:FindFirstChild(a3, (R15plusUtils.checkFlagEnabledForAllowHrd()))
    local v2 = a1:FindFirstChild(a3, (R15plusUtils.checkFlagEnabledForAllowHrd()))

    if v1 and v2 then
        local Size = a2.Size
        local Size_2 = a1.Size
        local Position = getAttachmentCFrameInPartSpace(v1).Position
        local Position_2 = getAttachmentCFrameInPartSpace(v2).Position
        local Y = (Size / 2 - Position).Y
        local Y_2 = (Size / 2 + Position).Y
        local Y_3 = (Size_2 / 2 - Position_2).Y
        local Y_4 = (Size_2 / 2 + Position_2).Y

        if Y_3 < Y then
            a4:fail(
                ErrorSourceStrings.Keys.Extents_PartAboveParent,
                {lowerPart = a2.Name, upperPart = a1.Name, attachmentName = a3},
                a2
            )
        end

        if Y_2 < Y_4 then
            a4:fail(
                ErrorSourceStrings.Keys.Extents_ParentBelowPart,
                {upperPart = a1.Name, lowerPart = a2.Name, attachmentName = a3},
                a1
            )
        end
    end
end

local function validateHeadAboveTorso(a1, a2) -- Line: 124; upvalues: Constants (val), ErrorSourceStrings (val)
    local fullBodyPartsMetrics = a2.fullBodyPartsMetrics

    if fullBodyPartsMetrics and next(fullBodyPartsMetrics) then
        local v1 = fullBodyPartsMetrics[Constants.NAMED_R15_BODY_PARTS.Head]
        local v2 = fullBodyPartsMetrics[Constants.NAMED_R15_BODY_PARTS.UpperTorso]

        if v1 and v2 then
            local boundsData_2 = v1.boundsData
            local boundsData = v2.boundsData

            if boundsData_2.maxOverall
                and boundsData_2.minOverall
                and boundsData.maxOverall
                and boundsData.minOverall then
                local v3 = a2.rootInstance:FindFirstChild(Constants.NAMED_R15_BODY_PARTS.Head)

                if boundsData_2.minOverall.Y < boundsData.minOverall.Y then
                    a1:fail(
                        ErrorSourceStrings.Keys.Extents_ParentBelowPart,
                        {
                            upperPart = "Head",
                            lowerPart = "UpperTorso",
                            attachmentName = "NeckRigAttachment",
                        },
                        v3
                    )
                end

                local v4 = (boundsData_2.maxOverall.Y + boundsData_2.minOverall.Y) / 2
                local v5 = (boundsData_2.maxOverall.Z + boundsData_2.minOverall.Z) / 2
                local v6 = boundsData.maxOverall.Y < v4
                local v7 = v5 < boundsData.minOverall.Z

                if not v6 and not v7 then
                    a1:fail(
                        ErrorSourceStrings.Keys.Extents_HeadBelowTorso,
                        {},
                        v3
                    )
                end
            end
        end
    end
end

function v1.run(a1, a2)
    -- Line: 169
    -- upvalues: ValidationEnums (val), getFFlagUGCValidateHeadAboveTorso (val), validateHeadAboveTorso (val), u66 (val)
    -- upvalues: Constants (val), BoundsCalculator (val), u77 (val), validateBasedOnBBoxes (val), u79 (val)
    -- upvalues: validateBasedOnAttachmentYPos (val)
    local name, v1, v2, v3, v4, v5, v6, v7, v8

    if a2.uploadCategory == ValidationEnums.UploadCategory.FULL_BODY then
        if getFFlagUGCValidateHeadAboveTorso() then
            validateHeadAboveTorso(a1, a2)
        end

        return
    end

    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType

    if not u66[assetType] then
        return
    end

    local v9 = Constants.ASSET_TYPE_INFO[assetType]

    if not v9 then
        return
    end

    local renderMeshesData = a2.renderMeshesData

    if not renderMeshesData then
        return
    end

    v7, _, v8 = BoundsCalculator.calculateIndividualAssetPartsDataFromData(rootInstance, assetType, renderMeshesData)

    if not v7 then
        a1:fetchError("Failed to calculate asset bounds data for extents check on " .. assetType.Name)
        return
    end

    local v10 = a1

    for k, v in pairs(v9.subParts) do
        v1 = Constants.BODYPART_TO_PARENT[k]

        if v1 ~= nil then
            v2 = rootInstance:FindFirstChild(k)
            v3 = rootInstance:FindFirstChild(v1)

            if v2 and v3 then
                v4 = v3
                v5 = v2

                if u77[k] then
                    v4 = v2
                    v5 = v3
                end

                name = v.rigAttachmentToParent.name
                v6 = true

                if v8[v4.Name] and v8[v5.Name] then
                    v6 = validateBasedOnBBoxes(v4, v5, v8, name, v10)
                end

                if v6 and u79[assetType] then
                    validateBasedOnAttachmentYPos(v4, v5, name, v10)
                end
            end
        end
    end
end

return v1