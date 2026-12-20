-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Send.processTransfer
-- Decompile time: 5.52 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local SharedFlags = require(Parent.SharedFlags)

require(CurrencyTransfers.Stores.createTransferStore)

local processTransferRequest = require(CurrencyTransfers.NetworkRequests.processTransferRequest)
local PromptState = require(CurrencyTransfers.Enums.PromptState)

require(CurrencyTransfers.Models.ProcessTransferModel)
require(CurrencyTransfers.Models.ErrorTransferModel)

local FailureReason = require(CurrencyTransfers.Enums.FailureReason)
local handleTransferSuccess = require(CurrencyTransfers.Actions.Send.handleTransferSuccess)
local handleTransferError = require(CurrencyTransfers.Actions.Send.handleTransferError)
local handleTransferBlock = require(CurrencyTransfers.Actions.Send.handleTransferBlock)
local TransferRetryOrigin = require(CurrencyTransfers.Enums.TransferRetryOrigin)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)

return function(a1, a2)
    -- Line: 24
    -- upvalues: logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val), SharedFlags (val)
    -- upvalues: logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val), handleTransferError (val)
    -- upvalues: PromptState (val), processTransferRequest (val), handleTransferSuccess (val), FailureReason (val)
    -- upvalues: handleTransferBlock (val), TransferRetryOrigin (val)
    -- types: a2: number
    local v1 = a1.getNetworkImpl()
    local setPromptState = a1.setPromptState
    local v2 = a1.getTransferRequestId(false)

    if not v2 then
        logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferProcessFailedCounter)

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.process_failed)
        end

        handleTransferError(a1)

        return
    end

    setPromptState(PromptState.TransferProcessing)
    logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferProcessAttemptedCounter)

    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
        logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.process_attempted)
    end

    return ((processTransferRequest(
        {transferRequestId = v2, robuxAmount = a2},
        nil,
        v1
    )):andThen(function(a1_2)
        -- Line: 53
        -- upvalues: logCurrencyTransferCounter (upval), a1 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        -- upvalues: handleTransferSuccess (upval), handleTransferError (upval)
        if a1_2 and a1_2.success then
            logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferProcessSucceededCounter)

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.process_succeeded)
            end

            handleTransferSuccess(a1)

            return
        end

        logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferProcessFailedCounter)

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.process_failed)
        end

        handleTransferError(a1)
    end)):catch(function(a1_2)
        -- Line: 74
        -- upvalues: logCurrencyTransferCounter (upval), a1 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        -- upvalues: FailureReason (upval), handleTransferBlock (upval), TransferRetryOrigin (upval)
        -- upvalues: handleTransferError (upval)
        logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferProcessFailedCounter)

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.process_failed)
        end

        if typeof(a1_2) == "table" and a1_2.errorMessage then
            if a1_2.failureReason == FailureReason.AmpRecourseAvailable
                and a1_2.ampRecourseActions
                and a1_2.ampFeatureCheck then
                handleTransferBlock(a1, a1_2.ampRecourseActions, a1_2.ampFeatureCheck, TransferRetryOrigin.ProcessTransfer)
                return
            end

            handleTransferError(a1, a1_2)

            return
        end

        handleTransferError(a1, nil)
    end)
end