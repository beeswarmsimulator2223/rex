-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.MobilePage.AccountUpgradePageView
-- Decompile time: 27.29 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local LegalTextWithLinks = require(Parent.AuthCommon).Components.LegalTextWithLinks
local AccountUpgradeFields = require(AccountUpgrade.Components.AccountUpgradeFields)
local AccountUpgradeFieldError = require(AccountUpgrade.Components.AccountUpgradeFieldError)
local CloseConfirmationDialog = require(AccountUpgrade.Components.CloseConfirmationDialog)
local MarketingConsentCheckbox = require(AccountUpgrade.Components.MarketingConsentCheckbox)
local AccountUpgradeField = require(AccountUpgrade.AccountUpgradeField)
local FFlagAccountUpgradeOAuthDialogFitsContent = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthDialogFitsContent)
local FFlagAccountUpgradeOAuthTelemetry = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthTelemetry)
local BirthdaySheet = require(script.Parent.BirthdaySheet)
local FFlagAccountUpgradeFullPageInOverlay = require(script.Parent.FFlagAccountUpgradeFullPageInOverlay)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ScrollView = Foundation.ScrollView
local HeaderBar = Foundation.HeaderBar
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local IconName = Foundation.Enums.IconName
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local u86 = {}
u86[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u86[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function noop() -- Line: 52
end

local function sinkPress() -- Line: 54
end

local function OverlayPageLayer(a1)
    -- Line: 63
    -- upvalues: ReactRoblox (val), React (val), View (val), StateLayerAffordance (val), sinkPress (val)
    -- types: a1: table
    return ReactRoblox.createPortal(
        React.createElement(
            View,
            {tag = "size-full", ZIndex = 100, testId = "AccountUpgradePageLayer"},
            {
                Background = React.createElement(
                    View,
                    {
                        tag = "position-center-center anchor-center-center bg-surface-0",
                        ZIndex = 1,
                        testId = "AccountUpgradePageBackground",
                        Size = UDim2.fromScale(2, 2),
                        stateLayer = {affordance = StateLayerAffordance.None},
                        selection = {Selectable = false},
                        onActivated = sinkPress,
                    }
                ),
                Content = React.createElement(
                    View,
                    {tag = "size-full", ZIndex = 2},
                    a1.children
                ),
            }
        ),
        a1.overlay
    )
end

return function(a1)
    -- Line: 88
    -- upvalues: Foundation (val), useLastInputMode (val), React (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u86 (val)
    -- upvalues: FFlagAccountUpgradeFullPageInOverlay (val), FullscreenPageWithSafeArea (val), OverlayPageLayer (val)
    -- upvalues: View (val), HeaderBar (val), Text (val), IconName (val), ScrollView (val), ScrollBarVisibility (val)
    -- upvalues: AccountUpgradeFields (val), InputSize (val), MarketingConsentCheckbox (val), noop (val), Button (val)
    -- upvalues: ButtonVariant (val), AccountUpgradeFieldError (val), FFlagAccountUpgradeOAuthDialogFitsContent (val)
    -- upvalues: LegalTextWithLinks (val), AccountUpgradeField (val), BirthdaySheet (val)
    -- upvalues: FFlagAccountUpgradeOAuthTelemetry (val), CloseConfirmationDialog (val)
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local v3 = not a1.isSaveEnabled and not a1.isSubmitting
    local onClose = a1.onClose
    local onSignOut = a1.onSignOut
    local v4 = useLastInputMode() == "Focus"
    local v5 = {onClose}
    local v6 = React.useMemo(
        function() -- Line: 96; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 99; upvalues: onClose (upval)
                    if onClose then
                        onClose()
                    end

                    a1:cancel()
                end),
            }

            return v1
        end,
        v5
    )
    v5 = {isAutoFocusRoot = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp}
    local isBirthdayPickerOpen = a1.isBirthdayPickerOpen or a1.isCloseConfirmationOpen
    v5.isFocusable = not isBirthdayPickerOpen
    v5.eventMap = u86
    v5.eventHandlers = v6
    local v7 = useFocusRoot(v5)
    v5 = nil

    if FFlagAccountUpgradeFullPageInOverlay then
        v5 = Foundation.Hooks.useOverlay()
    end

    local v8 = FullscreenPageWithSafeArea
    local v9 = {
        includeStatusBar = true,
        BackgroundTransparency = 0,
        BackgroundColor3 = v2.Color.Surface.Surface_0.Color3,
    }

    if v5 ~= nil then
        v8 = OverlayPageLayer
        v9 = {overlay = v5}
    end

    local createElement = React.createElement
    local v10 = {}
    local createElement_2 = React.createElement
    local v11 = {tag = "col size-full bg-surface-0", testId = "AccountUpgradePage", ref = v7}
    v11.selectionGroup = {
        SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
        SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    }
    local v12 = {}
    local createElement_3 = React.createElement
    local Root = HeaderBar.Root
    local v13 = {Leading = React.createElement(HeaderBar.Leading)}
    v13.Content = React.createElement(
        HeaderBar.Content,
        nil,
        {
            Title = React.createElement(
                Text,
                {
                    tag = "auto-xy text-heading-medium content-emphasis",
                    testId = "AccountUpgradePageTitle",
                    Text = a1.titleText,
                }
            ),
        }
    )
    v13.Trailing = React.createElement(
        HeaderBar.Trailing,
        nil,
        {
            Actions = if not onClose or v4 then
                nil
            else
                React.createElement(
                    HeaderBar.Actions,
                    {actions = {{id = "close", icon = IconName.X, onActivated = onClose}}}
                ),
        }
    )
    v12.Header = createElement_3(
        Root,
        {LayoutOrder = 1, testId = "AccountUpgradePageHeader"},
        v13
    )
    local createElement_8 = React.createElement
    local v14 = {
        tag = "fill size-full-0",
        LayoutOrder = 2,
        testId = "AccountUpgradePageScroll",
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(1, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            scrollBarVisibility = ScrollBarVisibility.Auto,
        },
    }
    v13 = {}
    local createElement_9 = React.createElement
    local v15 = {
        Subtitle = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                LayoutOrder = 1,
                testId = "AccountUpgradeSubtitle",
                Text = a1.subtitleText,
            }
        ),
    }
    local createElement_11 = React.createElement
    local v16 = {boldLabels = true, LayoutOrder = 2, form = a1, size = InputSize.Large}
    v15.Fields = createElement_11(AccountUpgradeFields, v16)

    if a1.marketingConsentText == nil then
        v1 = nil
    else
        local createElement_12 = React.createElement
        v16 = {
            smallGap = true,
            LayoutOrder = 3,
            text = a1.marketingConsentText,
            isChecked = a1.isMarketingConsentChecked == true,
        }
        local isSubmitting = a1.isSubmitting or a1.isMarketingConsentDisabled == true
        v16.isDisabled = isSubmitting
        local onMarketingConsentToggled = a1.onMarketingConsentToggled or noop
        v16.onToggled = onMarketingConsentToggled
        v16.size = InputSize.Small
        v1 = createElement_12(MarketingConsentCheckbox, v16)
    end

    v15.MarketingConsent = v1
    local createElement_13 = React.createElement
    local v17 = {}
    local createElement_14 = React.createElement
    local v18 = {LayoutOrder = 1, testId = "AccountUpgradePageSaveButton", text = a1.saveText}
    local Standard = if not v3 then ButtonVariant.Emphasis else ButtonVariant.Standard
    v18.variant = Standard
    v18.size = InputSize.Large
    v18.width = UDim.new(1, 0)
    v18.onActivated = a1.onSaveActivated
    v18.isDisabled = v3
    v18.isLoading = a1.isSubmitting
    v17.Save = createElement_14(Button, v18)
    v17.Error = React.createElement(
        AccountUpgradeFieldError,
        {LayoutOrder = 2, testId = "AccountUpgradeSubmitError", text = a1.submitError}
    )
    v17.LegalText = if not FFlagAccountUpgradeOAuthDialogFitsContent or not a1.legalText then
        nil
    else
        React.createElement(
            LegalTextWithLinks,
            {
                LayoutOrder = 3,
                testId = "AccountUpgradeLegalText",
                text = a1.legalText,
                onLinkActivated = a1.onLegalLinkActivated,
            }
        )
    v15.Actions = createElement_13(
        View,
        {
            tag = "col gap-small size-full-0 auto-y",
            LayoutOrder = 4,
            testId = "AccountUpgradePageActions",
        },
        v17
    )
    v13.Content = createElement_9(
        View,
        {tag = "col gap-xxlarge size-full-0 auto-y padding-x-large padding-y-medium"},
        v15
    )
    v12.Scroll = createElement_8(ScrollView, v14, v13)
    v12.BirthdayPicker = if a1.fieldStates[AccountUpgradeField.Birthday] == nil then
        nil
    else
        React.createElement(
            BirthdaySheet,
            {
                isOpen = a1.isBirthdayPickerOpen,
                birthday = a1.birthday,
                onClose = a1.onBirthdayPickerClosed,
                onConfirm = a1.onBirthdayConfirmed,
                onAllPicked = if not FFlagAccountUpgradeOAuthTelemetry then nil else a1.onBirthdayPickerAllPicked,
            }
        )
    v12.CloseConfirmation = if not a1.isCloseConfirmationOpen or not onSignOut then
        nil
    else
        React.createElement(
            CloseConfirmationDialog,
            {onBack = a1.onCloseConfirmationBack, onSignOut = onSignOut}
        )
    v10.Page = createElement_2(View, v11, v12)

    return createElement(v8, v9, v10)
end