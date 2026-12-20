-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseError.useBulkPurchaseErrorProps
-- Decompile time: 2.84 ms

local MarketplaceService = game:GetService("MarketplaceService")
local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local BulkPurchaseEnded = require(BulkPurchaseApp.Store.Actions.BulkPurchaseEnded)
local selectPurchaseResults = require(BulkPurchaseApp.Store.Selectors.selectPurchaseResults)
local selectErrorCode = require(BulkPurchaseApp.Store.Selectors.selectErrorCode)
local selectErrorMetadata = require(BulkPurchaseApp.Store.Selectors.selectErrorMetadata)

require(BulkPurchaseApp.Enums.ErrorCodeEnum)
require(script.Parent.BulkPurchaseError)

return function()
    -- Line: 16
    -- upvalues: useSelector (val), selectPurchaseResults (val), selectErrorCode (val), selectErrorMetadata (val)
    -- upvalues: useDispatch (val), React (val), MarketplaceService (val), BulkPurchaseEnded (val)
    local u2 = useSelector(selectPurchaseResults)
    local v1 = useSelector(selectErrorCode)
    local v2 = useSelector(selectErrorMetadata)
    local u10 = useDispatch()
    local v3 = {u2, u10}

    return {
        onDismiss = React.useCallback(
            function()
                -- Line: 22
                -- upvalues: MarketplaceService (upval), u2 (val), u10 (val), BulkPurchaseEnded (upval)
                MarketplaceService:signalPromptBulkPurchaseFinished(3, u2)
                u10(BulkPurchaseEnded())
            end,
            v3
        ),
        errorCode = v1,
        errorMetadata = v2,
    }
end