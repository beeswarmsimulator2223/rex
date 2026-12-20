-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchasePartialSuccess.useBulkPurchasePartialSuccessProps
-- Decompile time: 3.29 ms

local MarketplaceService = game:GetService("MarketplaceService")
local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local BulkPurchaseEnded = require(BulkPurchaseApp.Store.Actions.BulkPurchaseEnded)
local selectPurchaseResults = require(BulkPurchaseApp.Store.Selectors.selectPurchaseResults)
local getThumbnailUrl = require(BulkPurchaseApp.Utils.getThumbnailUrl)

require(BulkPurchaseApp.Store.Types)
require(script.Parent.BulkPurchasePartialSuccess)

local function createBulkPurchasePartialSuccessItem(a1, a2) -- Line: 18; upvalues: getThumbnailUrl (val)
    return {
        id = a1.id,
        image = getThumbnailUrl(a1.id, a1.type),
        name = a1.name,
        status = a2,
    }
end

local function selectBulkPurchasePartialSuccessState(a1) -- Line: 30; upvalues: getThumbnailUrl (val)
    local v1 = {}
    local v2 = {}
    local v3 = 0

    if a1.itemData and a1.itemStatuses then
        local v4, v5

        for i, j in a1.itemData do
            v5 = a1.itemStatuses[j.id]
            v4 = {
                id = j.id,
                image = getThumbnailUrl(j.id, j.type),
                name = j.name,
                status = v5,
            }

            if v5 == Enum.MarketplaceItemPurchaseStatus.Success then
                v3 = v3 + j.priceRobux
                table.insert(v1, v4)
            elseif v5 then
                table.insert(v2, v4)
            end
        end
    end

    return {
        robuxSpent = v3,
        currentBalance = a1.balance or 0,
        unsuccessfulItems = v2,
        successfulItems = v1,
    }
end

return function()
    -- Line: 54
    -- upvalues: useSelector (val), selectPurchaseResults (val), selectBulkPurchasePartialSuccessState (val)
    -- upvalues: useDispatch (val), React (val), MarketplaceService (val), BulkPurchaseEnded (val)
    local u2 = useSelector(selectPurchaseResults)
    local v1 = useSelector(selectBulkPurchasePartialSuccessState)
    local u7 = useDispatch()
    local v2 = {u2, u7}

    return {
        onDismiss = React.useCallback(
            function()
                -- Line: 59
                -- upvalues: MarketplaceService (upval), u2 (val), u7 (val), BulkPurchaseEnded (upval)
                MarketplaceService:signalPromptBulkPurchaseFinished(1, u2)
                u7(BulkPurchaseEnded())
            end,
            v2
        ),
        successfulItems = v1.successfulItems,
        unsuccessfulItems = v1.unsuccessfulItems,
        robuxSpent = v1.robuxSpent,
        currentBalance = v1.currentBalance,
    }
end