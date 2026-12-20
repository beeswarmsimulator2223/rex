-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Generic.VPCBlockContainer
-- Decompile time: 31.78 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local processTransfer = require(CurrencyTransfers.Actions.Send.processTransfer)
local acceptTransfer = require(CurrencyTransfers.Actions.Receive.acceptTransfer)
local initiateTransfer = require(CurrencyTransfers.Actions.Send.initiateTransfer)
local PromptState = require(CurrencyTransfers.Enums.PromptState)
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local TransferRetryOrigin = require(CurrencyTransfers.Enums.TransferRetryOrigin)
local AmpUpsell = require(Parent.AmpUpsell)
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local ActionTypeEnum = AmpUpsell.AmpEnums.ActionTypeEnum
local ActionStatusEnum = AmpUpsell.AmpEnums.ActionStatusEnum
local InExpAmpWizardController = AmpUpsell.InExpAmpWizardController
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local FFlagEnableCurrencyTransferWizardVPCPrologue = require(CurrencyTransfers.Flags.FFlagEnableCurrencyTransferWizardVPCPrologue)
local FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp = require(CurrencyTransfers.Flags.FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp)
local FFlagCurrencyTransferVpcUfoDirect = require(CurrencyTransfers.Flags.FFlagCurrencyTransferVpcUfoDirect)
local AmpWizardTransferConstants = require(CurrencyTransfers.Constants.AmpWizardTransferConstants)
local getCounterUserId = require(CurrencyTransfers.Utils.getCounterUserId)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)
local getTransferRequestInternalId = require(CurrencyTransfers.Utils.getTransferRequestInternalId)

local function isVpcRequestSubmitted(a1) -- Line: 64; upvalues: ActionTypeEnum (val), ActionStatusEnum (val)
    if type(a1) ~= "table" then
        return false
    end

    local v1 = true

    if a1[ActionTypeEnum.ParentConsent] ~= ActionStatusEnum.Success then
        v1 = a1[ActionTypeEnum.ParentLink] == ActionStatusEnum.Success
    end

    return v1
end

local function WizardPrologueOpener(a1) -- Line: 73; upvalues: React (val); types: a1: table
    local openAmpWizard = a1.openAmpWizard
    local u5 = React.useRef(false)
    local v1 = {openAmpWizard}

    React.useEffect(
        function() -- Line: 77; upvalues: u5 (val), openAmpWizard (val)
            if not u5.current then
                u5.current = true
                openAmpWizard()
            end

            return nil
        end,
        v1
    )

    return nil
end

return function(a1)
    -- Line: 88
    -- upvalues: useLocalization (val), TransferLocalizationKeys (val), useTransferStore (val)
    -- upvalues: FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp (val), useDispatch (val)
    -- upvalues: TransferOrigination (val), FFlagCurrencyTransferVpcUfoDirect (val), TransferDirection (val)
    -- upvalues: FFlagEnableCurrencyTransferWizardVPCPrologue (val), AmpUpsell (val), React (val)
    -- upvalues: logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val), SharedFlags (val)
    -- upvalues: logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val), PromptState (val)
    -- upvalues: getTransferRequestInternalId (val), getCounterUserId (val), ActionTypeEnum (val)
    -- upvalues: ActionStatusEnum (val), AccessResponseEnum (val), TransferRetryOrigin (val), acceptTransfer (val)
    -- upvalues: initiateTransfer (val), processTransfer (val), AmpWizardTransferConstants (val)
    -- upvalues: OpenAmpWizardContainer (val), InExpAmpWizardController (val), WizardPrologueOpener (val), Dialog (val)
    -- upvalues: DialogSize (val), Orientation (val), ButtonVariant (val)
    -- types: a1: table
    local u5 = useLocalization(TransferLocalizationKeys.Presets.VPCBlockContainer)
    local u7 = useTransferStore()
    local u11 = if not FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp then nil else useDispatch()
    local direction = a1.direction
    local triggerOnClose = u7.triggerOnClose
    local u18 = u7.getSelectedAmount(false)
    local u21 = u7.getTransferRetryOrigin(false)
    local u24 = u7.getTransferRequestId(false)
    local u32 = FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp

    if u32 then
        u32 = (u7.getTransferOrigination(false)) == TransferOrigination.InExperience
    end

    if FFlagCurrencyTransferVpcUfoDirect and not FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp then
        u32 = (u7.getTransferOrigination(false)) == TransferOrigination.InExperience
    end

    local AskParentBodySend = if direction ~= TransferDirection.Send then
        u5.AskParentBodyReceive
    else
        u5.AskParentBodySend
    local u58 = FFlagEnableCurrencyTransferWizardVPCPrologue

    if u58 then
        u58 = AmpUpsell.GetFFlagEnableAmpVPCPrologue()

        if u58 then
            u58 = AmpUpsell.GetFFlagEnableReusableVPCPrologue()
        end
    end

    local v1 = {u7}
    React.useEffect(
        function()
            -- Line: 113
            -- upvalues: logCurrencyTransferCounter (upval), u7 (val), CurrencyTransferTelemetry (upval)
            -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
            logCurrencyTransferCounter(
                u7,
                CurrencyTransferTelemetry.CurrencyTransferVPCBlockDialogShownCounter,
                {recourseSurface = "vpc"}
            )

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_block_shown)
            end

            return nil
        end,
        v1
    )

    local function logAskClicked()
        -- Line: 123
        -- upvalues: logCurrencyTransferCounter (upval), u7 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        logCurrencyTransferCounter(
            u7,
            CurrencyTransferTelemetry.CurrencyTransferVPCBlockAskClickedCounter,
            {recourseSurface = "vpc"}
        )

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_ask_clicked)
        end
    end

    local function logCancelClicked()
        -- Line: 132
        -- upvalues: logCurrencyTransferCounter (upval), u7 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        logCurrencyTransferCounter(
            u7,
            CurrencyTransferTelemetry.CurrencyTransferVPCBlockCancelClickedCounter,
            {recourseSurface = "vpc"}
        )

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_cancel_clicked)
        end
    end

    local u80 = nil

    if FFlagCurrencyTransferVpcUfoDirect then
        u80 = AmpUpsell.useVpcLauncher()
    end

    local function openAmpWizard()
        -- Line: 151
        -- upvalues: u58 (val), logCurrencyTransferCounter (upval), u7 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        -- upvalues: a1 (val), triggerOnClose (val), PromptState (upval), getTransferRequestInternalId (upval)
        -- upvalues: u24 (val), u18 (val), getCounterUserId (upval), direction (val)
        -- upvalues: FFlagCurrencyTransferVpcUfoDirect (upval), TransferDirection (upval), ActionTypeEnum (upval)
        -- upvalues: ActionStatusEnum (upval), AccessResponseEnum (upval), u21 (val), TransferRetryOrigin (upval)
        -- upvalues: acceptTransfer (upval), initiateTransfer (upval), processTransfer (upval), AmpUpsell (upval)
        -- upvalues: u80 (ref), AmpWizardTransferConstants (upval), u32 (ref)
        -- upvalues: FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp (upval), u5 (val), AskParentBodySend (val)
        -- upvalues: logAskClicked (val), logCancelClicked (val), u11 (val), OpenAmpWizardContainer (upval)
        -- upvalues: InExpAmpWizardController (upval)
        local v1

        if not u58 then
            logCurrencyTransferCounter(
                u7,
                CurrencyTransferTelemetry.CurrencyTransferVPCBlockAskClickedCounter,
                {recourseSurface = "vpc"}
            )

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_ask_clicked)
            end
        end

        if not a1.ampFeatureCheck then
            triggerOnClose()
            return
        end

        local v2 = u7.getPromptState(false)
        u7.setPreviousPromptState(v2)
        u7.setPromptState(PromptState.Hidden)

        local v3 = {
            transferType = "Robux",
            transferId = getTransferRequestInternalId(u24),
            robuxTransferAmount = tostring(u18 or 0),
        }
        local v4 = getCounterUserId(u7, direction)
        local v5 = nil

        if v4 then
            v5 = {{name = "targetUser", type = "UserId", value = tostring(v4)}}
        end

        if FFlagCurrencyTransferVpcUfoDirect then
            local function handleVpcSubmitted()
                -- Line: 180
                -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), u7 (upval)
                -- upvalues: RobuxTransferFlowEventName (upval), direction (upval), TransferDirection (upval)
                if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                    logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_submitted)
                end

                if SharedFlags.FFlagSduiOpenIncomingTransferUpsellAction
                    and direction == TransferDirection.Receive then
                    u7.triggerOnPromptOptimisticHide()
                end
            end

            local VPCRequestTypeEnum = AmpUpsell.AmpEnums.VPCRequestTypeEnum
            local v6 = u80
            local v7 = {}
            local v8 = {}
            local ReceiveTransfer = if direction ~= TransferDirection.Receive then
                VPCRequestTypeEnum.SendTransfer
            else
                VPCRequestTypeEnum.ReceiveTransfer
            v8.requestType = ReceiveTransfer
            v8.requestDetails = v3
            v7.request = v8
            v7.surface = AmpWizardTransferConstants.ENTRY_POINT_EVENT_CTX
            v7.inExperience = u32
            v7.legacyUseStandalone = not FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp or u32
            v7.legacy = {
                featureName = a1.ampFeatureCheck,
                nameSpace = AmpWizardTransferConstants.NAMESPACE_NAME,
                recourseData = v3,
                entryPointEventCtx = AmpWizardTransferConstants.ENTRY_POINT_EVENT_CTX,
                extraParameters = v5,
                completionCallback = function(a1, a2)
                    -- Line: 190
                    -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval), SharedFlags (upval)
                    -- upvalues: logRobuxTransferFlowEvent (upval), u7 (upval), RobuxTransferFlowEventName (upval)
                    -- upvalues: direction (upval), TransferDirection (upval), AccessResponseEnum (upval), u21 (upval)
                    -- upvalues: TransferRetryOrigin (upval), acceptTransfer (upval), initiateTransfer (upval)
                    -- upvalues: processTransfer (upval), u18 (upval), triggerOnClose (upval)
                    -- types: a1: string
                    local v1

                    if type(a2) == "table" then
                        v1 = true

                        if a2[ActionTypeEnum.ParentConsent] ~= ActionStatusEnum.Success then
                            v1 = a2[ActionTypeEnum.ParentLink] == ActionStatusEnum.Success
                        end
                    else
                        v1 = false
                    end

                    if v1 then
                        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                            logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_submitted)
                        end

                        if SharedFlags.FFlagSduiOpenIncomingTransferUpsellAction
                            and direction == TransferDirection.Receive then
                            u7.triggerOnPromptOptimisticHide()
                        end
                    end

                    if a1 ~= AccessResponseEnum.Granted then
                        triggerOnClose()
                        return
                    end

                    v1 = u7.getPreviousPromptState(false)

                    if v1 then
                        u7.setPromptState(v1)
                    end

                    if u21 == TransferRetryOrigin.AcceptTransfer then
                        acceptTransfer(u7)
                        return
                    end

                    if u21 == TransferRetryOrigin.InitiateTransfer then
                        initiateTransfer(u7)
                        return
                    end

                    if u21 == TransferRetryOrigin.ProcessTransfer then
                        processTransfer(u7, u18 or 0)
                        return
                    end

                    if direction == TransferDirection.Receive then
                        acceptTransfer(u7)
                        return
                    end

                    processTransfer(u7, u18 or 0)
                end,
                usePrologue = if not u58 then nil else true,
                prologueOptions = if not u58 then
                    nil
                else
                    {
                        config = {
                            hideCancel = true,
                            actionOrientation = "Vertical",
                            hasBackdrop = true,
                            closeOnClickOutside = true,
                            onCloseCancels = true,
                            titleText = u5.AskParentTitle,
                            bodyText = AskParentBodySend,
                            confirmText = u5.Ask,
                        },
                        onConfirm = logAskClicked,
                        onCancel = logCancelClicked,
                    },
            }

            function v7.onComplete(a1)
                -- Line: 253
                -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), u7 (upval)
                -- upvalues: RobuxTransferFlowEventName (upval), direction (upval), TransferDirection (upval)
                -- upvalues: triggerOnClose (upval)
                if a1.reason == "Completed" then
                    if a1.outcome == "Done" or a1.outcome == "Success" then
                        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                            logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_submitted)
                        end

                        if SharedFlags.FFlagSduiOpenIncomingTransferUpsellAction
                            and direction == TransferDirection.Receive then
                            u7.triggerOnPromptOptimisticHide()
                        end
                    end
                end

                triggerOnClose()
            end

            v6(v7)

            return
        end

        if FFlagCurrencyTransferVPCUseAmpWizardContainerForInApp and not u32 then
            local ampFeatureCheck = a1.ampFeatureCheck
            local ENTRY_POINT_EVENT_CTX = AmpWizardTransferConstants.ENTRY_POINT_EVENT_CTX
            local NAMESPACE_NAME = AmpWizardTransferConstants.NAMESPACE_NAME
            v1 = if not u58 then nil else true
            local v9 = if not u58 then
                nil
            else
                {
                    config = {
                        hideCancel = true,
                        actionOrientation = "Vertical",
                        hasBackdrop = true,
                        closeOnClickOutside = true,
                        onCloseCancels = true,
                        titleText = u5.AskParentTitle,
                        bodyText = AskParentBodySend,
                        confirmText = u5.Ask,
                    },
                    onConfirm = logAskClicked,
                    onCancel = logCancelClicked,
                }

            u11(
                OpenAmpWizardContainer(
                    ampFeatureCheck,
                    function(a1, a2)
                        -- Line: 270
                        -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval), SharedFlags (upval)
                        -- upvalues: logRobuxTransferFlowEvent (upval), u7 (upval), RobuxTransferFlowEventName (upval)
                        -- upvalues: direction (upval), TransferDirection (upval), AccessResponseEnum (upval)
                        -- upvalues: u21 (upval), TransferRetryOrigin (upval), acceptTransfer (upval)
                        -- upvalues: initiateTransfer (upval), processTransfer (upval), u18 (upval)
                        -- upvalues: triggerOnClose (upval)
                        local v1

                        if type(a2) == "table" then
                            v1 = true

                            if a2[ActionTypeEnum.ParentConsent] ~= ActionStatusEnum.Success then
                                v1 = a2[ActionTypeEnum.ParentLink] == ActionStatusEnum.Success
                            end
                        else
                            v1 = false
                        end

                        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest and v1 then
                            logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_submitted)
                        end

                        if SharedFlags.FFlagSduiOpenIncomingTransferUpsellAction
                            and v1
                            and direction == TransferDirection.Receive then
                            u7.triggerOnPromptOptimisticHide()
                        end

                        if a1 ~= AccessResponseEnum.Granted then
                            triggerOnClose()
                            return
                        end

                        local v2 = u7.getPreviousPromptState(false)

                        if v2 then
                            u7.setPromptState(v2)
                        end

                        if u21 == TransferRetryOrigin.AcceptTransfer then
                            acceptTransfer(u7)
                            return
                        end

                        if u21 == TransferRetryOrigin.InitiateTransfer then
                            initiateTransfer(u7)
                            return
                        end

                        if u21 == TransferRetryOrigin.ProcessTransfer then
                            processTransfer(u7, u18 or 0)
                            return
                        end

                        if direction == TransferDirection.Receive then
                            acceptTransfer(u7)
                            return
                        end

                        processTransfer(u7, u18 or 0)
                    end,
                    v3,
                    ENTRY_POINT_EVENT_CTX,
                    v5,
                    NAMESPACE_NAME,
                    nil,
                    nil,
                    nil,
                    v1,
                    v9
                )
            )

            return
        end

        local OpenAmpWizardContainerInExp = InExpAmpWizardController.OpenAmpWizardContainerInExp
        local ampFeatureCheck_2 = a1.ampFeatureCheck
        local ENTRY_POINT_EVENT_CTX_2 = AmpWizardTransferConstants.ENTRY_POINT_EVENT_CTX
        local NAMESPACE_NAME_2 = AmpWizardTransferConstants.NAMESPACE_NAME
        local v10 = if not u58 then nil else true
        v1 = if not u58 then
            nil
        else
            {
                config = {
                    hideCancel = true,
                    actionOrientation = "Vertical",
                    hasBackdrop = true,
                    closeOnClickOutside = true,
                    onCloseCancels = true,
                    titleText = u5.AskParentTitle,
                    bodyText = AskParentBodySend,
                    confirmText = u5.Ask,
                },
                onConfirm = logAskClicked,
                onCancel = logCancelClicked,
            }

        OpenAmpWizardContainerInExp(
            ampFeatureCheck_2,
            function(a1, a2)
                -- Line: 335
                -- upvalues: ActionTypeEnum (upval), ActionStatusEnum (upval), SharedFlags (upval)
                -- upvalues: logRobuxTransferFlowEvent (upval), u7 (upval), RobuxTransferFlowEventName (upval)
                -- upvalues: direction (upval), TransferDirection (upval), AccessResponseEnum (upval), u21 (upval)
                -- upvalues: TransferRetryOrigin (upval), acceptTransfer (upval), initiateTransfer (upval)
                -- upvalues: processTransfer (upval), u18 (upval), triggerOnClose (upval)
                local v1

                if type(a2) == "table" then
                    v1 = true

                    if a2[ActionTypeEnum.ParentConsent] ~= ActionStatusEnum.Success then
                        v1 = a2[ActionTypeEnum.ParentLink] == ActionStatusEnum.Success
                    end
                else
                    v1 = false
                end

                if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest and v1 then
                    logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_submitted)
                end

                if SharedFlags.FFlagSduiOpenIncomingTransferUpsellAction
                    and v1
                    and direction == TransferDirection.Receive then
                    u7.triggerOnPromptOptimisticHide()
                end

                if a1 ~= AccessResponseEnum.Granted then
                    triggerOnClose()
                    return
                end

                local v2 = u7.getPreviousPromptState(false)

                if v2 then
                    u7.setPromptState(v2)
                end

                if u21 == TransferRetryOrigin.AcceptTransfer then
                    acceptTransfer(u7)
                    return
                end

                if u21 == TransferRetryOrigin.InitiateTransfer then
                    initiateTransfer(u7)
                    return
                end

                if u21 == TransferRetryOrigin.ProcessTransfer then
                    processTransfer(u7, u18 or 0)
                    return
                end

                if direction == TransferDirection.Receive then
                    acceptTransfer(u7)
                    return
                end

                processTransfer(u7, u18 or 0)
            end,
            v3,
            ENTRY_POINT_EVENT_CTX_2,
            v5,
            NAMESPACE_NAME_2,
            nil,
            nil,
            nil,
            v10,
            v1
        )
    end

    if u58 then
        return (React.createElement(
            WizardPrologueOpener,
            {openAmpWizard = openAmpWizard}
        ))
    end

    return (React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            closeOnClickOutside = true,
            size = DialogSize.Small,
            onClose = function()
                -- Line: 141
                -- upvalues: logCurrencyTransferCounter (upval), u7 (val), CurrencyTransferTelemetry (upval)
                -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
                -- upvalues: triggerOnClose (val)
                logCurrencyTransferCounter(
                    u7,
                    CurrencyTransferTelemetry.CurrencyTransferVPCBlockCancelClickedCounter,
                    {recourseSurface = "vpc"}
                )

                if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                    logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.vpc_cancel_clicked)
                end

                triggerOnClose()
            end,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = u5.AskParentTitle}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                nil,
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = AskParentBodySend}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    orientation = Orientation.Vertical,
                    actions = {
                        {
                            text = u5.Ask,
                            variant = ButtonVariant.Emphasis,
                            onActivated = openAmpWizard,
                        },
                    },
                }
            ),
        }
    ))
end