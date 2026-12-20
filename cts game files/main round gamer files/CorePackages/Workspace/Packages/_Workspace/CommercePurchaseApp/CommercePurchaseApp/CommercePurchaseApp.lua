-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.CommercePurchaseApp
-- Decompile time: 6.10 ms

local GuiService = game:GetService("GuiService")
local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Toast = require(Parent.ToastLite).Components.Toast
local CommercePurchasePromptStateEnum = require(CommercePurchaseApp.Enums.CommercePurchasePromptStateEnum)
local CommercePurchaseErrorContainer = require(CommercePurchaseApp.Features.CommercePurchaseError.CommercePurchaseErrorContainer)
local ScreenSizeContext = require(Parent.EconomyCommonCoreScriptHooks).ScreenSizeContext
local useBenefitStatusReceivedListenerEffect = require(CommercePurchaseApp.Hooks.useBenefitStatusReceivedListenerEffect)
local useCommerceProductPurchaseRequestListenerEffect = require(CommercePurchaseApp.Hooks.useCommerceProductPurchaseRequestListenerEffect)
local FocusNavigationModalSurface = require(Parent.EconomyCommonCoreScriptHooks).FocusNavigationModalSurface
local usePurchaseBrowserClosedListenerEffect = require(CommercePurchaseApp.Hooks.usePurchaseBrowserClosedListenerEffect)
local selectPromptState = require(CommercePurchaseApp.Store.Selectors.selectPromptState)

return function()
    -- Line: 20
    -- upvalues: React (val), useSelector (val), selectPromptState (val), useBenefitStatusReceivedListenerEffect (val)
    -- upvalues: usePurchaseBrowserClosedListenerEffect (val), useCommerceProductPurchaseRequestListenerEffect (val)
    -- upvalues: CommercePurchasePromptStateEnum (val), GuiService (val), ScreenSizeContext (val)
    -- upvalues: FocusNavigationModalSurface (val), CommercePurchaseErrorContainer (val), Toast (val)
    local v1, u7 = React.useState(Vector2.new(0, 0))
    local u10 = useSelector(selectPromptState)

    useBenefitStatusReceivedListenerEffect()
    usePurchaseBrowserClosedListenerEffect()
    useCommerceProductPurchaseRequestListenerEffect()

    local v2 = {u10}
    React.useEffect(
        function() -- Line: 28; upvalues: u10 (val), CommercePurchasePromptStateEnum (upval), GuiService (upval)
            if u10 == CommercePurchasePromptStateEnum.None then
                GuiService.SelectedCoreObject = nil
            end
        end,
        v2
    )

    if u10 == CommercePurchasePromptStateEnum.None then
        return nil
    end

    local createElement = React.createElement
    local Provider = ScreenSizeContext.Provider
    local createElement_2 = React.createElement
    local v3 = {}

    v3[React.Change.AbsoluteSize] = function(a1) -- Line: 39; upvalues: u7 (val)
        u7(a1.AbsoluteSize)
    end

    v3.ScreenInsets = Enum.ScreenInsets.None

    return (createElement(
        Provider,
        {value = v1},
        createElement_2(
            "ScreenGui",
            v3,
            {
                FocusNavigationEffects = React.createElement(
                    FocusNavigationModalSurface,
                    {selectionGroupName = "CommercePurchaseApp"},
                    {
                        Error = if u10 ~= CommercePurchasePromptStateEnum.Error then
                            nil
                        else
                            React.createElement(CommercePurchaseErrorContainer),
                        Toast = React.createElement(Toast),
                    }
                ),
            }
        )
    ))
end