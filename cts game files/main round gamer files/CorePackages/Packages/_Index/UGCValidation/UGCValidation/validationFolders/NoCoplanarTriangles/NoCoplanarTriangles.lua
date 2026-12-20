-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.NoCoplanarTriangles.NoCoplanarTriangles
-- Decompile time: 3.48 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local floatEquals = require(Parent.util.floatEquals)
local getFIntMaxCoplanarIntersectionsPercentage = require(Parent.flags.getFIntMaxCoplanarIntersectionsPercentage)
local getFFlagUGCValidateCoplanarTriTestBody = require(Parent.flags.getFFlagUGCValidateCoplanarTriTestBody)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 35
        -- upvalues: ValidationEnums (val), getFFlagUGCValidateCoplanarTriTestBody (val), floatEquals (val)
        -- upvalues: UGCValidationService (val), getFIntMaxCoplanarIntersectionsPercentage (val)
        -- upvalues: ErrorSourceStrings (val)
        local EditableMeshTriCount, editable, originalSize, scale, v1
        local uploadCategory = a2.uploadCategory
        local v2 = true

        if uploadCategory ~= ValidationEnums.UploadCategory.TORSO_AND_LIMBS then
            v2 = uploadCategory == ValidationEnums.UploadCategory.DYNAMIC_HEAD
        end

        if v2 and not getFFlagUGCValidateCoplanarTriTestBody() then
            return
        end

        for i, j in a2.renderMeshesData do
            editable = j.editable
            scale = j.scale
            originalSize = j.originalSize

            if not floatEquals(originalSize.X, 0)
                and not floatEquals(originalSize.Y, 0)
                and not floatEquals(originalSize.Z, 0) then
                EditableMeshTriCount = UGCValidationService:GetEditableMeshTriCount(editable)
                v1 = math.floor((getFIntMaxCoplanarIntersectionsPercentage()) / 100 * EditableMeshTriCount)

                if UGCValidationService:IsEditableMeshNumCoplanarIntersectionsOverLimit(editable, v1, scale, true) then
                    a1:fail(
                        ErrorSourceStrings.Keys.CoplanarTri_TooMany,
                        {
                            MeshName = i,
                            MaxIntersections = tostring(v1),
                            TriangleCount = tostring(EditableMeshTriCount),
                        }
                    )
                end
            end
        end
    end,
}