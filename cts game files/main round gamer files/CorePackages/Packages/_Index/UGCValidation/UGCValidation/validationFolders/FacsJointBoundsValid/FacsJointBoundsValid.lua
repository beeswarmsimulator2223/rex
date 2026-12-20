-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.FacsJointBoundsValid.FacsJointBoundsValid
-- Decompile time: 1.78 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntFacsJointMaximumDistRatioDirect = require(Parent.flags.getFIntFacsJointMaximumDistRatioDirect)
local getFIntFacsJointMaximumDistRatioAccumulated = require(Parent.flags.getFIntFacsJointMaximumDistRatioAccumulated)
local getEngineFeatureEngineUGCValidateFACSJointTransformsWithinBounds = require(Parent.flags.getEngineFeatureEngineUGCValidateFACSJointTransformsWithinBounds)

return {
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    prereqTests = {ValidationEnums.ValidationModule.DynamicHeadFacsPresent},
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 27
        -- upvalues: getEngineFeatureEngineUGCValidateFACSJointTransformsWithinBounds (val), UGCValidationService (val)
        -- upvalues: ErrorSourceStrings (val), getFIntFacsJointMaximumDistRatioDirect (val)
        -- upvalues: getFIntFacsJointMaximumDistRatioAccumulated (val)
        if not getEngineFeatureEngineUGCValidateFACSJointTransformsWithinBounds() then
            return
        end

        local Head = a2.renderMeshesData.Head
        local success, err = pcall(function() -- Line: 36; upvalues: UGCValidationService (upval), Head (val)
            return UGCValidationService:GetMaximalJointDistancesWithinFacs(Head.editable)
        end)

        if not success then
            a1:fail(ErrorSourceStrings.Keys.DynHead_JointBoundsCheckFailed)
            return
        end

        local v1, v2, v3, v4 = unpack(err)

        if getFIntFacsJointMaximumDistRatioDirect() / 100 < v1 then
            a1:fail(
                ErrorSourceStrings.Keys.DynHead_JointDirectExceeded,
                {actionName = v2}
            )
        end

        if getFIntFacsJointMaximumDistRatioAccumulated() / 100 < v3 then
            a1:fail(
                ErrorSourceStrings.Keys.DynHead_JointAccumulatedExceeded,
                {jointName = v4}
            )
        end
    end,
}