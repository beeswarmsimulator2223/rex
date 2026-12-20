-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.HSRMeshIdsMatch.HSRMeshIdsMatch
-- Decompile time: 4.31 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local getFFlagUGCValidateVersionedContentIds = require(Parent.flags.getFFlagUGCValidateVersionedContentIds)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local ParseContentIds = require(Parent.util.ParseContentIds)
local pcallDeferred = require(Parent.util.pcallDeferred)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.consumerConfig,
        ValidationEnums.SharedDataMember.hsrAssets,
    },
    expectedFailures = {},
}

local function validateHSRStructure(a1, a2, a3)
    -- Line: 28
    -- upvalues: ErrorSourceStrings (val)
    -- types: a1: table, a2: userdata
    if #a1 ~= 1 then
        a3:fail(
            ErrorSourceStrings.Keys.HSRAssetInvalidRoot,
            {InstancePath = a2:GetFullName()}
        )
        return nil
    end

    local v1 = a1[1]

    if not v1:IsA("HiddenSurfaceRemovalAsset") then
        a3:fail(
            ErrorSourceStrings.Keys.HSRAssetInvalidRoot,
            {InstancePath = a2:GetFullName()}
        )
        return nil
    end

    if not (#v1:GetDescendants() > 0) then
        return v1
    end

    a3:fail(
        ErrorSourceStrings.Keys.HSRAssetHasChildren,
        {InstancePath = a2:GetFullName()}
    )

    return nil
end

function v1.run(a1, a2)
    -- Line: 58
    -- upvalues: ValidationEnums (val), ErrorSourceStrings (val), getFFlagUGCValidateVersionedContentIds (val)
    -- upvalues: ParseContentIds (val), validateHSRStructure (val), pcallDeferred (val), UGCValidationService (val)
    local HSRAssetId, v1, v2, v3, v4, v5

    if a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.IEC then
        return
    end

    local v6 = a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.Backend
    local Descendants = a2.rootInstance:GetDescendants()

    table.insert(Descendants, a2.rootInstance)

    local v7 = nil
    local v8 = nil
    local v9, v10 = a1, a2

    for i, j in Descendants, v7, v8 do
        if j:IsA("WrapLayer") then
            HSRAssetId = j.HSRAssetId

            if not HSRAssetId then
                if v6 then
                    v9:fail(
                        ErrorSourceStrings.Keys.HSRAssetIdRequired,
                        {InstancePath = j:GetFullName()}
                    )
                end
            elseif HSRAssetId ~= "" then
                if not getFFlagUGCValidateVersionedContentIds() then
                    v1 = ParseContentIds.tryGetAssetIdFromContentId(HSRAssetId)
                else
                    v2, v3 = ParseContentIds.tryParseContentId(HSRAssetId)
                    v1 = if not v2 then nil else ParseContentIds.getReferenceKey(v2, v3)
                end

                if v1 then
                    v2 = v10.hsrAssets[v1]

                    if v2 then
                        local u80 = validateHSRStructure(v2, j, v9)

                        if u80 then
                            v4, v5 = pcallDeferred(
                                function() -- Line: 110; upvalues: UGCValidationService (upval), j (val), u80 (val)
                                    return UGCValidationService:ValidateHSRMeshIds(j, u80)
                                end,
                                {}
                            )

                            if not v4 then
                                v9:fail(
                                    ErrorSourceStrings.Keys.HSRMeshIdValidationError,
                                    {InstancePath = j:GetFullName()}
                                )
                            elseif not v5 then
                                v9:fail(
                                    ErrorSourceStrings.Keys.HSRMeshIdsMismatch,
                                    {InstancePath = j:GetFullName()}
                                )
                            end
                        end
                    end
                else
                    v9:fail(
                        ErrorSourceStrings.Keys.HSRAssetIdInvalidUrl,
                        {InstancePath = j:GetFullName()}
                    )
                end
            elseif v6 then
                v9:fail(
                    ErrorSourceStrings.Keys.HSRAssetIdRequired,
                    {InstancePath = j:GetFullName()}
                )
            end
        end
    end
end

return v1