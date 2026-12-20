-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Flows.InExperienceTransferFlow
-- Decompile time: 6.48 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local TransferRobuxApp = require(CurrencyTransfers.Components.TransferRobuxApp)
local createTransferStore = require(CurrencyTransfers.Stores.createTransferStore)
local PromptState = require(CurrencyTransfers.Enums.PromptState)
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local GetFFlagCurrencyTransferUseBackendTransferLimits = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferUseBackendTransferLimits)
local FFlagShowRemainingTransfersForNonPlus = require(CurrencyTransfers.Flags.FFlagShowRemainingTransfersForNonPlus)
local TransferBenefitSource = require(CurrencyTransfers.Enums.TransferBenefitSource)
local handleTransferError = require(CurrencyTransfers.Actions.Send.handleTransferError)
local handleTransferBlock = require(CurrencyTransfers.Actions.Send.handleTransferBlock)
local FailureReason = require(CurrencyTransfers.Enums.FailureReason)
local ErrorTransferModel = require(CurrencyTransfers.Models.ErrorTransferModel)
local TransferRetryOrigin = require(CurrencyTransfers.Enums.TransferRetryOrigin)
local AmpWizardTransferConstants = require(CurrencyTransfers.Constants.AmpWizardTransferConstants)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)

return function(a1)
    -- Line: 85
    -- upvalues: createTransferStore (val), SharedFlags (val), HttpService (val), TransferDirection (val)
    -- upvalues: TransferOrigination (val), logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val)
    -- upvalues: logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val)
    -- upvalues: GetFFlagCurrencyTransferUseBackendTransferLimits (val), ErrorTransferModel (val), FailureReason (val)
    -- upvalues: AmpWizardTransferConstants (val), handleTransferBlock (val), TransferRetryOrigin (val)
    -- upvalues: handleTransferError (val), React (val), TransferRobuxApp (val)
    -- upvalues: FFlagShowRemainingTransfersForNonPlus (val), TransferBenefitSource (val), PromptState (val)
    -- types: a1: table
    local initiateResponse = a1.initiateResponse
    assert(type(initiateResponse) == "table", "[InExperienceTransferFlow] initiateResponse must be a table")

    local v1 = createTransferStore()

    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
        v1.setTransferClientSessionId(HttpService:GenerateGUID(false))
    end

    v1.setDirection(TransferDirection.Send)
    v1.setTransferOrigination(TransferOrigination.InExperience)
    logCurrencyTransferCounter(v1, CurrencyTransferTelemetry.CurrencyTransferFlowOpenedCounter)

    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
        logRobuxTransferFlowEvent(v1, RobuxTransferFlowEventName.in_experience_flow_open)
    end

    if a1.onClose then
        v1.setOnClose(a1.onClose)
    end

    if GetFFlagCurrencyTransferUseBackendTransferLimits() then
        if initiateResponse.minimumTransferAmount then
            v1.setMinimumTransferAmount(initiateResponse.minimumTransferAmount)
        end

        if initiateResponse.maximumTransferAmount then
            v1.setMaximumTransferAmount(initiateResponse.maximumTransferAmount)
        end
    end

    if initiateResponse.failureReason ~= nil then
        local v2 = ErrorTransferModel.format(initiateResponse)

        if v2.failureReason ~= FailureReason.AmpRecourseAvailable
            or not v2.ampRecourseActions
            or not v2.ampFeatureCheck then
            handleTransferError(v1, v2)
        elseif not table.find(v2.ampRecourseActions, AmpWizardTransferConstants.RECOURSE_PLUS_SUBSCRIPTION)
            or v2.ampFeatureCheck ~= "CanInitiateRobuxTransfer" then
            handleTransferBlock(v1, v2.ampRecourseActions, v2.ampFeatureCheck, TransferRetryOrigin.ProcessTransfer)
        end

        return React.createElement(
            TransferRobuxApp,
            {transferStore = v1}
        )
    end

    assert(initiateResponse.transferRequestId, "[InExperienceTransferFlow] Missing initiateResponse.transferRequestId")

    local transferAmount = initiateResponse.robuxTransfer.transferAmount
    local v3 = false

    if type(transferAmount) == "number" then
        v3 = transferAmount > 0
    end

    assert(v3, "[InExperienceTransferFlow] transferAmount must be a positive number")
    v1.setTransferRequestId(initiateResponse.transferRequestId)
    v1.setRobuxBalanceAmount(initiateResponse.senderRobuxBalance)
    v1.setBalanceReceivedFromApi(true)
    v1.setUserRelationshipDetail(initiateResponse.userRelationshipDetail)
    v1.setRecipient(initiateResponse.robuxTransfer.recipient)
    v1.setSender(initiateResponse.robuxTransfer.sender)
    v1.setSelectedAmount(transferAmount)

    if FFlagShowRemainingTransfersForNonPlus then
        v1.setTransferBenefitSource(TransferBenefitSource.fromValue(initiateResponse.benefitSource))
        v1.setNumFreeTransfersRemaining(if type(initiateResponse.numFreeTransfersRemaining) ~= "number" then nil else initiateResponse.numFreeTransfersRemaining)
    end

    v1.setPromptState(PromptState.TransferConfirm)

    return React.createElement(
        TransferRobuxApp,
        {transferStore = v1}
    )
end