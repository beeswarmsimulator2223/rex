-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Send.handleTransferError
-- Decompile time: 0.86 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
require(CurrencyTransfers.Stores.createTransferStore)

local PromptState = require(CurrencyTransfers.Enums.PromptState)
require(CurrencyTransfers.Models.ErrorTransferModel)

return function(a1, a2) -- Line: 10; upvalues: PromptState (val)
    local setPromptState = a1.setPromptState
    local setErrorTransferModel = a1.setErrorTransferModel

    if not a2 then
        setErrorTransferModel(nil)
    else
        setErrorTransferModel(a2)
    end

    setPromptState(PromptState.TransferError)
end