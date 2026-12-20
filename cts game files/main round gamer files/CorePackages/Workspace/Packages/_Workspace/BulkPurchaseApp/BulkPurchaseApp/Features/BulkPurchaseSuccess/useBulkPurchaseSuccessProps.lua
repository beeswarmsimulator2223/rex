-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseSuccess.useBulkPurchaseSuccessProps
-- Decompile time: 1.51 ms

local MarketplaceService = game:GetService("MarketplaceService")
local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local BulkPurchaseEnded = require(BulkPurchaseApp.Store.Actions.BulkPurchaseEnded)
local selectPurchaseResults = require(BulkPurchaseApp.Store.Selectors.selectPurchaseResults)

require(script.Parent.BulkPurchaseSuccess)

return function()
    -- Line: 12
    -- upvalues: useDispatch (val), useSelector (val), selectPurchaseResults (val), MarketplaceService (val)
    -- upvalues: BulkPurchaseEnded (val)
    local u1 = useDispatch()
    local u4 = useSelector(selectPurchaseResults)
    local v1 = 0

    for i, j in u4.Items do
        if j.status == Enum.MarketplaceItemPurchaseStatus.Success then
            v1 = v1 + 1
        end
    end

    return {
        onDismiss = function() -- Line: 23; upvalues: MarketplaceService (upval), u4 (val), u1 (val), BulkPurchaseEnded (upval)
            MarketplaceService:signalPromptBulkPurchaseFinished(1, u4)
            u1(BulkPurchaseEnded())
        end,
        itemCount = v1,
    }
end