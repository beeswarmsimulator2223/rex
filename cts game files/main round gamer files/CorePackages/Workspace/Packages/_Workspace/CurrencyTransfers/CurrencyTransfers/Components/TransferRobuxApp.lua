-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.TransferRobuxApp
-- Decompile time: 2.04 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local TransferRobuxContainer = require(CurrencyTransfers.Components.TransferRobuxContainer)
local TransferContext = require(CurrencyTransfers.Contexts.TransferContext)

require(CurrencyTransfers.Stores.createTransferStore)

return function(a1)
    -- Line: 17
    -- upvalues: React (val), TransferContext (val), TransferRobuxContainer (val)
    -- types: a1: table
    return React.createElement(
        TransferContext.Provider,
        {value = a1.transferStore},
        {
            TransferRobuxSheet = React.createElement(
                TransferRobuxContainer,
                {}
            ),
        }
    )
end