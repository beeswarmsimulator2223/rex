-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Receive.handleReceiveBlock
-- Decompile time: 13.15 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local SharedFlags = require(Parent.SharedFlags)

require(CurrencyTransfers.Stores.createTransferStore)

local getTransferRequestByIdRequest = require(CurrencyTransfers.NetworkRequests.getTransferRequestByIdRequest)
local PromptState = require(CurrencyTransfers.Enums.PromptState)

require(CurrencyTransfers.Enums.TransferRetryOrigin)

local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)

return function(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val), SharedFlags (val)
    -- upvalues: logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val), PromptState (val)
    -- upvalues: getTransferRequestByIdRequest (val)
    -- types: a2: table?, a3: string?
    local setPromptState = a1.setPromptState
    local setAmpRecourseActions = a1.setAmpRecourseActions
    local setAmpFeatureCheck = a1.setAmpFeatureCheck
    local setTransferRetryOrigin = a1.setTransferRetryOrigin
    local setSender = a1.setSender
    local getSender = a1.getSender
    local getTransferRequestId = a1.getTransferRequestId

    local function applyBlockState()
        -- Line: 31
        -- upvalues: logCurrencyTransferCounter (upval), a1 (val), CurrencyTransferTelemetry (upval)
        -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
        -- upvalues: a2 (val), setAmpRecourseActions (val), a3 (val), setAmpFeatureCheck (val), a4 (val)
        -- upvalues: setTransferRetryOrigin (val), setPromptState (val), PromptState (upval)
        logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferAmpRecourseRequiredCounter)

        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
            logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.amp_recourse_required)
        end

        if a2 then
            setAmpRecourseActions(a2)
        end

        if a3 then
            setAmpFeatureCheck(a3)
        end

        if a4 then
            setTransferRetryOrigin(a4)
        end

        setPromptState(PromptState.ReceiveBlocked)
    end

    if getSender(false) then
        applyBlockState()
        return
    end

    local v1 = getTransferRequestId(false)

    if not v1 then
        applyBlockState()
        return
    end

    ;((getTransferRequestByIdRequest(
        {transferRequestId = v1},
        nil,
        a1.getNetworkImpl()
    )):andThen(function(a1) -- Line: 60; upvalues: setSender (val), applyBlockState (val)
        if a1 and a1.transfer and a1.transfer.sender then
            setSender(a1.transfer.sender)
        end

        applyBlockState()
    end)):catch(function() -- Line: 66; upvalues: applyBlockState (val)
        applyBlockState()
    end)
end