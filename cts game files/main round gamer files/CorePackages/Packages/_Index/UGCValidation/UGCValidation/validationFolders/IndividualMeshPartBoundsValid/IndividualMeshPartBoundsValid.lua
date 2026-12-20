-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.IndividualMeshPartBoundsValid.IndividualMeshPartBoundsValid
-- Decompile time: 4.10 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local ValidationRulesUtil = require(Parent.util.ValidationRulesUtil)
local getFFlagUGCValidateIndividualMeshPartBounds = require(Parent.flags.getFFlagUGCValidateIndividualMeshPartBounds)
local getEngineFeatureEngineUGCValidateMeshPartBoundsFromRules = require(Parent.flags.getEngineFeatureEngineUGCValidateMeshPartBoundsFromRules)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadEnum,
        ValidationEnums.SharedDataMember.renderMeshesData,
    },
    conditionalData = {},
    fflag = getFFlagUGCValidateIndividualMeshPartBounds,
    expectedFailures = {},
    prereqTests = {},
    run = function(a1, a2)
        -- Line: 28
        -- upvalues: getEngineFeatureEngineUGCValidateMeshPartBoundsFromRules (val), ValidationRulesUtil (val)
        -- upvalues: ErrorSourceStrings (val)
        local MeshPartBoundsMax, MeshPartBoundsMin, checkAxis, v1
        local rootInstance = a2.rootInstance
        local renderMeshesData = a2.renderMeshesData

        if not getEngineFeatureEngineUGCValidateMeshPartBoundsFromRules() then
            MeshPartBoundsMin = 0.05
            MeshPartBoundsMax = 4
        else
            local MeshRules = ValidationRulesUtil:getRules().MeshRules
            MeshPartBoundsMin = MeshRules.MeshPartBoundsMin
            MeshPartBoundsMax = MeshRules.MeshPartBoundsMax
        end

        for i, j in renderMeshesData do
            v1 = j.originalSize * j.scale

            function checkAxis(a1_2, a2)
                -- Line: 45
                -- upvalues: MeshPartBoundsMin (ref), a1 (val), ErrorSourceStrings (upval), i (val), rootInstance (val)
                -- upvalues: MeshPartBoundsMax (ref)
                -- types: a1_2: string, a2: number
                if a2 < MeshPartBoundsMin then
                    a1:fail(
                        ErrorSourceStrings.Keys.MeshPartBounds_TooSmall,
                        {
                            partName = i,
                            axis = a1_2,
                            currentSize = string.format("%.2f", a2),
                            minSize = string.format("%.2f", MeshPartBoundsMin),
                        },
                        rootInstance
                    )
                    return
                end

                if MeshPartBoundsMax < a2 then
                    a1:fail(
                        ErrorSourceStrings.Keys.MeshPartBounds_TooLarge,
                        {
                            partName = i,
                            axis = a1_2,
                            currentSize = string.format("%.2f", a2),
                            maxSize = string.format("%.2f", MeshPartBoundsMax),
                        },
                        rootInstance
                    )
                end
            end

            checkAxis("X", v1.X)
            checkAxis("Y", v1.Y)
            checkAxis("Z", v1.Z)
        end
    end,
}