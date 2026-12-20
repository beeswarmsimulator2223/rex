-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Receive.handleReceiveSuccess
-- Decompile time: 0.46 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
require(CurrencyTransfers.Stores.createTransferStore)

local PromptState = require(CurrencyTransfers.Enums.PromptState)

return function(a1) -- Line: 7; upvalues: PromptState (val)
    a1.setPromptState(PromptState.ReceiveSuccess)
end