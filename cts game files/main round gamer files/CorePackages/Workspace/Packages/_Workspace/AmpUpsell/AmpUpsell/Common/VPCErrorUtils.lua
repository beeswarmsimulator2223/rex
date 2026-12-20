-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.VPCErrorUtils
-- Decompile time: 4.39 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Enums = require(script.Parent.Enums)
local VPCErrorCategoriesEnum = Enums.VPCErrorCategoriesEnum
local VPCRetryBehaviorEnum = Enums.VPCRetryBehaviorEnum
local VPCErrorCodesEnum = Enums.VPCErrorCodesEnum
local vpcErrorCategoryToMessageStrings = (require(AmpUpsell.Common.LocalizationStrings)).vpcErrorCategoryToMessageStrings
local u18 = {}
u18[VPCErrorCodesEnum.InvalidEmailAddress] = VPCErrorCategoriesEnum.InvalidEmail
u18[VPCErrorCodesEnum.EmailNotUnique] = VPCErrorCategoriesEnum.InvalidEmail
u18[VPCErrorCodesEnum.LinkingIneligible] = VPCErrorCategoriesEnum.InvalidEmail
u18[VPCErrorCodesEnum.ParentAtLinkLimit] = VPCErrorCategoriesEnum.InvalidEmail
u18[VPCErrorCodesEnum.SenderFlooded] = VPCErrorCategoriesEnum.SenderFlooded
u18[VPCErrorCodesEnum.ReceiverFlooded] = VPCErrorCategoriesEnum.ReceiverFlooded
u18[VPCErrorCodesEnum.InvalidParameter] = VPCErrorCategoriesEnum.BadUserInput
u18[VPCErrorCodesEnum.UpdateUserSettingRequestInvalid] = VPCErrorCategoriesEnum.BadUserInput
u18[VPCErrorCodesEnum.AlreadyLinked] = VPCErrorCategoriesEnum.UserStateRecoursePathMismatch
u18[VPCErrorCodesEnum.ChildAtLinkLimit] = VPCErrorCategoriesEnum.UserStateRecoursePathMismatch
u18[VPCErrorCodesEnum.NoLinkedParents] = VPCErrorCategoriesEnum.UserStateRecoursePathMismatch
u18[VPCErrorCodesEnum.SenderFloodedRequestCreated] = VPCErrorCategoriesEnum.SenderFloodedRequestCreated
u18[VPCErrorCodesEnum.Unknown] = VPCErrorCategoriesEnum.InternalVPCError
u18[VPCErrorCodesEnum.ServiceUnavailable] = VPCErrorCategoriesEnum.InternalVPCError
u18[VPCErrorCodesEnum.IllegalState] = VPCErrorCategoriesEnum.InternalVPCError
u18[VPCErrorCodesEnum.InvalidUserID] = VPCErrorCategoriesEnum.GenericError
u18[VPCErrorCodesEnum.ConsentAlreadyApplied] = VPCErrorCategoriesEnum.GenericError
u18[VPCErrorCodesEnum.ConsentAlreadyRequestedConflictingData] = VPCErrorCategoriesEnum.ConflictingPendingConsent
u18[VPCErrorCodesEnum.ReceiverNotWhitelisted] = VPCErrorCategoriesEnum.GenericError
u18[VPCErrorCodesEnum.InvalidComplianceFeature] = VPCErrorCategoriesEnum.GenericError
u18[VPCErrorCodesEnum.ChildTooOld] = VPCErrorCategoriesEnum.GenericError
u18[VPCErrorCodesEnum.UserForgotten] = VPCErrorCategoriesEnum.GenericError
u18[VPCErrorCodesEnum.UnsupportedNotificationType] = VPCErrorCategoriesEnum.GenericError
u18[VPCErrorCodesEnum.UnsupportedRequestType] = VPCErrorCategoriesEnum.GenericError
u18[VPCErrorCodesEnum.ChildIneligibleForConsent] = VPCErrorCategoriesEnum.GenericError
local u69 = {}
u69[VPCErrorCategoriesEnum.InternalVPCError] = VPCRetryBehaviorEnum.RetryVPC
u69[VPCErrorCategoriesEnum.InvalidEmail] = VPCRetryBehaviorEnum.RetryVPC
u69[VPCErrorCategoriesEnum.Flooded] = VPCRetryBehaviorEnum.NoRetry
u69[VPCErrorCategoriesEnum.SenderFlooded] = VPCRetryBehaviorEnum.NoRetry
u69[VPCErrorCategoriesEnum.ReceiverFlooded] = VPCRetryBehaviorEnum.NoRetry
u69[VPCErrorCategoriesEnum.BadUserInput] = VPCRetryBehaviorEnum.NoRetry
u69[VPCErrorCategoriesEnum.UserStateRecoursePathMismatch] = VPCRetryBehaviorEnum.RetryAMP
u69[VPCErrorCategoriesEnum.SenderFloodedRequestCreated] = VPCRetryBehaviorEnum.Success
u69[VPCErrorCategoriesEnum.GenericError] = VPCRetryBehaviorEnum.NoRetry
u69[VPCErrorCategoriesEnum.ConflictingPendingConsent] = VPCRetryBehaviorEnum.NoRetry

return {
    getStringsFromErrorCodeAndRetryNum = function(a1, a2)
        -- Line: 69
        -- upvalues: VPCErrorCodesEnum (val), u18 (val), VPCErrorCategoriesEnum (val)
        -- upvalues: vpcErrorCategoryToMessageStrings (val)
        -- types: a1: string, a2: number
        if a2 >= 4 then
            a1 = VPCErrorCodesEnum.SenderFlooded
        end

        local GenericError = u18[a1]

        if GenericError == nil then
            GenericError = VPCErrorCategoriesEnum.GenericError
        end

        return vpcErrorCategoryToMessageStrings[GenericError]
    end,
    getRetryBehaviorFromErrorCodeAndRetryNum = function(a1, a2)
        -- Line: 55
        -- upvalues: VPCErrorCodesEnum (val), u18 (val), VPCErrorCategoriesEnum (val), u69 (val)
        -- types: a1: string, a2: number
        if a2 >= 4 then
            a1 = VPCErrorCodesEnum.SenderFlooded
        end

        local GenericError = u18[a1]

        if GenericError == nil then
            GenericError = VPCErrorCategoriesEnum.GenericError
        end

        return u69[GenericError]
    end,
    VPCErrorCategoriesEnum = VPCErrorCategoriesEnum,
    VPCRetryBehaviorEnum = VPCRetryBehaviorEnum,
}