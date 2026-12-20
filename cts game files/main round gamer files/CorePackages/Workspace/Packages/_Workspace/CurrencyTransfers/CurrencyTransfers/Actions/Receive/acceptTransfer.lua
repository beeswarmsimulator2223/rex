-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Receive.acceptTransfer
-- Decompile time: 7.27 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local SharedFlags = require(Parent.SharedFlags)

require(CurrencyTransfers.Stores.createTransferStore)

local acceptTransferRequest = require(CurrencyTransfers.NetworkRequests.acceptTransferRequest)
local PromptState = require(CurrencyTransfers.Enums.PromptState)

require(CurrencyTransfers.Models.AcceptTransferModel)
require(CurrencyTransfers.Models.ErrorTransferModel)

local FailureReason = require(CurrencyTransfers.Enums.FailureReason)
local handleReceiveSuccess = require(CurrencyTransfers.Actions.Receive.handleReceiveSuccess)
local handleReceiveError = require(CurrencyTransfers.Actions.Receive.handleReceiveError)
local handleReceiveBlock = require(CurrencyTransfers.Actions.Receive.handleReceiveBlock)
local TransferRetryOrigin = require(CurrencyTransfers.Enums.TransferRetryOrigin)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)

return function(a1)
    -- Line: 25
    -- upvalues: logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val), SharedFlags (val)
    -- upvalues: logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val), handleReceiveError (val)
    -- upvalues: PromptState (val), acceptTransferRequest (val), handleReceiveSuccess (val), FailureReason (val)
    -- upvalues: handleReceiveBlock (val), TransferRetryOrigin (val)
    local v1 = a1.getNetworkImpl()
    local setPromptState = a1.setPromptState
    local setRobuxTransfer = a1.setRobuxTransfer
    local setIsAlreadyAccepted = a1.setIsAlreadyAccepted
    local v2 = a1.getTransferRequestId(false)

    if not v2 then
        logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferAcceptFailedCounter)

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.accept_failed)
        end

        handleReceiveError(a1, nil)

        return
    end

    setPromptState(PromptState.ReceiveRequested)
    logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferAcceptAttemptedCounter)

    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
        logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.accept_attempted)
    end

    return ((acceptTransferRequest(
        {transferRequestId = v2},
        nil,
        v1
    )):andThen(function(a1_2)
        -- Line: 54
        -- upvalues: setPromptState (val), PromptState (upval), setRobuxTransfer (val), setIsAlreadyAccepted (val)
        -- upvalues: logCurrencyTransferCounter (upval), a1 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        -- upvalues: handleReceiveSuccess (upval), handleReceiveError (upval)
        setPromptState(PromptState.ReceiveStarted)

        if a1_2 and a1_2.robuxTransfer then
            setRobuxTransfer(a1_2.robuxTransfer)
            setIsAlreadyAccepted(a1_2.isAlreadyAccepted == true)
            logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferAcceptSucceededCounter)

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.accept_succeeded)
            end

            if SharedFlags.FFlagSduiOpenIncomingTransferUpsellAction then
                a1.triggerOnPromptDismissCommitted()
            end

            handleReceiveSuccess(a1)

            return
        end

        logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferAcceptFailedCounter)

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.accept_failed)
        end

        handleReceiveError(a1, nil)
    end)):catch(function(a1_2)
        -- Line: 80
        -- upvalues: logCurrencyTransferCounter (upval), a1 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        -- upvalues: FailureReason (upval), handleReceiveBlock (upval), TransferRetryOrigin (upval)
        -- upvalues: handleReceiveError (upval)
        logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferAcceptFailedCounter)

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.accept_failed)
        end

        if typeof(a1_2) == "table" and a1_2.errorMessage then
            if a1_2.failureReason == FailureReason.AmpRecourseAvailable
                and a1_2.ampRecourseActions
                and a1_2.ampFeatureCheck then
                handleReceiveBlock(a1, a1_2.ampRecourseActions, a1_2.ampFeatureCheck, TransferRetryOrigin.AcceptTransfer)
                return
            end

            handleReceiveError(a1, a1_2)

            return
        end

        handleReceiveError(a1, nil)
    end)
end