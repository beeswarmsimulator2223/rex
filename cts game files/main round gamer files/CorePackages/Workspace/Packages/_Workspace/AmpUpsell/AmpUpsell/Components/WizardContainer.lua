-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.WizardContainer
-- Decompile time: 56.69 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local Enums = require(AmpUpsell.Common.Enums)
local ActionTypeEnum = Enums.ActionTypeEnum
local ActionStatusEnum = Enums.ActionStatusEnum
local AccessResponseEnum = Enums.AccessResponseEnum
local UserSettingsSettingNameEnum = Enums.UserSettingsSettingNameEnum

require(AmpUpsell.Common.Types)

local accountSettingsUpsellStringsFn = (require(AmpUpsell.Common.LocalizationStrings)).accountSettingsUpsellStringsFn
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local Cryo = require(Parent.Cryo)
local AnalyticsService = require(AmpUpsell.Analytics.AnalyticsService)
local sendModalActionEvent = require(AmpUpsell.Analytics.sendModalActionEvent)
local AmpApiProvider = require(AmpUpsell.Common.AmpApiProvider)
local AppScreens = require(AmpUpsell.Common.AppScreens)
local ErrorScreen = require(AmpUpsell.Components.ErrorScreen)
local useCompletionCallbackWithReturnPage = require(AmpUpsell.Common.useCompletionCallbackWithReturnPage)
local useApolloClient = (require(Parent.ApolloClient)).useApolloClient
local SharedFlags = require(Parent.SharedFlags)
local FFlagAmpWizardEntryPointEventCtxFallback = SharedFlags.FFlagAmpWizardEntryPointEventCtxFallback
local FFlagEnableAmpWizardDeepLink = SharedFlags.FFlagEnableAmpWizardDeepLink
local GetFFlagEnableAmpUpsellGql = require(AmpUpsell.Flags.GetFFlagEnableAmpUpsellGql)
local GetFFlagEnableAmpEmailUpsellSupport = require(AmpUpsell.Flags.GetFFlagEnableAmpEmailUpsellSupport)
local GetFFlagEnableAmpIDVUpsellSupport = require(AmpUpsell.Flags.GetFFlagEnableAmpIDVUpsellSupport)
local GetFFlagEnableAmpIDVUpsellPopOnCompletion = require(AmpUpsell.Flags.GetFFlagEnableAmpIDVUpsellPopOnCompletion)
local GetFFlagEnableAmpSubscriptionUpsell = require(AmpUpsell.Flags.GetFFlagEnableAmpSubscriptionUpsell)
local GetFFlagEnableAmpVPCPrologue = require(AmpUpsell.Flags.GetFFlagEnableAmpVPCPrologue)
local GetFFlagEnableAmpWizardInlineVPCForFAE = require(AmpUpsell.Flags.GetFFlagEnableAmpWizardInlineVPCForFAE)
local GetFFlagEnableAmpWizardVPCNavigationFix = require(AmpUpsell.Flags.GetFFlagEnableAmpWizardVPCNavigationFix)
local FFlagAmpWizardRetryKeepsNameSpace = require(AmpUpsell.Flags.FFlagAmpWizardRetryKeepsNameSpace)
local VPCPrologue = require(AmpUpsell.Components.Prologues.VPCPrologue)
local logEventOnceIfEnabled = (require(AmpUpsell.Common.LoggingUtils)).logEventOnceIfEnabled
local VPCApiProvider = require(AmpUpsell.Common.VPCApiProvider)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = (require(Parent.RoactServiceTags)).RoactNetworking
local VPCRequestTypeEnum = Enums.VPCRequestTypeEnum

local function VPCPrologueController(a1)
    -- Line: 93
    -- upvalues: React (val), AccessResponseEnum (val), Cryo (val), ActionStatusEnum (val), VPCPrologue (val)
    -- types: a1: table
    local options = a1.options
    return React.createElement(
        VPCPrologue,
        {
            recourseData = a1.recourseData,
            onConfirm = React.useCallback(
                function() -- Line: 96; upvalues: a1 (val), options (val)
                    local actionProps = a1.request.actionProps
                    a1.onDone()

                    if options and options.onConfirm then
                        options.onConfirm()
                    end

                    if a1.request.openUpsellFn then
                        a1.request.openUpsellFn(actionProps)
                    end
                end,
                {a1.request, a1.onDone, options}
            ),
            onCancel = React.useCallback(
                function()
                    -- Line: 107
                    -- upvalues: a1 (val), options (val), AccessResponseEnum (upval), Cryo (upval)
                    -- upvalues: ActionStatusEnum (upval)
                    a1.onDone()

                    if options and options.onCancel then
                        options.onCancel()
                    end

                    local handleCompletion = a1.handleCompletion
                    local Denied = AccessResponseEnum.Denied
                    local join = Cryo.Dictionary.join
                    local actionsTaken = a1.actionsTaken
                    local v1 = {}
                    v1[a1.request.action] = ActionStatusEnum.Cancelled

                    handleCompletion(Denied, join(actionsTaken, v1))
                end,
                {
                    a1.handleCompletion,
                    a1.actionsTaken,
                    a1.onDone,
                    a1.request,
                    options,
                }
            ),
            config = if not options then nil else options.config,
        }
    )
end

local function getSuccessfulActions(a1) -- Line: 126; upvalues: ActionStatusEnum (val); types: a1: table
    local v1 = {}

    for k, v in pairs(a1) do
        if v == ActionStatusEnum.Success then
            table.insert(v1, k)
        end
    end

    return v1
end

local function shouldUseVpcV2(a1, a2, a3)
    -- Line: 138
    -- upvalues: ActionTypeEnum (val)
    -- types: a1: function?, a2: table?
    local action = a3.action

    if a1 == nil then
        return false
    end

    if action ~= ActionTypeEnum.ParentConsent and action ~= ActionTypeEnum.ParentLink then
        return false
    end

    local parentConsentTypes = a3.parentConsentTypes

    if (if not parentConsentTypes then nil else parentConsentTypes[1]) == nil then
        return true
    end

    local v1 = true

    if a2 ~= nil then
        local v2
        v1 = table.find(a2, v2) == nil
    end

    return v1
end

return function(a1)
    -- Line: 157
    -- upvalues: useNavigation (val), FFlagAmpWizardEntryPointEventCtxFallback (val), AmpApiProvider (val)
    -- upvalues: AnalyticsService (val), useRoactService (val), RoactNetworking (val), React (val)
    -- upvalues: useApolloClient (val), useCompletionCallbackWithReturnPage (val), FFlagEnableAmpWizardDeepLink (val)
    -- upvalues: ActionTypeEnum (val), AppScreens (val), Cryo (val), ActionStatusEnum (val), AccessResponseEnum (val)
    -- upvalues: GetFFlagEnableAmpEmailUpsellSupport (val), GetFFlagEnableAmpIDVUpsellSupport (val)
    -- upvalues: GetFFlagEnableAmpIDVUpsellPopOnCompletion (val), GetFFlagEnableAmpWizardVPCNavigationFix (val)
    -- upvalues: logEventOnceIfEnabled (val), GetFFlagEnableAmpSubscriptionUpsell (val)
    -- upvalues: UserSettingsSettingNameEnum (val), GetFFlagEnableAmpVPCPrologue (val)
    -- upvalues: GetFFlagEnableAmpWizardInlineVPCForFAE (val), accountSettingsUpsellStringsFn (val)
    -- upvalues: GetFFlagEnableAmpUpsellGql (val), getSuccessfulActions (val), sendModalActionEvent (val)
    -- upvalues: VPCRequestTypeEnum (val), VPCApiProvider (val), VPCPrologueController (val), ErrorScreen (val)
    -- upvalues: FFlagAmpWizardRetryKeepsNameSpace (val), Loading (val), IconSize (val)
    -- types: a1: table
    local u2 = useNavigation()
    local featureName = a1.featureName
    local nameSpace = a1.nameSpace
    local recourseData = a1.recourseData
    local extraParameters = a1.extraParameters
    local entryPointEventCtx = if not FFlagAmpWizardEntryPointEventCtxFallback then
        a1.entryPointEventCtx
    else
        if a1.entryPointEventCtx == nil then
            "defaultLuaContext"
        else
            if a1.entryPointEventCtx ~= "" then a1.entryPointEventCtx else "defaultLuaContext"
    local openUpsells = a1.openUpsells
    local vpcV2Launcher = a1.vpcV2Launcher
    local vpcExcludedRequestTypes = a1.vpcExcludedRequestTypes
    local completionCallback = a1.completionCallback
    local metadata = a1.metadata
    local ampApiProvider = if not a1.ampApiProvider then AmpApiProvider else a1.ampApiProvider
    local analyticsService = if not a1.analyticsService then
        AnalyticsService.EventStream
    else
        a1.analyticsService
    local openAccountSettingsUpsell = if not a1.openAccountSettingsUpsell then
        u2.push
    else
        a1.openAccountSettingsUpsell
    local isInExperienceEntry = if not a1.isInExperienceEntry then false else a1.isInExperienceEntry
    local u43 = useRoactService(RoactNetworking)
    local u47, u48 = React.useState({})
    local v1, u53 = React.useState(false)
    local v2, u58 = React.useState(nil)
    local u62, u63 = React.useState(nil)
    local u65 = useApolloClient()
    local v3 = useCompletionCallbackWithReturnPage(u2, completionCallback, metadata)
    local u83 = if not FFlagEnableAmpWizardDeepLink then completionCallback else v3
    local useCallback = React.useCallback
    local v4 = {u2.pop, vpcV2Launcher, vpcExcludedRequestTypes}
    local u102 = useCallback(
        function(a1)
            -- Line: 194
            -- upvalues: vpcV2Launcher (val), vpcExcludedRequestTypes (val), ActionTypeEnum (upval), u2 (val)
            local v1
            local v2 = vpcExcludedRequestTypes
            local action = a1.action

            if vpcV2Launcher == nil then
                v1 = false
            elseif action == ActionTypeEnum.ParentConsent or action == ActionTypeEnum.ParentLink then
                local parentConsentTypes = a1.parentConsentTypes
                local v3 = if not parentConsentTypes then nil else parentConsentTypes[1]

                if v3 ~= nil then
                    v1 = true

                    if v2 ~= nil then
                        v1 = table.find(v2, v3) == nil
                    end
                else
                    v1 = true
                end
            else
                v1 = false
            end

            if not v1 then
                u2.pop()
            end
        end,
        v4
    )
    local v5 = {u47, u83, u102}
    local u140 = React.useCallback(
        function(a1_2, a2)
            -- Line: 201
            -- upvalues: ActionTypeEnum (upval), AppScreens (upval), u48 (val), Cryo (upval), u47 (val)
            -- upvalues: ActionStatusEnum (upval), u83 (val), AccessResponseEnum (upval)
            -- upvalues: GetFFlagEnableAmpEmailUpsellSupport (upval), GetFFlagEnableAmpIDVUpsellSupport (upval)
            -- upvalues: featureName (val), entryPointEventCtx (val), metadata (val)
            -- upvalues: GetFFlagEnableAmpIDVUpsellPopOnCompletion (upval), u2 (val), recourseData (val)
            -- upvalues: isInExperienceEntry (val), GetFFlagEnableAmpWizardVPCNavigationFix (upval), u102 (val)
            -- upvalues: a1 (val), logEventOnceIfEnabled (upval), GetFFlagEnableAmpSubscriptionUpsell (upval)
            local action = a2.action

            if action == ActionTypeEnum.Phone then
                return {
                    eventContext = "AmpUpsell",
                    origin = AppScreens.AmpWizardContainer,
                    onSuccess = function()
                        -- Line: 207
                        -- upvalues: u48 (upval), Cryo (upval), u47 (upval), ActionTypeEnum (upval)
                        -- upvalues: ActionStatusEnum (upval)
                        local v1 = u48
                        local join = Cryo.Dictionary.join
                        local v2 = u47
                        local v3 = {}
                        v3[ActionTypeEnum.Phone] = ActionStatusEnum.Success

                        v1(join(v2, v3))
                    end,
                    onFailure = function()
                        -- Line: 212
                        -- upvalues: u83 (upval), AccessResponseEnum (upval), Cryo (upval), u47 (upval)
                        -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval)
                        local v1 = u83
                        local Denied = AccessResponseEnum.Denied
                        local join = Cryo.Dictionary.join
                        local v2 = u47
                        local v3 = {}
                        v3[ActionTypeEnum.Phone] = ActionStatusEnum.Failure

                        v1(Denied, join(v2, v3))
                    end,
                    onCancelled = function()
                        -- Line: 218
                        -- upvalues: u83 (upval), AccessResponseEnum (upval), Cryo (upval), u47 (upval)
                        -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval)
                        local v1 = u83
                        local Denied = AccessResponseEnum.Denied
                        local join = Cryo.Dictionary.join
                        local v2 = u47
                        local v3 = {}
                        v3[ActionTypeEnum.Phone] = ActionStatusEnum.Cancelled

                        v1(Denied, join(v2, v3))
                    end,
                }
            end

            if GetFFlagEnableAmpEmailUpsellSupport() and action == ActionTypeEnum.AddedEmail then
                return {
                    eventContext = "AmpUpsell",
                    closeOnEmailUpdate = true,
                    addEmailOver13TextKey = "Feature.VerificationUpsell.Description.IDVerificationAddEmailText",
                    addEmailUnder13TextKey = "Feature.VerificationUpsell.Description.IDVerificationAddEmailText",
                    addEmailTitleKey = "Feature.VerificationUpsell.Heading.AddEmail",
                    successCallback = function(a1)
                        -- Line: 232
                        -- upvalues: u48 (upval), Cryo (upval), u47 (upval), ActionTypeEnum (upval)
                        -- upvalues: ActionStatusEnum (upval)
                        local v1 = u48
                        local join = Cryo.Dictionary.join
                        local v2 = u47
                        local v3 = {}
                        v3[ActionTypeEnum.Email] = ActionStatusEnum.Success

                        v1(join(v2, v3))
                    end,
                    failureCallback = function()
                        -- Line: 237
                        -- upvalues: u83 (upval), AccessResponseEnum (upval), Cryo (upval), u47 (upval)
                        -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval)
                        local v1 = u83
                        local Denied = AccessResponseEnum.Denied
                        local join = Cryo.Dictionary.join
                        local v2 = u47
                        local v3 = {}
                        v3[ActionTypeEnum.Phone] = ActionStatusEnum.Failure

                        v1(Denied, join(v2, v3))
                    end,
                    closeCentralOverlay = function() -- Line: 243
                    end,
                }
            end

            if GetFFlagEnableAmpIDVUpsellSupport() and action == ActionTypeEnum.GovernmentId then
                return {
                    featureName = featureName,
                    entryPointEventCtx = entryPointEventCtx,
                    metadata = metadata,
                    onSuccess = function()
                        -- Line: 250
                        -- upvalues: GetFFlagEnableAmpIDVUpsellPopOnCompletion (upval), u2 (upval), u48 (upval)
                        -- upvalues: Cryo (upval), u47 (upval), ActionTypeEnum (upval), ActionStatusEnum (upval)
                        if GetFFlagEnableAmpIDVUpsellPopOnCompletion() then
                            u2.pop()
                        end

                        local v1 = u48
                        local join = Cryo.Dictionary.join
                        local v2 = u47
                        local v3 = {}
                        v3[ActionTypeEnum.GovernmentId] = ActionStatusEnum.Success

                        v1(join(v2, v3))
                    end,
                    onFailure = function()
                        -- Line: 261
                        -- upvalues: GetFFlagEnableAmpIDVUpsellPopOnCompletion (upval), u2 (upval), u83 (upval)
                        -- upvalues: AccessResponseEnum (upval), Cryo (upval), u47 (upval), ActionTypeEnum (upval)
                        -- upvalues: ActionStatusEnum (upval)
                        if GetFFlagEnableAmpIDVUpsellPopOnCompletion() then
                            u2.pop()
                        end

                        local v1 = u83
                        local Denied = AccessResponseEnum.Denied
                        local join = Cryo.Dictionary.join
                        local v2 = u47
                        local v3 = {}
                        v3[ActionTypeEnum.GovernmentId] = ActionStatusEnum.Failure

                        v1(Denied, join(v2, v3))
                    end,
                    onCancelled = function()
                        -- Line: 273
                        -- upvalues: GetFFlagEnableAmpIDVUpsellPopOnCompletion (upval), u2 (upval), u83 (upval)
                        -- upvalues: AccessResponseEnum (upval), Cryo (upval), u47 (upval), ActionTypeEnum (upval)
                        -- upvalues: ActionStatusEnum (upval)
                        if GetFFlagEnableAmpIDVUpsellPopOnCompletion() then
                            u2.pop()
                        end

                        local v1 = u83
                        local Denied = AccessResponseEnum.Denied
                        local join = Cryo.Dictionary.join
                        local v2 = u47
                        local v3 = {}
                        v3[ActionTypeEnum.GovernmentId] = ActionStatusEnum.Cancelled

                        v1(Denied, join(v2, v3))
                    end,
                }
            end

            if action ~= ActionTypeEnum.ParentConsent and action ~= ActionTypeEnum.ParentLink then
                if action == ActionTypeEnum.AgeEstimation then
                    return {
                        featureName = featureName,
                        entryPointEventCtx = entryPointEventCtx,
                        metadata = metadata,
                        skipFacialAgeEstimationWebLinkModal = a1.skipFacialAgeEstimationWebLinkModal,
                        onSuccess = function()
                            -- Line: 325
                            -- upvalues: logEventOnceIfEnabled (upval), u2 (upval), u83 (upval)
                            -- upvalues: AccessResponseEnum (upval), Cryo (upval), u47 (upval), ActionTypeEnum (upval)
                            -- upvalues: ActionStatusEnum (upval)
                            logEventOnceIfEnabled("complete_flow_with_success")
                            u2.pop()

                            local v1 = u83
                            local Granted = AccessResponseEnum.Granted
                            local join = Cryo.Dictionary.join
                            local v2 = u47
                            local v3 = {}
                            v3[ActionTypeEnum.AgeEstimation] = ActionStatusEnum.Success

                            v1(Granted, join(v2, v3))
                        end,
                        onFailure = function()
                            -- Line: 336
                            -- upvalues: logEventOnceIfEnabled (upval), u2 (upval), u83 (upval)
                            -- upvalues: AccessResponseEnum (upval), Cryo (upval), u47 (upval), ActionTypeEnum (upval)
                            -- upvalues: ActionStatusEnum (upval)
                            logEventOnceIfEnabled("complete_flow_with_error")
                            u2.pop()

                            local v1 = u83
                            local Denied = AccessResponseEnum.Denied
                            local join = Cryo.Dictionary.join
                            local v2 = u47
                            local v3 = {}
                            v3[ActionTypeEnum.AgeEstimation] = ActionStatusEnum.Failure

                            v1(Denied, join(v2, v3))
                        end,
                        onCancel = function()
                            -- Line: 347
                            -- upvalues: logEventOnceIfEnabled (upval), u2 (upval), u83 (upval)
                            -- upvalues: AccessResponseEnum (upval), Cryo (upval), u47 (upval), ActionTypeEnum (upval)
                            -- upvalues: ActionStatusEnum (upval)
                            logEventOnceIfEnabled("complete_flow_with_cancel")
                            u2.pop()

                            local v1 = u83
                            local Denied = AccessResponseEnum.Denied
                            local join = Cryo.Dictionary.join
                            local v2 = u47
                            local v3 = {}
                            v3[ActionTypeEnum.AgeEstimation] = ActionStatusEnum.Cancelled

                            v1(Denied, join(v2, v3))
                        end,
                        onRetry = function()
                            -- Line: 358
                            -- upvalues: u2 (upval), u48 (upval), Cryo (upval), u47 (upval), ActionTypeEnum (upval)
                            -- upvalues: ActionStatusEnum (upval)
                            u2.pop()

                            local v1 = u48
                            local join = Cryo.Dictionary.join
                            local v2 = u47
                            local v3 = {}
                            v3[ActionTypeEnum.AgeEstimation] = ActionStatusEnum.RetryRequested

                            v1(join(v2, v3))
                        end,
                    }
                end

                if GetFFlagEnableAmpSubscriptionUpsell() and action == ActionTypeEnum.Subscription then
                    local v1 = recourseData
                    return {
                        purchaseUIOptions = v1 and v1.purchaseUIOptions,
                        surfaceName = v1 and v1.surfaceName,
                        surfaceContext = v1 and v1.surfaceContext,
                        analyticsContext = v1 and v1.analyticsContext,
                        onSuccess = function()
                            -- Line: 375
                            -- upvalues: u2 (upval), u83 (upval), AccessResponseEnum (upval), Cryo (upval), u47 (upval)
                            -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval)
                            u2.pop()

                            local v1 = u83
                            local Granted = AccessResponseEnum.Granted
                            local join = Cryo.Dictionary.join
                            local v2 = u47
                            local v3 = {}
                            v3[ActionTypeEnum.Subscription] = ActionStatusEnum.Success

                            v1(Granted, join(v2, v3))
                        end,
                        onFailure = function()
                            -- Line: 385
                            -- upvalues: u2 (upval), u83 (upval), AccessResponseEnum (upval), Cryo (upval), u47 (upval)
                            -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval)
                            u2.pop()

                            local v1 = u83
                            local Denied = AccessResponseEnum.Denied
                            local join = Cryo.Dictionary.join
                            local v2 = u47
                            local v3 = {}
                            v3[ActionTypeEnum.Subscription] = ActionStatusEnum.Failure

                            v1(Denied, join(v2, v3))
                        end,
                        onCancel = function()
                            -- Line: 395
                            -- upvalues: u2 (upval), u83 (upval), AccessResponseEnum (upval), Cryo (upval), u47 (upval)
                            -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval)
                            u2.pop()

                            local v1 = u83
                            local Denied = AccessResponseEnum.Denied
                            local join = Cryo.Dictionary.join
                            local v2 = u47
                            local v3 = {}
                            v3[ActionTypeEnum.Subscription] = ActionStatusEnum.Cancelled

                            v1(Denied, join(v2, v3))
                        end,
                    }
                end

                return {}
            end

            return {
                recourseAction = a2.action,
                parentConsentTypes = a2.parentConsentTypes,
                recourseData = recourseData,
                entryPointEventCtx = entryPointEventCtx,
                isInExperienceEntry = isInExperienceEntry,
                onCancel = function()
                    -- Line: 294
                    -- upvalues: GetFFlagEnableAmpWizardVPCNavigationFix (upval), u102 (upval), a2 (val), u83 (upval)
                    -- upvalues: AccessResponseEnum (upval), Cryo (upval), u47 (upval), action (val)
                    -- upvalues: ActionStatusEnum (upval)
                    if GetFFlagEnableAmpWizardVPCNavigationFix() then
                        u102(a2)
                    end

                    local v1 = u83
                    local Denied = AccessResponseEnum.Denied
                    local join = Cryo.Dictionary.join
                    local v2 = u47
                    local v3 = {}
                    v3[action] = ActionStatusEnum.Cancelled

                    v1(Denied, join(v2, v3))
                end,
                onSuccess = function()
                    -- Line: 303
                    -- upvalues: GetFFlagEnableAmpWizardVPCNavigationFix (upval), u102 (upval), a2 (val), u83 (upval)
                    -- upvalues: AccessResponseEnum (upval), Cryo (upval), u47 (upval), action (val)
                    -- upvalues: ActionStatusEnum (upval)
                    if GetFFlagEnableAmpWizardVPCNavigationFix() then
                        u102(a2)
                    end

                    local v1 = u83
                    local Denied = AccessResponseEnum.Denied
                    local join = Cryo.Dictionary.join
                    local v2 = u47
                    local v3 = {}
                    v3[action] = ActionStatusEnum.Success

                    v1(Denied, join(v2, v3))
                end,
                onRetryAmp = function()
                    -- Line: 312
                    -- upvalues: u102 (upval), a2 (val), u48 (upval), Cryo (upval), u47 (upval), action (val)
                    -- upvalues: ActionStatusEnum (upval)
                    u102(a2)

                    local v1 = u48
                    local join = Cryo.Dictionary.join
                    local v2 = u47
                    local v3 = {}
                    v3[action] = ActionStatusEnum.RetryRequested

                    v1(join(v2, v3))
                end,
            }
        end,
        v5
    )
    local v6 = {openUpsells, vpcV2Launcher, vpcExcludedRequestTypes}
    local u153 = React.useCallback(
        function(a1)
            -- Line: 416
            -- upvalues: vpcV2Launcher (val), vpcExcludedRequestTypes (val), ActionTypeEnum (upval)
            -- upvalues: UserSettingsSettingNameEnum (upval), openUpsells (val)
            local v1
            local v2 = vpcExcludedRequestTypes
            local action = a1.action

            if vpcV2Launcher == nil then
                v1 = false
            elseif action == ActionTypeEnum.ParentConsent or action == ActionTypeEnum.ParentLink then
                local parentConsentTypes = a1.parentConsentTypes
                local v3 = if not parentConsentTypes then nil else parentConsentTypes[1]

                if v3 ~= nil then
                    v1 = true

                    if v2 ~= nil then
                        v1 = table.find(v2, v3) == nil
                    end
                else
                    v1 = true
                end
            else
                v1 = false
            end

            if v1 then
                return vpcV2Launcher
            end

            local action_2 = a1.action

            if action_2 == ActionTypeEnum.UserSettings then
                local userSettings = a1.userSettings

                if userSettings
                    and userSettings.settingName == UserSettingsSettingNameEnum.AllowFacialAgeEstimation then
                    return nil
                end
            end

            return openUpsells[action_2]
        end,
        v6
    )
    local useCallback_4 = React.useCallback
    local v7 = {
        u47,
        u83,
        featureName,
        u140,
        u2.pop,
        openAccountSettingsUpsell,
        u153,
        a1.usePrologue,
        vpcV2Launcher,
        vpcExcludedRequestTypes,
        u63,
    }
    local u175 = useCallback_4(
        function(a1_2, a2)
            -- Line: 434
            -- upvalues: u53 (val), u153 (val), u140 (val), ActionTypeEnum (upval), a1 (val)
            -- upvalues: GetFFlagEnableAmpVPCPrologue (upval), vpcV2Launcher (val), vpcExcludedRequestTypes (val)
            -- upvalues: u58 (val), GetFFlagEnableAmpWizardInlineVPCForFAE (upval), UserSettingsSettingNameEnum (upval)
            -- upvalues: u63 (val), u83 (val), AccessResponseEnum (upval), u47 (val)
            -- upvalues: accountSettingsUpsellStringsFn (upval), openAccountSettingsUpsell (val), featureName (val)
            -- upvalues: u2 (val), Cryo (upval), ActionStatusEnum (upval)
            -- types: a2: table?
            if a2 ~= nil and #a2 ~= 0 then
                local v1
                local v2 = a2[1]
                local action = v2.action
                local v3 = u153(v2)

                if v3 == nil then
                    if GetFFlagEnableAmpWizardInlineVPCForFAE() and action == ActionTypeEnum.UserSettings then
                        local userSettings = v2.userSettings

                        if userSettings
                            and userSettings.settingName
                                == UserSettingsSettingNameEnum.AllowFacialAgeEstimation then
                            u63(v2)
                            return
                        end
                    end

                    if action == ActionTypeEnum.Subscription then
                        u83(AccessResponseEnum.Denied, u47)
                        return
                    end

                    v1 = accountSettingsUpsellStringsFn(v2)

                    if not v1 then
                        u83(AccessResponseEnum.Error, u47)
                        return
                    end

                    openAccountSettingsUpsell({
                        featureName = featureName,
                        localizationStrings = v1,
                        onCloseModal = function()
                            -- Line: 483
                            -- upvalues: u2 (upval), u83 (upval), AccessResponseEnum (upval), Cryo (upval), u47 (upval)
                            -- upvalues: action (val), ActionStatusEnum (upval)
                            u2.pop()

                            local v1 = u83
                            local Denied = AccessResponseEnum.Denied
                            local join = Cryo.Dictionary.join
                            local v2 = u47
                            local v3 = {}
                            v3[action] = ActionStatusEnum.Cancelled

                            v1(Denied, join(v2, v3))
                        end,
                    })

                    return
                end

                v1 = u140(action, v2)
                local v4 = true

                if action ~= ActionTypeEnum.ParentConsent then
                    v4 = action == ActionTypeEnum.ParentLink
                end

                if a1.usePrologue and v4 and GetFFlagEnableAmpVPCPrologue() then
                    local v5
                    local v6 = vpcExcludedRequestTypes
                    local action_2 = v2.action

                    if vpcV2Launcher == nil then
                        v5 = false
                    elseif action_2 == ActionTypeEnum.ParentConsent
                        or action_2 == ActionTypeEnum.ParentLink then
                        local parentConsentTypes = v2.parentConsentTypes
                        local v7 = if not parentConsentTypes then nil else parentConsentTypes[1]

                        if v7 ~= nil then
                            v5 = true

                            if v6 ~= nil then
                                v5 = table.find(v6, v7) == nil
                            end
                        else
                            v5 = true
                        end
                    else
                        v5 = false
                    end

                    if not v5 then
                        u58({action = action, actionProps = v1, openUpsellFn = v3})
                        return
                    end
                end

                v3(v1)

                return
            end

            u53(true)
        end,
        v7
    )
    local v8 = {ampApiProvider, extraParameters, u83}
    local u197 = React.useCallback(
        function(a1, a2)
            -- Line: 505
            -- upvalues: u53 (val), logEventOnceIfEnabled (upval), GetFFlagEnableAmpUpsellGql (upval)
            -- upvalues: ampApiProvider (val), u65 (val), getSuccessfulActions (upval), u47 (val), extraParameters (val)
            -- upvalues: AccessResponseEnum (upval), u175 (val), u83 (val)
            u53(false)
            logEventOnceIfEnabled("amp_feature_access_init")

            local v1 = if not GetFFlagEnableAmpUpsellGql() then
                ampApiProvider.upsellFeatureAccess(a1, getSuccessfulActions(u47), a2, extraParameters)
            else
                ampApiProvider.upsellFeatureAccessGql(u65, a1, getSuccessfulActions(u47), a2, extraParameters)

            if v1.access == AccessResponseEnum.Error then
                u53(true)
                return
            end

            if v1.access == AccessResponseEnum.Actionable then
                logEventOnceIfEnabled("amp_feature_access_actionable")
                u175(v1.recourse, v1.recourses)

                return
            end

            if v1.access == AccessResponseEnum.Granted then
                logEventOnceIfEnabled("amp_feature_access_granted")
                u83(AccessResponseEnum.Granted, u47)

                return
            end

            if v1.access ~= AccessResponseEnum.Denied then
                u83(AccessResponseEnum.Pending, u47)
                return
            end

            logEventOnceIfEnabled("amp_feature_access_denied")
            u83(AccessResponseEnum.Denied, u47)
        end,
        v8
    )
    local v9 = {analyticsService}

    React.useEffect(
        function()
            -- Line: 538
            -- upvalues: sendModalActionEvent (upval), analyticsService (val), AppScreens (upval), featureName (val)
            sendModalActionEvent(analyticsService, AppScreens.AmpWizardContainer, featureName, "Shown")
        end,
        v9
    )

    v9 = {u47, featureName, u197, nameSpace}
    React.useEffect(
        function() -- Line: 542; upvalues: u197 (val), featureName (val), nameSpace (val)
            u197(featureName, nameSpace)
        end,
        v9
    )

    v9 = {
        u62,
        u43,
        u140,
        openUpsells,
        recourseData,
        u153,
        vpcV2Launcher,
        vpcExcludedRequestTypes,
    }
    React.useEffect(
        function()
            -- Line: 549
            -- upvalues: GetFFlagEnableAmpWizardInlineVPCForFAE (upval), u62 (val), VPCRequestTypeEnum (upval)
            -- upvalues: u140 (val), Cryo (upval), recourseData (val), VPCApiProvider (upval), u43 (val)
            -- upvalues: ActionTypeEnum (upval), u153 (val), u53 (val), u63 (val), GetFFlagEnableAmpVPCPrologue (upval)
            -- upvalues: vpcV2Launcher (val), vpcExcludedRequestTypes (val), u58 (val)
            if GetFFlagEnableAmpWizardInlineVPCForFAE() and u62 ~= nil then
                local function faeRecourse(a1) -- Line: 556; upvalues: VPCRequestTypeEnum (upval)
                    return {action = a1, parentConsentTypes = {VPCRequestTypeEnum.UpdateUserSetting}}
                end

                local function buildFAEProps(a1)
                    -- Line: 565
                    -- upvalues: u140 (upval), Cryo (upval), recourseData (upval)
                    return Cryo.Dictionary.join(
                        u140(a1.action, a1),
                        {
                            recourseData = Cryo.Dictionary.join(
                                recourseData or {},
                                {allowFacialAgeEstimation = "Enabled"}
                            ),
                        }
                    )
                end

                ;((VPCApiProvider.getLinkedParentEmails(u43)):andThen(function(a1)
                    -- Line: 573
                    -- upvalues: ActionTypeEnum (upval), VPCRequestTypeEnum (upval), buildFAEProps (val), u153 (upval)
                    -- upvalues: u53 (upval), u63 (upval), GetFFlagEnableAmpVPCPrologue (upval), vpcV2Launcher (upval)
                    -- upvalues: vpcExcludedRequestTypes (upval), u58 (upval)
                    local ParentConsent = if not (0
                        < (a1.parentEmails and #a1.parentEmails or 0)) then
                        ActionTypeEnum.ParentLink
                    else
                        ActionTypeEnum.ParentConsent
                    local v1 = {
                        action = ParentConsent,
                        parentConsentTypes = {VPCRequestTypeEnum.UpdateUserSetting},
                    }
                    local v2 = buildFAEProps(v1)
                    local v3 = u153(v1)

                    if v3 == nil then
                        u53(true)
                        u63(nil)

                        return
                    end

                    if not GetFFlagEnableAmpVPCPrologue() then
                        v3(v2)
                    else
                        local v4
                        local v5 = vpcV2Launcher
                        local v6 = vpcExcludedRequestTypes
                        local action = v1.action

                        if v5 == nil then
                            v4 = false
                        elseif action == ActionTypeEnum.ParentConsent
                            or action == ActionTypeEnum.ParentLink then
                            local parentConsentTypes = v1.parentConsentTypes
                            local v7 = if not parentConsentTypes then nil else parentConsentTypes[1]

                            if v7 ~= nil then
                                v4 = true

                                if v6 ~= nil then
                                    v4 = table.find(v6, v7) == nil
                                end
                            else
                                v4 = true
                            end
                        else
                            v4 = false
                        end

                        if v4 then
                            v3(v2)
                        else
                            u58({action = ParentConsent, actionProps = v2, openUpsellFn = v3})
                        end
                    end

                    u63(nil)
                end)):catch(function(a1)
                    -- Line: 604
                    -- upvalues: ActionTypeEnum (upval), VPCRequestTypeEnum (upval), buildFAEProps (val), u153 (upval)
                    -- upvalues: u53 (upval), GetFFlagEnableAmpVPCPrologue (upval), vpcV2Launcher (upval)
                    -- upvalues: vpcExcludedRequestTypes (upval), u58 (upval), u63 (upval)
                    local v1 = {
                        action = ActionTypeEnum.ParentLink,
                        parentConsentTypes = {VPCRequestTypeEnum.UpdateUserSetting},
                    }
                    local v2 = buildFAEProps(v1)
                    local v3 = u153(v1)

                    if v3 == nil then
                        u53(true)
                    elseif not GetFFlagEnableAmpVPCPrologue() then
                        v3(v2)
                    else
                        local v4
                        local v5 = vpcV2Launcher
                        local v6 = vpcExcludedRequestTypes
                        local action = v1.action

                        if v5 == nil then
                            v4 = false
                        elseif action == ActionTypeEnum.ParentConsent
                            or action == ActionTypeEnum.ParentLink then
                            local parentConsentTypes = v1.parentConsentTypes
                            local v7 = if not parentConsentTypes then nil else parentConsentTypes[1]

                            if v7 ~= nil then
                                v4 = true

                                if v6 ~= nil then
                                    v4 = table.find(v6, v7) == nil
                                end
                            else
                                v4 = true
                            end
                        else
                            v4 = false
                        end

                        if v4 then
                            v3(v2)
                        else
                            u58({
                                action = ActionTypeEnum.ParentLink,
                                actionProps = v2,
                                openUpsellFn = v3,
                            })
                        end
                    end

                    u63(nil)
                end)
            end
        end,
        v9
    )

    if GetFFlagEnableAmpVPCPrologue() and v2 then
        return React.createElement(
            VPCPrologueController,
            {
                request = v2,
                recourseData = recourseData,
                handleCompletion = u83,
                actionsTaken = u47,
                options = a1.prologueOptions,
                onDone = function() -- Line: 645; upvalues: u58 (val)
                    u58(nil)
                end,
            }
        )
    end

    if v1 then
        return React.createElement(
            ErrorScreen,
            {
                featureName = featureName,
                onRetry = function()
                    -- Line: 654
                    -- upvalues: u53 (val), FFlagAmpWizardRetryKeepsNameSpace (upval), u197 (val), featureName (val)
                    -- upvalues: nameSpace (val)
                    u53(false)

                    if FFlagAmpWizardRetryKeepsNameSpace then
                        u197(featureName, nameSpace)
                        return
                    end

                    u197(featureName)
                end,
                onCancel = function() -- Line: 662; upvalues: u83 (val), AccessResponseEnum (upval), u47 (val)
                    u83(AccessResponseEnum.Denied, u47)
                end,
            }
        )
    end

    return React.createElement(
        Loading,
        {
            size = IconSize.Medium,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
    )
end