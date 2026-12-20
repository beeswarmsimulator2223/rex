-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.InsufficientRobuxDialog
-- Decompile time: 18.69 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useNavigation = (require(Parent.Navigation)).useNavigation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NumberLocalization = require(Parent.Localization).NumberLocalization
local useOpenRobuxUpsell = require(script.Parent.useOpenRobuxUpsell)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase)
local FFlagProfileInspectAndBuyAutoFocus = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyAutoFocus)
local FFlagProfileInspectAndBuyKeepUpsellDialogOpen = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyKeepUpsellDialogOpen)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 = require(ProfilePlatform.Flags.FFlagSocialEnableProfileInspectAndBuyAnalyticsV2)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local View = Foundation.View
local Text = Foundation.Text
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Orientation = Foundation.Enums.Orientation
local IconName = Foundation.Enums.IconName
local getIconRichText = Foundation.Utility.getIconRichText

local function AmountLine(a1)
    -- Line: 44
    -- upvalues: NumberLocalization (val), LocalizationService (val), React (val), View (val), Text (val)
    -- upvalues: getIconRichText (val), IconName (val)
    -- types: a1: table
    local v1 = NumberLocalization.localize(a1.amount, LocalizationService.RobloxLocaleId)
    local v2 = if not a1.isAlert then
        "text-body-medium content-default"
    else
        "text-title-medium content-alert"

    return React.createElement(
        View,
        {tag = "row align-y-center gap-large size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            Label = React.createElement(
                View,
                {LayoutOrder = 1, tag = "fill auto-y"},
                {
                    Text = React.createElement(
                        Text,
                        {Text = a1.label, tag = ("auto-xy text-align-x-left %*"):format(v2)}
                    ),
                }
            ),
            Amount = React.createElement(
                View,
                {LayoutOrder = 2, tag = "auto-xy"},
                {
                    Text = React.createElement(
                        Text,
                        {
                            RichText = true,
                            Text = ("%* %*"):format(getIconRichText(IconName.Robux), v1),
                            tag = ("auto-xy text-align-x-right %*"):format(v2),
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 83
    -- upvalues: useNavigation (val), FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 (val)
    -- upvalues: useProfileAnalyticsContext (val), FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase (val)
    -- upvalues: RobloxAppHooks (val), React (val), EventNames (val), useLocalization (val), useOpenRobuxUpsell (val)
    -- upvalues: FFlagProfileInspectAndBuyKeepUpsellDialogOpen (val), FFlagProfileInspectAndBuyAutoFocus (val)
    -- upvalues: ReactFocusNavigation (val), FocusNavigationEventNameEnum (val), InputHandlers (val), AppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), Dialog (val), DialogSize (val), View (val), AmountLine (val)
    -- upvalues: Orientation (val), ButtonVariant (val)
    -- types: a1: table
    local v1, v2
    local u2 = useNavigation()
    local u6 = if not FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
        nil
    else
        useProfileAnalyticsContext()
    local params = a1.navigation.state.params or {}
    local u14 = params.totalPrice or 0
    local v3 = if not FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase then
        nil
    else
        RobloxAppHooks.useLocalRobuxBalance()
    local u26 = if not FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase then
        params.robuxBalance or 0
    else
        if v3 == nil then params.robuxBalance or 0 else v3
    local v4 = math.max(u14 - u26, 0)

    if FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
        local v5 = {u6, u14}
        React.useEffect(
            function() -- Line: 99; upvalues: u6 (val), EventNames (upval), u14 (val)
                u6.fireAnalyticsEvent(
                    EventNames.InspectAvatarInsufficientRobuxShown,
                    {totalPrice = u14}
                )
            end,
            v5
        )
    end

    local v6 = useLocalization({
        title = "IAPExperience.InsufficientRobux.Title.InsufficientRobux",
        currentBalance = "IAPExperience.InsufficientRobux.Text.CurrentBalance",
        missingRobux = "IAPExperience.InsufficientRobux.Text.MissingRobux",
        orderTotal = "IAPExperience.PurchasePrompt.Label.TotalPriceV2",
        buyRobux = "IAPExperience.InsufficientRobux.Action.BuyRobux",
    })
    local v7 = {u2}
    local u62 = React.useCallback(
        function() -- Line: 114; upvalues: u2 (val)
            u2.goBack()
        end,
        v7
    )
    local u66 = useOpenRobuxUpsell(u14)

    if not FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
        v7 = nil
    else
        v1 = {u66, u6, u14}
        v7 = React.useCallback(
            function() -- Line: 120; upvalues: u6 (val), EventNames (upval), u14 (val), u66 (val)
                u6.fireAnalyticsEvent(
                    EventNames.InspectAvatarBuyRobuxClicked,
                    {totalPrice = u14}
                )

                u66()
            end,
            v1
        )
    end

    if FFlagProfileInspectAndBuyKeepUpsellDialogOpen then
        v2 = {u26, u14, u62}
        React.useEffect(
            function() -- Line: 129; upvalues: u26 (val), u14 (val), u62 (val)
                if u14 <= u26 then
                    u62()
                end
            end,
            v2
        )
    end

    local v8 = nil
    v1 = nil

    if FFlagProfileInspectAndBuyAutoFocus then
        local v9
        v2, v9 = ReactFocusNavigation.useDefaultFocusBehavior()
        v8 = v2
        v1 = v9
    end

    return React.createElement(
        AppFocusRoot,
        {
            isAutoFocusRoot = true,
            isIsolated = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
            customEventHandlers = React.useMemo(
                function()
                    -- Line: 141
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u62 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 144; upvalues: u62 (upval)
                            a1:cancel()
                            u62()
                        end),
                    }

                    return v1
                end,
                {u62}
            ),
        },
        {
            Dialog = React.createElement(
                Dialog.Root,
                {
                    hasBackdrop = true,
                    size = DialogSize.Small,
                    onClose = u62,
                    ref = if not FFlagProfileInspectAndBuyAutoFocus then nil else v1,
                },
                {
                    Title = React.createElement(
                        Dialog.Title,
                        {LayoutOrder = 1, text = v6.title}
                    ),
                    Content = React.createElement(
                        Dialog.Content,
                        {LayoutOrder = 2},
                        {
                            PriceBoxPadding = React.createElement(
                                View,
                                {tag = "size-full-0 auto-y padding-xxsmall"},
                                {
                                    PriceBox = React.createElement(
                                        View,
                                        {
                                            tag = "col gap-large size-full-0 auto-y padding-medium stroke-standard stroke-default radius-medium",
                                        },
                                        {
                                            BalanceLines = React.createElement(
                                                View,
                                                {LayoutOrder = 1, tag = "col gap-xsmall size-full-0 auto-y"},
                                                {CurrentBalance = React.createElement(
                                                    AmountLine,
                                                    {layoutOrder = 1, label = v6.currentBalance, amount = u26}
                                                ), MissingRobux = React.createElement(
                                                    AmountLine,
                                                    {layoutOrder = 2, isAlert = true, label = v6.missingRobux, amount = v4}
                                                )}
                                            ),
                                            OrderTotal = React.createElement(
                                                AmountLine,
                                                {layoutOrder = 2, label = v6.orderTotal, amount = u14}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    Actions = React.createElement(
                        Dialog.Actions,
                        {
                            LayoutOrder = 3,
                            orientation = Orientation.Horizontal,
                            actions = {
                                {
                                    text = v6.buyRobux,
                                    variant = ButtonVariant.Emphasis,
                                    ref = if not FFlagProfileInspectAndBuyAutoFocus then nil else v8,
                                    onActivated = if not FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then u66 else v7,
                                },
                            },
                        }
                    ),
                }
            ),
        }
    )
end