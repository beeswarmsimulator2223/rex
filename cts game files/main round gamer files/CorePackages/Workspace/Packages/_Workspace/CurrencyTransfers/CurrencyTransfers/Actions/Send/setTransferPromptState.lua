-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Send.setTransferPromptState
-- Decompile time: 2.77 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
require(CurrencyTransfers.Stores.createTransferStore)

local PromptState = require(CurrencyTransfers.Enums.PromptState)
require(CurrencyTransfers.Models.InitiateTransferModel)

local u17 = {}
u17[PromptState.TransferRequested] = {PromptState.TransferStarted}
u17[PromptState.TransferStarted] = {PromptState.TransferInput}
u17[PromptState.TransferInput] = {PromptState.TransferConfirm, PromptState.TransferInsufficientBalance}
u17[PromptState.TransferInsufficientBalance] = {PromptState.TransferInput, PromptState.TransferConfirm}
u17[PromptState.TransferConfirm] = {
    PromptState.TransferInput,
    PromptState.TransferProcessing,
    PromptState.TransferConfirm,
    PromptState.TransferInsufficientBalance,
}
u17[PromptState.TransferProcessing] = {PromptState.TransferSuccess}

local function isValidPromptStateTransition(a1, a2) -- Line: 26; upvalues: u17 (val)
    for i, v in ipairs(u17[a1]) do
        if v == a2 then
            return true
        end
    end

    return false
end

return function(a1, a2) -- Line: 36; upvalues: u17 (val), PromptState (val)
    local setPromptState = a1.setPromptState

    for i, v in ipairs(u17[a1.getPromptState(false)]) do
        if v == a2 then
            if false then
                setPromptState(PromptState.TransferError)
                return
            end

            setPromptState(a2)

            return
        end
    end

    if true then
        setPromptState(PromptState.TransferError)
        return
    end

    setPromptState(a2)
end