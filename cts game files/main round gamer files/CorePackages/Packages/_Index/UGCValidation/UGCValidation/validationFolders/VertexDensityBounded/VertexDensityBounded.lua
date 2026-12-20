-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.VertexDensityBounded.VertexDensityBounded
-- Decompile time: 1.85 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntUGCValidationVertexDensityThreshold = require(Parent.flags.getFIntUGCValidationVertexDensityThreshold)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 18
        -- upvalues: UGCValidationService (val), getFIntUGCValidationVertexDensityThreshold (val)
        -- upvalues: ErrorSourceStrings (val)
        local EditableMeshMaxNearbyVerticesCollisions

        for i, j in a2.renderMeshesData do
            EditableMeshMaxNearbyVerticesCollisions = UGCValidationService:GetEditableMeshMaxNearbyVerticesCollisions(j.editable, j.scale)

            if getFIntUGCValidationVertexDensityThreshold() < EditableMeshMaxNearbyVerticesCollisions then
                a1:fail(
                    ErrorSourceStrings.Keys.MeshGeometry_VertexDensityExceeded,
                    {}
                )
            end
        end
    end,
}