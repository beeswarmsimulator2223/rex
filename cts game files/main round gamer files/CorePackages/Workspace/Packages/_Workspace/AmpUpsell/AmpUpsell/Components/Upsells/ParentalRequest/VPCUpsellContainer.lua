-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.ParentalRequest.VPCUpsellContainer
-- Decompile time: 22.94 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local VPCApiProvider = require(AmpUpsell.Common.VPCApiProvider)
local AmpApiProvider = require(AmpUpsell.Common.AmpApiProvider)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local vpcConfirmationScreenStrings = require(AmpUpsell.Common.LocalizationStrings).vpcConfirmationScreenStrings
local vpcUpsellGatherEmailStrings = require(AmpUpsell.Common.LocalizationStrings).vpcUpsellGatherEmailStrings
local VPCErrorScreen = require(script.Parent.VPCErrorScreen)
local VPCConfirmationScreen = require(script.Parent.VPCConfirmationScreen)
local VPCNewParentUpsell = require(script.Parent.VPCNewParentUpsell)
local isStringEmail = require(Parent.AuthCommon).Utils.isStringEmail
local AppScreens = require(AmpUpsell.Common.AppScreens)
local GetFStringPrivacyPolicyLink = require(AmpUpsell.Flags.GetFStringPrivacyPolicyLink)
local useNavigation = require(Parent.Navigation).useNavigation
local Enums = require(AmpUpsell.Common.Enums)
local ActionTypeEnum = Enums.ActionTypeEnum
local VPCStepEnum = Enums.VPCStepEnum
local VPCRetryBehaviorEnum = Enums.VPCRetryBehaviorEnum
local getRetryBehaviorFromErrorCodeAndRetryNum = require(AmpUpsell.Common.VPCErrorUtils).getRetryBehaviorFromErrorCodeAndRetryNum
local AccessResponseEnum = Enums.AccessResponseEnum
local AuthAnalytics = require(Parent.AuthAnalytics)
local authMsgShown = AuthAnalytics.Events.authMsgShown
local authButtonClick = AuthAnalytics.Events.authButtonClick
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local vpcEventConstants = require(AmpUpsell.Common.EventConstants).vpcEventConstants
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local ArgCheck = require(Parent.ArgCheck)
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local GetFFlagEnableExternalBrowserForVPCPrivacyPolicy = require(AmpUpsell.Flags.GetFFlagEnableExternalBrowserForVPCPrivacyPolicy)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local FFlagLuaAppOdpRequestSentToast = (require(Parent.SharedFlags)).FFlagLuaAppOdpRequestSentToast

return function(a1)
    -- Line: 67
    -- upvalues: VPCApiProvider (val), AmpApiProvider (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: GetFFlagEnableExternalBrowserForVPCPrivacyPolicy (val), useAppPolicy (val), AppLinking (val)
    -- upvalues: React (val), ActionTypeEnum (val), VPCStepEnum (val), useLocalization (val)
    -- upvalues: vpcUpsellGatherEmailStrings (val), useNavigation (val), ArgCheck (val)
    -- upvalues: GetFStringPrivacyPolicyLink (val), AppScreens (val), isStringEmail (val)
    -- upvalues: FFlagLuaAppOdpRequestSentToast (val), AccessResponseEnum (val)
    -- upvalues: getRetryBehaviorFromErrorCodeAndRetryNum (val), VPCRetryBehaviorEnum (val), authMsgShown (val)
    -- upvalues: vpcEventConstants (val), VPCConfirmationScreen (val), vpcConfirmationScreenStrings (val)
    -- upvalues: authButtonClick (val), VPCNewParentUpsell (val), authFormInteraction (val), VPCErrorScreen (val)
    -- types: a1: table
    local onCancel = a1.onCancel
    local onSuccess = a1.onSuccess
    local vpcApiProvider = if not a1.vpcApiProvider then VPCApiProvider else a1.vpcApiProvider
    local ampApiProvider = if not a1.ampApiProvider then AmpApiProvider else a1.ampApiProvider
    local recourseAction = a1.recourseAction
    local recourseData = a1.recourseData
    local entryPointEventCtx = if not a1.entryPointEventCtx then "" else a1.entryPointEventCtx
    local parentConsentTypes = a1.parentConsentTypes
    local disablePortal = if not a1.disablePortal then false else a1.disablePortal
    local isInExperienceEntry = if not a1.isInExperienceEntry then false else a1.isInExperienceEntry
    local onRequestSent = a1.onRequestSent
    local analyticsSessionId = a1.analyticsSessionId
    local vpcEntryAnalytics = a1.vpcEntryAnalytics
    local u31 = useRoactService(RoactNetworking)
    local u39 = false
    local u43 = nil

    if GetFFlagEnableExternalBrowserForVPCPrivacyPolicy() then
        u39 = useAppPolicy(function(a1) -- Line: 87
            return a1.shouldUseExternalBrowserForDisclaimerLinks()
        end)
        u43 = useRoactService(AppLinking)
    end

    local u58, u59 = React.useState(if recourseAction ~= ActionTypeEnum.ParentLink then VPCStepEnum.AlreadyLinkedSendRequest else VPCStepEnum.NewParentLoading)
    local Unknown, Unknown_2 = React.useState("Unknown")
    local v1, u69 = React.useState({})
    local v2, u74 = React.useState(true)
    local u77 = useLocalization(vpcUpsellGatherEmailStrings)
    local v3, u82 = React.useState(false)
    local v4, u87 = React.useState("")
    local v5, u92 = React.useState("")
    local u94 = useNavigation()

    local function openExternalBrowser(a1, a2) -- Line: 109; upvalues: ArgCheck (upval)
        ArgCheck.isNotNil(a1, "linking")
        ArgCheck.isType(a2, "string", "url")
        a1:openURL(a2)
    end

    local function handleEmailInput(a1)
        -- Line: 130
        -- upvalues: u87 (val), isStringEmail (upval), u82 (val), u92 (val), u77 (val)
        -- types: a1: string
        u87(a1)

        if isStringEmail(a1) then
            u82(true)
            u92("")

            return
        end

        u82(false)

        if a1 == "" then
            u92("")
            return
        end

        u92(u77.errorText)
    end

    local u105, u106 = React.useState(0)
    local onRetryAmp = a1.onRetryAmp

    local function onRetryVPC()
        -- Line: 148
        -- upvalues: u106 (val), u105 (val), u69 (val), Unknown_2 (val), u87 (val), isStringEmail (upval), u82 (val)
        -- upvalues: u92 (val), u59 (val), recourseAction (val), ActionTypeEnum (upval), VPCStepEnum (upval)
        u106(u105 + 1)
        u69({})
        Unknown_2("Unknown")
        u87("")

        if not isStringEmail("") then
            u82(false)
        else
            u82(true)
        end

        u92("")
        u59(if recourseAction ~= ActionTypeEnum.ParentLink then VPCStepEnum.AlreadyLinkedSendRequest else VPCStepEnum.NewParentCollectEmail)
    end

    local function finishSuccessfulRequest(a1)
        -- Line: 162
        -- upvalues: u59 (val), VPCStepEnum (upval), FFlagLuaAppOdpRequestSentToast (upval), onRequestSent (val)
        u59(VPCStepEnum.RequestSent)

        if FFlagLuaAppOdpRequestSentToast and onRequestSent then
            pcall(onRequestSent, if not a1 then nil else a1.sessionId)
        end
    end

    local function getLinkedParentEmailsAndSendRequestToAllParents()
        -- Line: 169
        -- upvalues: vpcApiProvider (val), u31 (val), u69 (val), parentConsentTypes (val), recourseData (val)
        -- upvalues: analyticsSessionId (val), finishSuccessfulRequest (val), Unknown_2 (val), u59 (val)
        -- upvalues: VPCStepEnum (upval)
        ((vpcApiProvider.getLinkedParentEmails(u31)):andThen(function(a1) -- Line: 172; upvalues: u69 (upval)
            u69(a1.parentEmails)
        end)):catch(function(a1) -- Line: 175
        end)

        ;((vpcApiProvider.sendRequestToAllParents(u31, parentConsentTypes, recourseData, analyticsSessionId)):andThen(finishSuccessfulRequest)):catch(function(a1)
            -- Line: 180
            -- upvalues: Unknown_2 (upval), u59 (upval), VPCStepEnum (upval)
            Unknown_2(a1.code)
            u59(VPCStepEnum.Error)
        end)
    end

    local function sendRequestToNewParent(a1)
        -- Line: 186
        -- upvalues: vpcApiProvider (val), u31 (val), parentConsentTypes (val), recourseData (val)
        -- upvalues: analyticsSessionId (val), finishSuccessfulRequest (val), Unknown_2 (val), u59 (val)
        -- upvalues: VPCStepEnum (upval)
        ((vpcApiProvider.sendRequestToNewParent(u31, a1, parentConsentTypes, recourseData, analyticsSessionId)):andThen(finishSuccessfulRequest)):catch(function(a1)
            -- Line: 190
            -- upvalues: Unknown_2 (upval), u59 (upval), VPCStepEnum (upval)
            Unknown_2(a1.code)
            u59(VPCStepEnum.Error)
        end)
    end

    local function getIsChildSubjectToParentalControls()
        -- Line: 196
        -- upvalues: ampApiProvider (val), AccessResponseEnum (upval), u74 (val), u59 (val), VPCStepEnum (upval)
        local v1 = ampApiProvider.getFeatureAccess({"IsChildSubjectToParentalControls"})
        local v2 = true

        if v1.featureAccessList and v1.featureAccessList[1] then
            v2 = v1.featureAccessList[1].access ~= AccessResponseEnum.Denied
        end

        u74(v2)
        u59(VPCStepEnum.NewParentCollectEmail)
    end

    local v6 = {u105}

    React.useEffect(
        function()
            -- Line: 207
            -- upvalues: recourseAction (val), ActionTypeEnum (upval)
            -- upvalues: getLinkedParentEmailsAndSendRequestToAllParents (val)
            -- upvalues: getIsChildSubjectToParentalControls (val)
            if recourseAction == ActionTypeEnum.ParentConsent then
                getLinkedParentEmailsAndSendRequestToAllParents()
                return
            end

            if recourseAction == ActionTypeEnum.ParentLink then
                getIsChildSubjectToParentalControls()
            end
        end,
        v6
    )

    local u153 = React.useRef(nil)
    local u157 = React.useRef(false)
    local v7 = {u58, Unknown, u105, vpcEntryAnalytics}

    React.useEffect(
        function()
            -- Line: 217
            -- upvalues: vpcEntryAnalytics (val), u153 (val), u58 (val), VPCStepEnum (upval), u157 (val)
            -- upvalues: getRetryBehaviorFromErrorCodeAndRetryNum (upval), Unknown (val), u105 (val)
            -- upvalues: VPCRetryBehaviorEnum (upval)
            if vpcEntryAnalytics ~= nil and u153.current ~= u58 then
                u153.current = u58

                if u58 == VPCStepEnum.NewParentCollectEmail then
                    u157.current = false
                    vpcEntryAnalytics.remoteEmailShown()

                    return
                end

                if u58 == VPCStepEnum.RequestSent then
                    vpcEntryAnalytics.remoteRequestSent()
                    return
                end

                if u58 == VPCStepEnum.Error then
                    if (getRetryBehaviorFromErrorCodeAndRetryNum(Unknown, u105))
                        == VPCRetryBehaviorEnum.Success then
                        vpcEntryAnalytics.remoteRequestSent()
                        return
                    end

                    vpcEntryAnalytics.remoteRequestError(Unknown)
                end
            end
        end,
        v7
    )

    if u58 == VPCStepEnum.RequestSent then
        authMsgShown(entryPointEventCtx, "", vpcEventConstants.confirmationPageLoadField, "")
        return (React.createElement(
            VPCConfirmationScreen,
            {
                messageStrings = vpcConfirmationScreenStrings,
                parentEmails = v1,
                onAck = function()
                    -- Line: 241
                    -- upvalues: authButtonClick (upval), entryPointEventCtx (val), vpcEventConstants (upval)
                    -- upvalues: vpcEntryAnalytics (val), onSuccess (val)
                    authButtonClick(entryPointEventCtx, vpcEventConstants.confirmationPageButton)

                    if vpcEntryAnalytics then
                        vpcEntryAnalytics.remoteRequestOk()
                    end

                    onSuccess()
                end,
                onClose = if not vpcEntryAnalytics then
                    nil
                else
                    function()
                        -- Line: 249
                        -- upvalues: vpcEntryAnalytics (val), authButtonClick (upval), entryPointEventCtx (val)
                        -- upvalues: vpcEventConstants (upval), onSuccess (val)
                        vpcEntryAnalytics.remoteRequestClose()
                        authButtonClick(entryPointEventCtx, vpcEventConstants.confirmationPageButton)
                        onSuccess()
                    end,
                disablePortal = disablePortal,
                isInExperienceEntry = isInExperienceEntry,
            }
        ))
    end

    if u58 == VPCStepEnum.NewParentCollectEmail then
        authMsgShown(entryPointEventCtx, "", vpcEventConstants.collectEmailPageLoadField, "")
        return (React.createElement(
            VPCNewParentUpsell,
            {
                onCancel = function() -- Line: 261; upvalues: vpcEntryAnalytics (val), onCancel (val)
                    if vpcEntryAnalytics then
                        vpcEntryAnalytics.remoteRequestClose()
                    end

                    onCancel()
                end,
                onCollectEmailAndSendRequest = function(a1)
                    -- Line: 267
                    -- upvalues: authButtonClick (upval), entryPointEventCtx (val), vpcEventConstants (upval)
                    -- upvalues: vpcEntryAnalytics (val), u69 (val), u59 (val), VPCStepEnum (upval)
                    -- upvalues: sendRequestToNewParent (val)
                    authButtonClick(entryPointEventCtx, vpcEventConstants.collectEmailPageSubmitButton)

                    if vpcEntryAnalytics then
                        vpcEntryAnalytics.remoteEmailSubmit()
                    end

                    u69({a1})
                    u59(VPCStepEnum.NewParentSendRequest)
                    sendRequestToNewParent(a1)
                end,
                onTextChange = function(a1)
                    -- Line: 276
                    -- upvalues: authFormInteraction (upval), entryPointEventCtx (val), vpcEventConstants (upval)
                    -- upvalues: vpcEntryAnalytics (val), u157 (val), handleEmailInput (val)
                    authFormInteraction(entryPointEventCtx, vpcEventConstants.collectEmailPageInteractFormField)

                    if vpcEntryAnalytics and not u157.current and a1 ~= "" then
                        u157.current = true
                        vpcEntryAnalytics.remoteEmailEntered()
                    end

                    handleEmailInput(a1)
                end,
                canSendRequest = v3,
                textInput = v4,
                openPrivacyPolicyLink = function()
                    -- Line: 116
                    -- upvalues: GetFFlagEnableExternalBrowserForVPCPrivacyPolicy (upval), u39 (ref), u43 (ref)
                    -- upvalues: GetFStringPrivacyPolicyLink (upval), ArgCheck (upval), u94 (val), AppScreens (upval)
                    -- upvalues: u77 (val)
                    if GetFFlagEnableExternalBrowserForVPCPrivacyPolicy() and u39 then
                        local v1 = u43
                        local v2 = GetFStringPrivacyPolicyLink()

                        ArgCheck.isNotNil(v1, "linking")
                        ArgCheck.isType(v2, "string", "url")
                        v1:openURL(v2)

                        return
                    end

                    u94.navigate(
                        AppScreens.GenericWebPage,
                        {
                            detail = GetFStringPrivacyPolicyLink(),
                            extraProps = {
                                transitionAnimation = "SlideInFromBottom",
                                title = u77.privacyLinkText,
                            },
                        }
                    )
                end,
                errorText = v5,
                messageStrings = vpcUpsellGatherEmailStrings,
                isChildSubjectToParentalControls = v2,
                disablePortal = disablePortal,
                isInExperienceEntry = isInExperienceEntry,
            }
        ))
    end

    if u58 == VPCStepEnum.AlreadyLinkedSendRequest
        or u58 == VPCStepEnum.NewParentSendRequest
        or u58 == VPCStepEnum.NewParentLoading then
        return nil
    end

    authMsgShown(entryPointEventCtx, "", vpcEventConstants.errorPageLoadField, Unknown)

    return (React.createElement(
        VPCErrorScreen,
        {
            errorCode = Unknown,
            onRetryAmp = function()
                -- Line: 303
                -- upvalues: authButtonClick (upval), entryPointEventCtx (val), vpcEventConstants (upval)
                -- upvalues: vpcEntryAnalytics (val), onRetryAmp (val)
                authButtonClick(entryPointEventCtx, vpcEventConstants.errorPageRetryButton)

                if vpcEntryAnalytics then
                    vpcEntryAnalytics.remoteRequestRetry()
                end

                onRetryAmp()
            end,
            onRetryVPC = function()
                -- Line: 310
                -- upvalues: authButtonClick (upval), entryPointEventCtx (val), vpcEventConstants (upval)
                -- upvalues: vpcEntryAnalytics (val), onRetryVPC (val)
                authButtonClick(entryPointEventCtx, vpcEventConstants.errorPageRetryButton)

                if vpcEntryAnalytics then
                    vpcEntryAnalytics.remoteRequestRetry()
                end

                onRetryVPC()
            end,
            onCancel = function()
                -- Line: 317
                -- upvalues: authButtonClick (upval), entryPointEventCtx (val), vpcEventConstants (upval)
                -- upvalues: vpcEntryAnalytics (val), onCancel (val)
                authButtonClick(entryPointEventCtx, vpcEventConstants.errorPageCancelButton)

                if vpcEntryAnalytics then
                    vpcEntryAnalytics.remoteRequestCancel()
                end

                onCancel()
            end,
            onClose = if not vpcEntryAnalytics then
                nil
            else
                function()
                    -- Line: 325
                    -- upvalues: vpcEntryAnalytics (val), authButtonClick (upval), entryPointEventCtx (val)
                    -- upvalues: vpcEventConstants (upval), onCancel (val)
                    vpcEntryAnalytics.remoteRequestClose()
                    authButtonClick(entryPointEventCtx, vpcEventConstants.errorPageCancelButton)
                    onCancel()
                end,
            onSuccess = function()
                -- Line: 331
                -- upvalues: authButtonClick (upval), entryPointEventCtx (val), vpcEventConstants (upval)
                -- upvalues: vpcEntryAnalytics (val), onSuccess (val)
                authButtonClick(entryPointEventCtx, vpcEventConstants.confirmationPageButton)

                if vpcEntryAnalytics then
                    vpcEntryAnalytics.remoteRequestOk()
                end

                onSuccess()
            end,
            retryNum = u105,
            disablePortal = disablePortal,
            isInExperienceEntry = isInExperienceEntry,
        }
    ))
end