-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Send.proceedToConfirm
-- Decompile time: 0.91 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
require(CurrencyTransfers.Stores.createTransferStore)

local PromptState = require(CurrencyTransfers.Enums.PromptState)
require(CurrencyTransfers.Models.InitiateTransferModel)

local setTransferPromptState = require(CurrencyTransfers.Actions.Send.setTransferPromptState)

return function(a1, a2) -- Line: 10; upvalues: setTransferPromptState (val), PromptState (val); types: a2: number
    a1.setSelectedAmount(a2)
    setTransferPromptState(a1, PromptState.TransferConfirm)
end