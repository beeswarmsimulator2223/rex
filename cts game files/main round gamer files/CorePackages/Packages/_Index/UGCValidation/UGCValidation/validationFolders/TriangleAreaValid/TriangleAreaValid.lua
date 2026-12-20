-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.TriangleAreaValid.TriangleAreaValid
-- Decompile time: 2.58 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    conditionalData = {ValidationEnums.SharedDataMember.outerCagesData},
    expectedFailures = {},
}

local function checkTriangleArea(a1, a2, a3)
    -- Line: 18
    -- upvalues: UGCValidationService (val), ErrorSourceStrings (val)
    -- types: a2: userdata, a3: string
    if not UGCValidationService:ValidateEditableMeshTriangleArea(a2) then
        a1:fail(
            ErrorSourceStrings.Keys.MeshGeometry_ZeroAreaTriangle,
            {meshName = a3}
        )
    end
end

function v1.run(a1, a2) -- Line: 28; upvalues: UGCValidationService (val), ErrorSourceStrings (val)
    for i, j in a2.renderMeshesData do
        if not UGCValidationService:ValidateEditableMeshTriangleArea(j.editable) then
            a1:fail(
                ErrorSourceStrings.Keys.MeshGeometry_ZeroAreaTriangle,
                {meshName = i}
            )
        end
    end

    if a2.outerCagesData then
        local editable, v1

        for k, n in a2.outerCagesData do
            editable = n.editable
            v1 = k .. "OuterCage"

            if not UGCValidationService:ValidateEditableMeshTriangleArea(editable) then
                a1:fail(
                    ErrorSourceStrings.Keys.MeshGeometry_ZeroAreaTriangle,
                    {meshName = v1}
                )
            end
        end
    end
end

return v1