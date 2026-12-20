-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.BulkPurchaseApp
-- Decompile time: 8.67 ms

local GuiService = game:GetService("GuiService")
local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FocusNavigableSurfaceIdentifierEnum = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceIdentifierEnum
local BulkPurchasePromptStateEnum = require(BulkPurchaseApp.Enums.BulkPurchasePromptStateEnum)
local BulkPurchaseErrorContainer = require(BulkPurchaseApp.Features.BulkPurchaseError.BulkPurchaseErrorContainer)
local BulkPurchaseSuccessContainer = require(BulkPurchaseApp.Features.BulkPurchaseSuccess.BulkPurchaseSuccessContainer)
local BulkPurchasePartialSuccessContainer = require(BulkPurchaseApp.Features.BulkPurchasePartialSuccess.BulkPurchasePartialSuccessContainer)
local BulkPurchaseRequestContainer = require(BulkPurchaseApp.Features.BulkPurchaseRequest.BulkPurchaseRequestContainer)
local ScreenSizeContext = require(Parent.EconomyCommonCoreScriptHooks).ScreenSizeContext
local useBulkPurchaseRequestListenerEffect = require(BulkPurchaseApp.Hooks.useBulkPurchaseRequestListenerEffect)
local useFocusNavigationSurface = require(Parent.EconomyCommonCoreScriptHooks).useFocusNavigationSurface
local FocusNavigationModalSurface = require(Parent.EconomyCommonCoreScriptHooks).FocusNavigationModalSurface
local selectPromptState = require(BulkPurchaseApp.Store.Selectors.selectPromptState)
local u74 = game:DefineFastFlag("FixBulkPurchaseInputPerf", false)

return function()
    -- Line: 24
    -- upvalues: React (val), useSelector (val), selectPromptState (val), u74 (val), useFocusNavigationSurface (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), useBulkPurchaseRequestListenerEffect (val)
    -- upvalues: BulkPurchasePromptStateEnum (val), GuiService (val), ScreenSizeContext (val)
    -- upvalues: FocusNavigationModalSurface (val), BulkPurchaseErrorContainer (val), BulkPurchaseSuccessContainer (val)
    -- upvalues: BulkPurchaseRequestContainer (val), BulkPurchasePartialSuccessContainer (val)
    local v1, u7 = React.useState(Vector2.new(0, 0))
    local u10 = useSelector(selectPromptState)
    local v2 = if not u74 then
        useFocusNavigationSurface({
            selectionGroupName = "BulkPurchaseApp",
            focusNavigableSurfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        })
    else
        nil

    useBulkPurchaseRequestListenerEffect()

    local v3 = {u10}
    React.useEffect(
        function() -- Line: 36; upvalues: u10 (val), BulkPurchasePromptStateEnum (upval), GuiService (upval)
            if u10 == BulkPurchasePromptStateEnum.None then
                GuiService.SelectedCoreObject = nil
            end
        end,
        v3
    )

    local createElement = React.createElement
    local Provider = ScreenSizeContext.Provider
    local createElement_2 = React.createElement
    local v4 = {}

    v4[React.Change.AbsoluteSize] = function(a1) -- Line: 46; upvalues: u7 (val)
        u7(a1.AbsoluteSize)
    end

    v4.ScreenInsets = Enum.ScreenInsets.None

    return createElement(
        Provider,
        {value = v1},
        createElement_2(
            "ScreenGui",
            v4,
            {
                FocusNavigationEffects = if not u74 then
                    React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ref = if u10 ~= BulkPurchasePromptStateEnum.None then v2 else nil,
                            Size = UDim2.fromScale(1, 1),
                            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
                            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                        },
                        {
                            Error = if u10 ~= BulkPurchasePromptStateEnum.Error then
                                nil
                            else
                                React.createElement(BulkPurchaseErrorContainer),
                            Success = if u10 ~= BulkPurchasePromptStateEnum.Success then
                                nil
                            else
                                React.createElement(BulkPurchaseSuccessContainer),
                            Request = if u10 ~= BulkPurchasePromptStateEnum.Request then
                                nil
                            else
                                React.createElement(BulkPurchaseRequestContainer),
                            PartialSuccess = if u10 ~= BulkPurchasePromptStateEnum.PartialSuccess then
                                nil
                            else
                                React.createElement(BulkPurchasePartialSuccessContainer),
                        }
                    )
                else
                    if u10 == BulkPurchasePromptStateEnum.None then
                        nil
                    else
                        React.createElement(
                            FocusNavigationModalSurface,
                            {selectionGroupName = "BulkPurchaseApp"},
                            {
                                Error = if u10 ~= BulkPurchasePromptStateEnum.Error then
                                    nil
                                else
                                    React.createElement(BulkPurchaseErrorContainer),
                                Success = if u10 ~= BulkPurchasePromptStateEnum.Success then
                                    nil
                                else
                                    React.createElement(BulkPurchaseSuccessContainer),
                                Request = if u10 ~= BulkPurchasePromptStateEnum.Request then
                                    nil
                                else
                                    React.createElement(BulkPurchaseRequestContainer),
                                PartialSuccess = if u10 ~= BulkPurchasePromptStateEnum.PartialSuccess then
                                    nil
                                else
                                    React.createElement(BulkPurchasePartialSuccessContainer),
                            }
                        ),
            }
        )
    )
end