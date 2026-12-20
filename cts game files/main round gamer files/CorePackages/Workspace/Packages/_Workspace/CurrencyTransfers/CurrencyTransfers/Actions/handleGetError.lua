-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.handleGetError
-- Decompile time: 5.51 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
require(CurrencyTransfers.Stores.createTransferStore)

local PromptState = require(CurrencyTransfers.Enums.PromptState)
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)

require(CurrencyTransfers.Models.ErrorTransferModel)

return function(a1, a2) -- Line: 11; upvalues: TransferDirection (val), PromptState (val)
    local setPromptState = a1.setPromptState
    local setErrorTransferModel = a1.setErrorTransferModel
    local getDirection = a1.getDirection

    if not a2 then
        setErrorTransferModel(nil)
    else
        setErrorTransferModel(a2)
    end

    if (getDirection(false)) == TransferDirection.Receive then
        setPromptState(PromptState.ReceiveError)
        return
    end

    setPromptState(PromptState.TransferError)
end