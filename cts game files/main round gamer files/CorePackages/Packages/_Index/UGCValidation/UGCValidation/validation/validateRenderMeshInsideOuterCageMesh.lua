-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateRenderMeshInsideOuterCageMesh
-- Decompile time: 2.38 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local getFIntUGCValidateRenderMeshInsideOuterCageMeshThreshold = require(Parent.flags.getFIntUGCValidateRenderMeshInsideOuterCageMeshThreshold)

require(Parent.util.Types)

local pcallDeferred = require(Parent.util.pcallDeferred)

return function(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: pcallDeferred (val), UGCValidationService (val), Analytics (val)
    -- upvalues: getFIntUGCValidateRenderMeshInsideOuterCageMeshThreshold (val)
    -- types: a1: userdata
    local v1 = tick()
    local v2, v3 = pcallDeferred(
        function() -- Line: 28; upvalues: UGCValidationService (upval), a2 (val), a3 (val), a1 (val)
            return UGCValidationService:CalculateEditableMeshInsideMeshPercentage(a2.editableMesh, a3.editableMesh, a1.CageOrigin:Inverse(), (Vector3.new(1, 1, 1)))
        end,
        a4
    )

    if not v2 then
        local v4 = string.format("Failed to execute render mesh inside outer mesh check for '%s' and '%s'. Make sure the meshes exists and try again.", a2.fullName, a3.fullName)

        if a4.isServer then
            error(v4)
        end

        Analytics.reportFailure(Analytics.ErrorType.validateRenderMeshInsideOuterCageMesh_FailedToExecute, nil, a4)

        return false, {v4}
    end

    v3 = v3 * 100

    if v3 < getFIntUGCValidateRenderMeshInsideOuterCageMeshThreshold() then
        Analytics.reportFailure(Analytics.ErrorType.validateRenderMeshInsideOuterCageMesh_MaxOutsideCageMeshExceeded, nil, a4)
        return false,
            {
                string.format("Validation detected %d%% of the accessory is outside its outer cage. Make adjustments to have more of the accessory placed between the cages", 100 - math.floor(v3))
                    .. "[Read more](https://create.roblox.com/docs/art/validation-errors#cageInsideMesh)",
            }
    end

    Analytics.recordScriptTime(script.Name, v1, a4)

    return true
end