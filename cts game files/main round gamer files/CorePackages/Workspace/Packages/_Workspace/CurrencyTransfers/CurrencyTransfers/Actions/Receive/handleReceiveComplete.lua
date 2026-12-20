-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Receive.handleReceiveComplete
-- Decompile time: 0.73 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
require(CurrencyTransfers.Stores.createTransferStore)

local PromptState = require(CurrencyTransfers.Enums.PromptState)

return function(a1) -- Line: 8; upvalues: PromptState (val)
    local setPromptState = a1.setPromptState
    local triggerOnClose = a1.triggerOnClose

    setPromptState(PromptState.ReceiveComplete)
    triggerOnClose()
end