-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.LCWithinRenderBounds.LCWithinRenderBounds
-- Decompile time: 2.62 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getEngineFeatureEngineUGCValidationLCOOB = require(Parent.flags.getEngineFeatureEngineUGCValidationLCOOB)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 20
        -- upvalues: getEngineFeatureEngineUGCValidationLCOOB (val), ErrorSourceStrings (val)
        -- upvalues: UGCValidationService (val)
        if a2.consumerConfig.consumerEnv == "IEC" then
            return
        end

        local rootInstance = a2.rootInstance

        if not getEngineFeatureEngineUGCValidationLCOOB() then
            a1:fail(
                ErrorSourceStrings.Keys.LCWithinRenderBounds_EngineFeatureDisabled,
                {accessoryName = rootInstance.Name}
            )
            return
        end

        local Handle = rootInstance:FindFirstChild("Handle")

        if not Handle then
            a1:fail(
                ErrorSourceStrings.Keys.LCWithinRenderBounds_NoHandle,
                {accessoryName = rootInstance.Name}
            )
            return
        end

        local WrapLayer = Handle:FindFirstChildWhichIsA("WrapLayer")

        if not WrapLayer then
            a1:fail(
                ErrorSourceStrings.Keys.LCWithinRenderBounds_NoWrapLayer,
                {accessoryName = rootInstance.Name}
            )
            return
        end

        if WrapLayer.MaxSize ~= Vector3.new(0, 0, 0) then
            a1:fail(
                ErrorSourceStrings.Keys.LCWithinRenderBounds_NonZeroMaxSize,
                {}
            )
            return
        end

        if WrapLayer.Offset ~= Vector3.new(0, 0, 0) then
            a1:fail(
                ErrorSourceStrings.Keys.LCWithinRenderBounds_NonZeroOffset,
                {}
            )
            return
        end

        if UGCValidationService:IsDeformedLayeredClothingOutOfRenderBounds(rootInstance) then
            a1:fail(
                ErrorSourceStrings.Keys.LCWithinRenderBounds_OutOfBounds,
                {accessoryName = rootInstance.Name}
            )
        end
    end,
}