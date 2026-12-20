-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.WrapTextureValid.WrapTextureValid
-- Decompile time: 6.37 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local WrapTargetCageUVReferenceValues = require(Parent.WrapTargetCageUVReferenceValues)
local createEditableInstancesForContext = require(Parent.util.createEditableInstancesForContext)
local getFFlagUGCValidationAllowFullVaas = require(Parent.flags.getFFlagUGCValidationAllowFullVaas)
local getFFlagUGCValidateTransitionMakeupBounds = require(Parent.flags.getFFlagUGCValidateTransitionMakeupBounds)
local u39 = {Publish = true, Backend = true, Internal = true, InExpServer = true}
local u40 = {InExpServer = true, InExpClient = true}
local u44 = Vector2.new(3.28941798, 0.313124001)
local u48 = Vector2.new(3.71058202, 0.734287024)

return {
    categories = {ValidationEnums.UploadCategory.MAKEUP},
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.consumerConfig,
    },
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 43
        -- upvalues: getFFlagUGCValidationAllowFullVaas (val), ValidationEnums (val), u39 (val), u40 (val)
        -- upvalues: createEditableInstancesForContext (val), ErrorSourceStrings (val), UGCValidationService (val)
        -- upvalues: WrapTargetCageUVReferenceValues (val), Constants (val)
        -- upvalues: getFFlagUGCValidateTransitionMakeupBounds (val), u44 (val), u48 (val)
        local rootInstance = a2.rootInstance
        local WrapTextureTransfer = rootInstance:FindFirstChildOfClass("WrapTextureTransfer")

        if WrapTextureTransfer == nil then
            error(string.format("WrapTextureTransfer child not found for %s", rootInstance.Name))
        end

        local consumerConfig = a2.consumerConfig
        local isVaaS = getFFlagUGCValidationAllowFullVaas() and consumerConfig.isVaaS
        local v1 = if not isVaaS then
            u39[consumerConfig.source] == true
        else
            consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend
        local v2 = u40[consumerConfig.source] == true

        a1:setReportingInstance(WrapTextureTransfer)

        local ReferenceCageMeshContent = WrapTextureTransfer.ReferenceCageMeshContent
        local v3 = false

        if ReferenceCageMeshContent.Uri ~= nil then
            v3 = ReferenceCageMeshContent.Uri ~= ""
        end

        local v4, v5 = createEditableInstancesForContext.getEditableInstanceInfo(ReferenceCageMeshContent, a2.consumerConfig.preloadedEditableMeshes, "EditableMesh", v2)

        if v4 and v5 and v5.instance then
            local instance = v5.instance
            local success, err = pcall(function()
                -- Line: 98
                -- upvalues: UGCValidationService (upval), WrapTargetCageUVReferenceValues (upval), instance (val)
                return UGCValidationService:ValidateEditableMeshUVValuesInReference(WrapTargetCageUVReferenceValues.Head, instance)
            end)

            if not success then
                if v1 then
                    a1:forceError((string.format("Failed to load UVs for '%s'. Make sure the UV map exists and try again.", (WrapTextureTransfer:GetFullName()))))
                end

                a1:fail(
                    ErrorSourceStrings.Keys.WrapTexture_FailedToLoadUV,
                    {instanceName = WrapTextureTransfer:GetFullName()}
                )

                return
            end

            if not err then
                a1:fail(
                    ErrorSourceStrings.Keys.WrapTexture_InvalidUV,
                    {instanceName = WrapTextureTransfer:GetFullName()}
                )
                return
            end

            local MAKEUP_INFO = Constants.MAKEUP_INFO
            local v6 = false

            if getFFlagUGCValidateTransitionMakeupBounds() then
                v6 = WrapTextureTransfer.UVMinBound:FuzzyEq(u44)
                    and WrapTextureTransfer.UVMaxBound:FuzzyEq(u48)
            end

            if not v6 then
                if not WrapTextureTransfer.UVMinBound:FuzzyEq(MAKEUP_INFO.WrapTextureTransferUVBounds.MinBound) then
                    a1:fail(
                        ErrorSourceStrings.Keys.WrapTexture_InvalidMinBound,
                        {
                            instanceName = WrapTextureTransfer:GetFullName(),
                            actual = tostring(WrapTextureTransfer.UVMinBound),
                            expected = tostring(MAKEUP_INFO.WrapTextureTransferUVBounds.MinBound),
                        }
                    )
                    return
                end

                if not WrapTextureTransfer.UVMaxBound:FuzzyEq(MAKEUP_INFO.WrapTextureTransferUVBounds.MaxBound) then
                    a1:fail(
                        ErrorSourceStrings.Keys.WrapTexture_InvalidMaxBound,
                        {
                            instanceName = WrapTextureTransfer:GetFullName(),
                            actual = tostring(WrapTextureTransfer.UVMaxBound),
                            expected = tostring(MAKEUP_INFO.WrapTextureTransferUVBounds.MaxBound),
                        }
                    )

                    if getFFlagUGCValidateTransitionMakeupBounds() then
                        return
                    end
                end
            end

            if getFFlagUGCValidateTransitionMakeupBounds() and v1 then
                if v6 then
                    a1:setTelemetryContext("makeupBounds=Old")
                    return
                end

                a1:setTelemetryContext("makeupBounds=New")
            end

            return
        end

        if not v3 then
            a1:fail(
                ErrorSourceStrings.Keys.WrapTexture_NoCage,
                {instanceName = WrapTextureTransfer:GetFullName()}
            )
            return
        end

        if v1 then
            a1:forceError((string.format("Failed to load ReferenceCageContent for %s", (WrapTextureTransfer:GetFullName()))))
        end

        a1:fail(
            ErrorSourceStrings.Keys.WrapTexture_FailedToLoadCage,
            {instanceName = WrapTextureTransfer:GetFullName()}
        )
    end,
}