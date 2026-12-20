-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Hooks.useCommerceProductPurchaseRequestListenerEffect
-- Decompile time: 2.92 ms

local CommerceService = game:GetService("CommerceService")
local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CommercePurchasePromptStateEnum = require(CommercePurchaseApp.Enums.CommercePurchasePromptStateEnum)
local selectPromptState = require(CommercePurchaseApp.Store.Selectors.selectPromptState)
local InitiateCommercePurchaseFlow = require(CommercePurchaseApp.Store.Thunks.InitiateCommercePurchaseFlow)
local FFlagAddCommerceErrors = require(CommercePurchaseApp.Flags.FFlagAddCommerceErrors)

return function()
    -- Line: 15
    -- upvalues: useDispatch (val), useSelector (val), selectPromptState (val), useLocalization (val)
    -- upvalues: FFlagAddCommerceErrors (val), React (val), CommerceService (val), CommercePurchasePromptStateEnum (val)
    -- upvalues: InitiateCommercePurchaseFlow (val)
    local u1 = useDispatch()
    local u4 = useSelector(selectPromptState)
    local u13 = useLocalization({
        genericError = if not FFlagAddCommerceErrors then
            "CoreScripts.CommercePurchasePrompt.ErrorPrompt.GenericError"
        else
            "CoreScripts.CommercePurchasePrompt.ErrorPrompt.Body.ErrorLoading",
    })
    local v1 = {u1, u13}

    React.useEffect(
        function()
            -- Line: 24
            -- upvalues: u1 (val), CommerceService (upval), u4 (val), CommercePurchasePromptStateEnum (upval)
            -- upvalues: InitiateCommercePurchaseFlow (upval), u13 (val)
            local u8 = nil

            if u1 then
                u8 = CommerceService.PromptCommerceProductPurchaseRequested:Connect(function(a1)
                    -- Line: 28
                    -- upvalues: u4 (upval), CommercePurchasePromptStateEnum (upval), u1 (upval)
                    -- upvalues: InitiateCommercePurchaseFlow (upval), u13 (upval)
                    -- types: a1: string
                    if u4 == CommercePurchasePromptStateEnum.None then
                        u1(InitiateCommercePurchaseFlow(a1, u13.genericError))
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