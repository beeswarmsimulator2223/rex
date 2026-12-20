-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CageMeshDistanceBounded.CageMeshDistanceBounded
-- Decompile time: 2.88 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntUGCValidateCageMeshDistanceThreshold = require(Parent.flags.getFIntUGCValidateCageMeshDistanceThreshold)
local getFFlagUGCValidationEyebrowEyelashSupport = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashSupport)

return {
    categories = {ValidationEnums.UploadCategory.LAYERED_CLOTHING},
    requiredData = {
        ValidationEnums.SharedDataMember.renderMeshesData,
        ValidationEnums.SharedDataMember.innerCagesData,
        ValidationEnums.SharedDataMember.outerCagesData,
    },
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 22
        -- upvalues: getFFlagUGCValidationEyebrowEyelashSupport (val), UGCValidationService (val)
        -- upvalues: getFIntUGCValidateCageMeshDistanceThreshold (val), ErrorSourceStrings (val)
        local Handle, Handle_2, Handle_3, v1

        if not getFFlagUGCValidationEyebrowEyelashSupport() then
            Handle = a2.renderMeshesData.Handle

            if Handle == nil then
                return
            end

            Handle_2 = a2.innerCagesData.Handle
            Handle_3 = a2.outerCagesData.Handle

            if Handle_2 ~= nil and Handle_3 ~= nil then
                v1 = UGCValidationService:CalculateAverageEditableCageMeshDistance(Handle_2.editable, Handle_3.editable, Handle.editable, Handle_2.origin, Handle_3.origin)

                if not (getFIntUGCValidateCageMeshDistanceThreshold() < v1 * 100) and not (v1 < 0) then
                    return
                end

                if v1 < 0 then
                    a1:fail(
                        ErrorSourceStrings.Keys.CageMeshDistanceBounded_MeshOutsideCage,
                        {}
                    )
                    return
                end

                a1:fail(
                    ErrorSourceStrings.Keys.CageMeshDistanceBounded_DistanceTooHigh,
                    {distance = string.format("%.2f", v1)}
                )

                return
            end

            return
        end

        local assetType = a2.uploadEnum.assetType

        if assetType ~= Enum.AssetType.EyebrowAccessory
            and assetType ~= Enum.AssetType.EyelashAccessory then
            Handle = a2.renderMeshesData.Handle

            if Handle == nil then
                return
            end

            Handle_2 = a2.innerCagesData.Handle
            Handle_3 = a2.outerCagesData.Handle

            if Handle_2 ~= nil and Handle_3 ~= nil then
                v1 = UGCValidationService:CalculateAverageEditableCageMeshDistance(Handle_2.editable, Handle_3.editable, Handle.editable, Handle_2.origin, Handle_3.origin)

                if not (getFIntUGCValidateCageMeshDistanceThreshold() < v1 * 100) and not (v1 < 0) then
                    return
                end

                if v1 < 0 then
                    a1:fail(
                        ErrorSourceStrings.Keys.CageMeshDistanceBounded_MeshOutsideCage,
                        {}
                    )
                    return
                end

                a1:fail(
                    ErrorSourceStrings.Keys.CageMeshDistanceBounded_DistanceTooHigh,
                    {distance = string.format("%.2f", v1)}
                )
            end
        end
    end,
}