-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Features.CommercePurchaseError.useCommercePurchaseErrorProps
-- Decompile time: 2.11 ms

local CommerceService = game:GetService("CommerceService")
local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CommercePurchaseEnded = require(CommercePurchaseApp.Store.Actions.CommercePurchaseEnded)
local selectErrorCode = require(CommercePurchaseApp.Store.Selectors.selectErrorCode)
local selectCommerceProductId = require(CommercePurchaseApp.Store.Selectors.selectCommerceProductId)

require(CommercePurchaseApp.Enums.ErrorCodeEnum)
require(script.Parent.CommercePurchaseError)

return function()
    -- Line: 15
    -- upvalues: useSelector (val), selectErrorCode (val), selectCommerceProductId (val), useDispatch (val), React (val)
    -- upvalues: CommerceService (val), CommercePurchaseEnded (val)
    local v1 = useSelector(selectErrorCode)
    local u5 = useSelector(selectCommerceProductId)
    local u7 = useDispatch()
    local v2 = {u5, u7}

    return {
        onDismiss = React.useCallback(
            function()
                -- Line: 20
                -- upvalues: CommerceService (upval), u5 (val), u7 (val), CommercePurchaseEnded (upval)
                CommerceService:SignalPromptCommerceProductPurchaseFinished(u5, false)
                u7(CommercePurchaseEnded())
            end,
            v2
        ),
        errorCode = v1,
    }
end