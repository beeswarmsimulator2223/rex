-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Send.initiateTransfer
-- Decompile time: 7.62 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagCurrencyTransferUseBackendTransferLimits = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferUseBackendTransferLimits)
local FFlagCurrencyTransferNoFreeTransfersRemainingUpsell = require(CurrencyTransfers.Flags.FFlagCurrencyTransferNoFreeTransfersRemainingUpsell)
local FFlagShowRemainingTransfersForNonPlus = require(CurrencyTransfers.Flags.FFlagShowRemainingTransfersForNonPlus)

require(CurrencyTransfers.Stores.createTransferStore)

local initiateTransferRequest = require(CurrencyTransfers.NetworkRequests.initiateTransferRequest)
local PromptState = require(CurrencyTransfers.Enums.PromptState)

require(CurrencyTransfers.Models.InitiateTransferModel)
require(CurrencyTransfers.Models.ErrorTransferModel)

local FailureReason = require(CurrencyTransfers.Enums.FailureReason)
local handleTransferError = require(CurrencyTransfers.Actions.Send.handleTransferError)
local handleTransferBlock = require(CurrencyTransfers.Actions.Send.handleTransferBlock)
local setTransferPromptState = require(CurrencyTransfers.Actions.Send.setTransferPromptState)
local TransferRetryOrigin = require(CurrencyTransfers.Enums.TransferRetryOrigin)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)

return function(a1)
    -- Line: 29
    -- upvalues: PromptState (val), SharedFlags (val), logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val)
    -- upvalues: initiateTransferRequest (val), setTransferPromptState (val)
    -- upvalues: GetFFlagCurrencyTransferUseBackendTransferLimits (val), FFlagShowRemainingTransfersForNonPlus (val)
    -- upvalues: logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val)
    -- upvalues: FFlagCurrencyTransferNoFreeTransfersRemainingUpsell (val), FailureReason (val)
    -- upvalues: handleTransferBlock (val), TransferRetryOrigin (val), handleTransferError (val)
    local v1 = a1.getNetworkImpl()
    local setPromptState = a1.setPromptState
    local setTransferRequestId = a1.setTransferRequestId
    local setRobuxBalanceAmount = a1.setRobuxBalanceAmount
    local setBalanceReceivedFromApi = a1.setBalanceReceivedFromApi
    local setUserRelationshipDetail = a1.setUserRelationshipDetail
    local setRecipient = a1.setRecipient
    local setSender = a1.setSender
    local setMinimumTransferAmount = a1.setMinimumTransferAmount
    local setMaximumTransferAmount = a1.setMaximumTransferAmount
    local setTransferBenefitSource = a1.setTransferBenefitSource
    local setNumFreeTransfersRemaining = a1.setNumFreeTransfersRemaining
    local v2 = a1.getRecipientUserId(false)

    setPromptState(PromptState.TransferRequested)

    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
        logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.initiate_attempted)
    end

    local v3 = {recipientId = v2}
    local v4 = a1.getTransferOrigination()

    if v4 then
        v3.transferOrigination = v4
    end

    ;((initiateTransferRequest(v3, nil, v1)):andThen(function(a1_2)
        -- Line: 56
        -- upvalues: setTransferPromptState (upval), a1 (val), PromptState (upval), setTransferRequestId (val)
        -- upvalues: setRobuxBalanceAmount (val), setBalanceReceivedFromApi (val), setUserRelationshipDetail (val)
        -- upvalues: setRecipient (val), setSender (val), GetFFlagCurrencyTransferUseBackendTransferLimits (upval)
        -- upvalues: setMinimumTransferAmount (val), setMaximumTransferAmount (val)
        -- upvalues: FFlagShowRemainingTransfersForNonPlus (upval), setTransferBenefitSource (val)
        -- upvalues: setNumFreeTransfersRemaining (val), logCurrencyTransferCounter (upval)
        -- upvalues: CurrencyTransferTelemetry (upval), SharedFlags (upval), logRobuxTransferFlowEvent (upval)
        -- upvalues: RobuxTransferFlowEventName (upval)
        setTransferPromptState(a1, PromptState.TransferStarted)

        if a1_2 and a1_2.transferRequestId and a1_2.robuxTransfer then
            setTransferRequestId(a1_2.transferRequestId)
            setRobuxBalanceAmount(a1_2.senderRobuxBalance)
            setBalanceReceivedFromApi(true)
            setUserRelationshipDetail(a1_2.userRelationshipDetail)
            setRecipient(a1_2.robuxTransfer.recipient)
            setSender(a1_2.robuxTransfer.sender)

            if GetFFlagCurrencyTransferUseBackendTransferLimits() then
                if a1_2.minimumTransferAmount then
                    setMinimumTransferAmount(a1_2.minimumTransferAmount)
                end

                if a1_2.maximumTransferAmount then
                    setMaximumTransferAmount(a1_2.maximumTransferAmount)
                end
            end

            if FFlagShowRemainingTransfersForNonPlus then
                setTransferBenefitSource(a1_2.transferBenefitSource)
                setNumFreeTransfersRemaining(a1_2.numFreeTransfersRemaining)
            end

            setTransferPromptState(a1, PromptState.TransferInput)
            logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferInitiateSucceededCounter)

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.initiate_succeeded)
            end
        end
    end)):catch(function(a1_2)
        -- Line: 88
        -- upvalues: logCurrencyTransferCounter (upval), a1 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        -- upvalues: FFlagCurrencyTransferNoFreeTransfersRemainingUpsell (upval), FailureReason (upval)
        -- upvalues: handleTransferBlock (upval), TransferRetryOrigin (upval), handleTransferError (upval)
        logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferInitiateFailedCounter)

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.initiate_failed)
        end

        if typeof(a1_2) == "table" and a1_2.errorMessage then
            local v1 = FFlagCurrencyTransferNoFreeTransfersRemainingUpsell
                and a1_2.failureReason == FailureReason.NoFreeTransfersRemaining

            if a1_2.failureReason ~= FailureReason.AmpRecourseAvailable and not v1 then
                handleTransferError(a1, a1_2)
                return
            end

            if a1_2.ampRecourseActions and a1_2.ampFeatureCheck then
                handleTransferBlock(a1, a1_2.ampRecourseActions, a1_2.ampFeatureCheck, TransferRetryOrigin.InitiateTransfer, v1)
                return
            end

            handleTransferError(a1, a1_2)

            return
        end

        handleTransferError(a1, nil)
    end)
end