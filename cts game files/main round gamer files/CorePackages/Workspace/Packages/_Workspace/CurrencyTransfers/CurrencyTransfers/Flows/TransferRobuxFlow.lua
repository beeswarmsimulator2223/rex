-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Flows.TransferRobuxFlow
-- Decompile time: 7.59 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local TransferRobuxApp = require(CurrencyTransfers.Components.TransferRobuxApp)
local createTransferStore = require(CurrencyTransfers.Stores.createTransferStore)
local initiateTransfer = require(CurrencyTransfers.Actions.Send.initiateTransfer)
local acceptTransfer = require(CurrencyTransfers.Actions.Receive.acceptTransfer)
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)
local GetFFlagCurrencyTransferUseRoactNetworking = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferUseRoactNetworking)

local function normalizeTransferOrigination(a1) -- Line: 44; upvalues: TransferOrigination (val); types: a1: string
    local v1 = string.lower(a1)

    if v1 == "unknown" then
        return TransferOrigination.Unknown
    end

    if v1 == "profile" then
        return TransferOrigination.Profile
    end

    if v1 == "chat" then
        return TransferOrigination.Chat
    end

    if v1 == "buyrobux" then
        return TransferOrigination.BuyRobux
    end

    if v1 == "inexperience" then
        return TransferOrigination.InExperience
    end

    return TransferOrigination.Unknown
end

local function validateParams(a1) -- Line: 64; upvalues: TransferDirection (val); types: a1: table
    if a1.direction ~= TransferDirection.Send
        and a1.direction ~= TransferDirection.Receive then
        error(string.format("[TransferRobuxFlow] Invalid direction: '%s'. Must be either TransferDirection.Send or TransferDirection.Receive.", (tostring(a1.direction))))
    end
end

local function initializeTransferStore(a1, a2)
    -- Line: 76
    -- upvalues: GetFFlagCurrencyTransferUseRoactNetworking (val), SharedFlags (val), HttpService (val)
    -- upvalues: TransferOrigination (val), TransferDirection (val), initiateTransfer (val), acceptTransfer (val)
    -- upvalues: logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val), logRobuxTransferFlowEvent (val)
    -- upvalues: RobuxTransferFlowEventName (val)
    -- types: a2: table
    a1.setNetworkImpl(if not GetFFlagCurrencyTransferUseRoactNetworking() then nil else a2.networkImpl)

    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
        a1.setTransferClientSessionId(HttpService:GenerateGUID(false))
    end

    a1.setOnClose(a2.onClose)

    if SharedFlags.FFlagSduiOpenIncomingTransferUpsellAction then
        a1.setOnPromptOptimisticHide(a2.onPromptOptimisticHide)
        a1.setOnPromptDismissCommitted(a2.onPromptDismissCommitted)
    end

    a1.setDirection(a2.direction)

    if a2.transferOrigination then
        local setTransferOrigination = a1.setTransferOrigination
        local v1 = string.lower(a2.transferOrigination)

        setTransferOrigination(if v1 ~= "unknown" then if v1 ~= "profile" then if v1 ~= "chat" then if v1 ~= "buyrobux" then if v1 ~= "inexperience" then TransferOrigination.Unknown else TransferOrigination.InExperience else TransferOrigination.BuyRobux else TransferOrigination.Chat else TransferOrigination.Profile else TransferOrigination.Unknown)
    end

    if a2.direction == TransferDirection.Send then
        if a2.recipientUserId then
            a1.setRecipientUserId(a2.recipientUserId)
        end

        initiateTransfer(a1)
    elseif a2.direction == TransferDirection.Receive then
        if a2.transferId then
            a1.setTransferRequestId(a2.transferId)
        end

        acceptTransfer(a1)
    end

    logCurrencyTransferCounter(a1, CurrencyTransferTelemetry.CurrencyTransferFlowOpenedCounter)

    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
        logRobuxTransferFlowEvent(a1, RobuxTransferFlowEventName.in_app_flow_open)
    end
end

local function renderTransferRobuxFlowImmediate(a1)
    -- Line: 111
    -- upvalues: createTransferStore (val), initializeTransferStore (val), React (val), TransferRobuxApp (val)
    -- types: a1: table
    local v1 = createTransferStore()
    initializeTransferStore(v1, a1)

    return React.createElement(
        TransferRobuxApp,
        {transferStore = v1}
    )
end

local function TransferRobuxFlowContainer(a1)
    -- Line: 119
    -- upvalues: React (val), createTransferStore (val), initializeTransferStore (val), TransferRobuxApp (val)
    -- types: a1: table
    local v1 = React.useRef(nil)
    local v2 = React.useRef(false)

    if v1.current == nil then
        v1.current = createTransferStore()
    end

    local current = v1.current

    if not v2.current then
        v2.current = true
        initializeTransferStore(current, a1)
    end

    return React.createElement(
        TransferRobuxApp,
        {transferStore = current}
    )
end

return function(a1)
    -- Line: 138
    -- upvalues: TransferDirection (val), SharedFlags (val), React (val), TransferRobuxFlowContainer (val)
    -- upvalues: renderTransferRobuxFlowImmediate (val)
    -- types: a1: table
    if a1.direction ~= TransferDirection.Send
        and a1.direction ~= TransferDirection.Receive then
        error(string.format("[TransferRobuxFlow] Invalid direction: '%s'. Must be either TransferDirection.Send or TransferDirection.Receive.", (tostring(a1.direction))))
    end

    if SharedFlags.FFlagSduiOpenIncomingTransferUpsellAction then
        return React.createElement(TransferRobuxFlowContainer, a1)
    end

    return renderTransferRobuxFlowImmediate(a1)
end