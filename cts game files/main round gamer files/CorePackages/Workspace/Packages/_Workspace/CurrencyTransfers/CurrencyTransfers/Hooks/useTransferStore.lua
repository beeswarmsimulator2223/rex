-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Hooks.useTransferStore
-- Decompile time: 0.98 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local TransferContext = require(CurrencyTransfers.Contexts.TransferContext)

require(CurrencyTransfers.Stores.createTransferStore)

return function() -- Line: 9; upvalues: React (val), TransferContext (val)
    local v1 = React.useContext(TransferContext)

    if v1 == nil then
        error("useTransferStore must be used within a TransferContext")
    end

    return v1
end