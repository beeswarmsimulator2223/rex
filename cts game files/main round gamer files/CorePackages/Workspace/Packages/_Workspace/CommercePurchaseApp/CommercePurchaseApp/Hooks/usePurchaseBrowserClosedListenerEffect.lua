-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Hooks.usePurchaseBrowserClosedListenerEffect
-- Decompile time: 3.56 ms

local CommerceService = game:GetService("CommerceService")
local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CommercePurchasePromptStateEnum = require(CommercePurchaseApp.Enums.CommercePurchasePromptStateEnum)
local selectPromptState = require(CommercePurchaseApp.Store.Selectors.selectPromptState)
local selectCommerceProductId = require(CommercePurchaseApp.Store.Selectors.selectCommerceProductId)
local selectCheckoutSessionId = require(CommercePurchaseApp.Store.Selectors.selectCheckoutSessionId)
local CommercePurchaseEnded = require(CommercePurchaseApp.Store.Actions.CommercePurchaseEnded)

return function()
    -- Line: 16
    -- upvalues: useDispatch (val), useSelector (val), selectPromptState (val), selectCommerceProductId (val)
    -- upvalues: selectCheckoutSessionId (val), React (val), CommerceService (val)
    -- upvalues: CommercePurchasePromptStateEnum (val), CommercePurchaseEnded (val)
    local u1 = useDispatch()
    local u4 = useSelector(selectPromptState)
    local u7 = useSelector(selectCommerceProductId)
    local u10 = useSelector(selectCheckoutSessionId)
    local v1 = {u1, u4, u7, u10}

    React.useEffect(
        function()
            -- Line: 21
            -- upvalues: u1 (val), CommerceService (upval), u4 (val), CommercePurchasePromptStateEnum (upval), u7 (val)
            -- upvalues: u10 (val), CommercePurchaseEnded (upval)
            local u8 = nil

            if u1 then
                u8 = CommerceService.PurchaseBrowserClosed:Connect(function()
                    -- Line: 24
                    -- upvalues: u4 (upval), CommercePurchasePromptStateEnum (upval), CommerceService (upval)
                    -- upvalues: u7 (upval), u10 (upval), u1 (upval), CommercePurchaseEnded (upval)
                    if u4 == CommercePurchasePromptStateEnum.Checkout then
                        CommerceService:SignalPromptCommerceProductPurchaseFinished(u7, true, u10)
                        u1(CommercePurchaseEnded())
                    end
                end)
            end

            return function() -- Line: 35; upvalues: u8 (ref)
                if u8 then
                    u8:Disconnect()

                    u8 = nil
                end
            end
        end,
        v1
    )
end