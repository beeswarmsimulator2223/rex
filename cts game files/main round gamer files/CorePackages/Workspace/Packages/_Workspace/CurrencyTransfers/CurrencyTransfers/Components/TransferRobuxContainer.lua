-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.TransferRobuxContainer
-- Decompile time: 5.41 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local PromptState = require(CurrencyTransfers.Enums.PromptState)
local TransferRobuxInputSheet = require(CurrencyTransfers.Components.Send.TransferRobuxInputSheet)
local TransferRobuxConfirmSheet = require(CurrencyTransfers.Components.Send.TransferRobuxConfirmSheet)
local TransferRobuxErrorSheet = require(CurrencyTransfers.Components.Send.TransferRobuxErrorSheet)
local InsufficientBalanceSheet = require(CurrencyTransfers.Components.Send.InsufficientBalanceSheet)
local TransferRobuxSuccessToast = require(CurrencyTransfers.Components.Send.TransferRobuxSuccessToast)
local TransferRobuxSuccessModal = require(CurrencyTransfers.Components.Send.TransferRobuxSuccessModal)
local TransferBlockSheet = require(CurrencyTransfers.Components.Send.TransferBlockSheet)
local ReceiveRobuxSuccessToast = require(CurrencyTransfers.Components.Receive.ReceiveRobuxSuccessToast)
local ReceiveBlockSheet = require(CurrencyTransfers.Components.Receive.ReceiveBlockSheet)
local ReceiveErrorSheet = require(CurrencyTransfers.Components.Receive.ReceiveErrorSheet)
local GetFFlagCurrencyTransferSuccessModal = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferSuccessModal)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)

return function(a1)
    -- Line: 30
    -- upvalues: useTransferStore (val), SignalsReact (val), PromptState (val), React (val)
    -- upvalues: TransferRobuxInputSheet (val), InsufficientBalanceSheet (val), TransferRobuxConfirmSheet (val)
    -- upvalues: GetFFlagCurrencyTransferSuccessModal (val), TransferRobuxSuccessModal (val)
    -- upvalues: TransferRobuxSuccessToast (val), TransferRobuxErrorSheet (val), TransferBlockSheet (val)
    -- upvalues: ReceiveRobuxSuccessToast (val), ReceiveBlockSheet (val), ReceiveErrorSheet (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState((useTransferStore()).getPromptState)

    if v1 == PromptState.TransferInput then
        return React.createElement(
            TransferRobuxInputSheet,
            {}
        )
    end

    if v1 == PromptState.TransferInsufficientBalance then
        return React.createElement(
            InsufficientBalanceSheet,
            {}
        )
    end

    if v1 == PromptState.TransferConfirm then
        return React.createElement(
            TransferRobuxConfirmSheet,
            {}
        )
    end

    if v1 == PromptState.TransferSuccess then
        if GetFFlagCurrencyTransferSuccessModal() then
            return React.createElement(
                TransferRobuxSuccessModal,
                {}
            )
        end

        return React.createElement(
            TransferRobuxSuccessToast,
            {}
        )
    end

    if v1 == PromptState.TransferError then
        return React.createElement(
            TransferRobuxErrorSheet,
            {}
        )
    end

    if v1 == PromptState.TransferBlocked then
        return React.createElement(TransferBlockSheet)
    end

    if v1 == PromptState.ReceiveSuccess then
        return React.createElement(
            ReceiveRobuxSuccessToast,
            {}
        )
    end

    if v1 == PromptState.ReceiveBlocked then
        return React.createElement(ReceiveBlockSheet)
    end

    if v1 == PromptState.ReceiveError then
        return React.createElement(
            ReceiveErrorSheet,
            {}
        )
    end

    return nil
end