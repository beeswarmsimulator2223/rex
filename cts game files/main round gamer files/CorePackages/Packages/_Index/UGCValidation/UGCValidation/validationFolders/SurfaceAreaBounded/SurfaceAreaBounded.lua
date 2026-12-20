-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.SurfaceAreaBounded.SurfaceAreaBounded
-- Decompile time: 2.20 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntMaxTotalSurfaceArea = require(Parent.flags.getFIntMaxTotalSurfaceArea)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 21
        -- upvalues: UGCValidationService (val), getFIntMaxTotalSurfaceArea (val), ErrorSourceStrings (val)
        local v1

        for i, j in a2.renderMeshesData do
            v1 = UGCValidationService:CalculateEditableMeshTotalSurfaceArea(j.editable, j.scale)

            if getFIntMaxTotalSurfaceArea() < v1 then
                a1:fail(
                    ErrorSourceStrings.Keys.MeshGeometry_SurfaceAreaExceeded,
                    {
                        meshName = i,
                        surfaceArea = string.format("%.2f", v1),
                        maxSurfaceArea = tostring((getFIntMaxTotalSurfaceArea())),
                    }
                )
            end
        end
    end,
}