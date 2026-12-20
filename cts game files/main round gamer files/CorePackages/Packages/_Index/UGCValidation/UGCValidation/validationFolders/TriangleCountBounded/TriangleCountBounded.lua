-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.TriangleCountBounded.TriangleCountBounded
-- Decompile time: 3.67 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntUGCValidateTriangleLimitTolerance = require(Parent.flags.getFIntUGCValidateTriangleLimitTolerance)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
}

local function runAccessoryCheck(a1, a2)
    -- Line: 22
    -- upvalues: Constants (val), UGCValidationService (val), ErrorSourceStrings (val)
    local EditableMeshTriCount
    local MAX_HAT_TRIANGLES = Constants.MAX_HAT_TRIANGLES

    for i, j in a2.renderMeshesData do
        EditableMeshTriCount = UGCValidationService:GetEditableMeshTriCount(j.editable)

        if MAX_HAT_TRIANGLES < EditableMeshTriCount then
            a1:fail(
                ErrorSourceStrings.Keys.MeshGeometry_TriangleCountExceeded,
                {
                    meshName = i,
                    triangleCount = tostring(EditableMeshTriCount),
                    maxTriangles = tostring(MAX_HAT_TRIANGLES),
                }
            )
        end
    end
end

local function runBodyPartCheck(a1, a2)
    -- Line: 38
    -- upvalues: Constants (val), UGCValidationService (val), getFIntUGCValidateTriangleLimitTolerance (val)
    -- upvalues: ErrorSourceStrings (val)
    local Name = a2.uploadEnum.assetType.Name
    local v1 = Constants.ASSET_RENDER_MESH_MAX_TRIANGLES[Name]

    if not v1 then
        return
    end

    local v2 = 0

    for i, j in a2.renderMeshesData do
        v2 = v2 + UGCValidationService:GetEditableMeshTriCount(j.editable)
    end

    if v1 + v1 * (getFIntUGCValidateTriangleLimitTolerance() / 100) < v2 then
        a1:fail(
            ErrorSourceStrings.Keys.MeshGeometry_TotalTriangleCountExceeded,
            {
                triangleCount = tostring(v2),
                assetTypeName = Name,
                maxTriangles = tostring(v1),
            }
        )
    end
end

function v1.run(a1, a2) -- Line: 64; upvalues: ValidationEnums (val), runBodyPartCheck (val), runAccessoryCheck (val)
    if a2.uploadCategory ~= ValidationEnums.UploadCategory.TORSO_AND_LIMBS
        and a2.uploadCategory ~= ValidationEnums.UploadCategory.DYNAMIC_HEAD then
        runAccessoryCheck(a1, a2)
        return
    end

    runBodyPartCheck(a1, a2)
end

return v1