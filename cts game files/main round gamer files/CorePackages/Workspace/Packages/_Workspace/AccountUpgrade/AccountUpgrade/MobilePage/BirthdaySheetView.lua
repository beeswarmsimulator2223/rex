-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.MobilePage.BirthdaySheetView
-- Decompile time: 11.68 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local AuthSignup = require(Parent.AuthSignup)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local AccountUpgradeDialogActions = require(AccountUpgrade.SuccessModal.AccountUpgradeDialogActions)
local BirthdayPicker = AuthSignup.Components.BirthdayPicker
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local View = Foundation.View
local Text = Foundation.Text
local IconButton = Foundation.IconButton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local u44 = {}
u44[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u44[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 57
    -- upvalues: Foundation (val), React (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u44 (val), View (val)
    -- upvalues: StateLayerAffordance (val), Text (val), IconButton (val), IconName (val), InputSize (val)
    -- upvalues: BirthdayPicker (val), AccountUpgradeDialogActions (val), ButtonVariant (val), ReactRoblox (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local v2 = Foundation.Hooks.useOverlay()
    local Large = v1.Radius.Large
    local Backdrop = v1.Color.Common.Backdrop
    local slideProgress = a1.slideProgress
    local isCentered = a1.isCentered
    local onDismiss = a1.onDismiss
    local v3 = {onDismiss}
    v3 = React.createElement(
        View,
        {
            tag = "size-full",
            ZIndex = 200,
            testId = "account-upgrade-birthday-sheet",
            ref = useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u44,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 66
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onDismiss (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1) -- Line: 69; upvalues: onDismiss (upval)
                                onDismiss()
                                a1:cancel()
                            end),
                        }

                        return v1
                    end,
                    v3
                ),
            }),
            selectionGroup = {
                SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            },
        },
        {
            Backdrop = React.createElement(
                View,
                {
                    tag = "position-center-center anchor-center-center",
                    testId = "account-upgrade-birthday-sheet--backdrop",
                    Size = UDim2.fromScale(2, 2),
                    backgroundStyle = slideProgress:map(function(a1) -- Line: 102; upvalues: Backdrop (val); types: a1: number
                        return {
                            Color3 = Backdrop.Color3,
                            Transparency = math.lerp(1, Backdrop.Transparency, a1),
                        }
                    end),
                    stateLayer = {affordance = StateLayerAffordance.None},
                    onActivated = a1.onDismiss,
                }
            ),
            Panel = React.createElement(
                View,
                {
                    tag = "col gap-medium size-full-0 auto-y radius-large bg-surface-100",
                    ZIndex = 2,
                    testId = "account-upgrade-birthday-sheet--panel",
                    AnchorPoint = slideProgress:map(function(a1) -- Line: 118; upvalues: isCentered (val); types: a1: number
                        return Vector2.new(0.5, if not isCentered then a1 else 0.5)
                    end),
                    Position = slideProgress:map(function(a1)
                        -- Line: 121
                        -- upvalues: isCentered (val), Large (val)
                        -- types: a1: number
                        if isCentered then
                            return UDim2.fromScale(0.5, 1.5 - a1)
                        end

                        return UDim2.new(0.5, 0, 1, Large * a1)
                    end),
                    padding = {
                        top = UDim.new(0, v1.Padding.Large),
                        left = UDim.new(0, v1.Padding.Large),
                        right = UDim.new(0, v1.Padding.Large),
                        bottom = UDim.new(0, if not isCentered then Large + v1.Padding.Large else v1.Padding.Large),
                    },
                    stateLayer = {affordance = StateLayerAffordance.None},
                    onActivated = function() -- Line: 136
                    end,
                },
                {
                    SizeConstraint = if not isCentered then
                        nil
                    else
                        React.createElement(
                            "UISizeConstraint",
                            {MaxSize = Vector2.new(540, (1 / 0))}
                        ),
                    Header = React.createElement(
                        View,
                        {tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1},
                        {
                            Title = React.createElement(
                                Text,
                                {
                                    tag = "fill auto-y text-heading-small text-align-x-left content-emphasis",
                                    LayoutOrder = 1,
                                    Text = a1.titleText,
                                }
                            ),
                            Close = React.createElement(
                                IconButton,
                                {
                                    LayoutOrder = 2,
                                    testId = "account-upgrade-birthday-sheet--close",
                                    icon = IconName.X,
                                    size = InputSize.Medium,
                                    onActivated = a1.onDismiss,
                                }
                            ),
                        }
                    ),
                    Picker = React.createElement(
                        View,
                        {tag = "col size-full-0 auto-y", LayoutOrder = 2},
                        {
                            Wheels = React.createElement(
                                BirthdayPicker,
                                {
                                    layoutOrder = 1,
                                    minAgeAllowed = a1.minAgeAllowed,
                                    requireManualSelection = a1.requireManualSelection,
                                    updateBirthday = a1.updateBirthday,
                                    initialMonth = a1.initialMonth,
                                    initialDay = a1.initialDay,
                                    initialYear = a1.initialYear,
                                }
                            ),
                        }
                    ),
                    AgeSummary = if not a1.ageSummaryText then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                tag = "size-full-0 auto-y text-label-medium text-wrap text-align-x-center content-default",
                                LayoutOrder = 3,
                                testId = "account-upgrade-birthday-sheet--age-summary",
                                Text = a1.ageSummaryText,
                            }
                        ),
                    Actions = React.createElement(
                        AccountUpgradeDialogActions,
                        {
                            LayoutOrder = 4,
                            testId = "account-upgrade-birthday-sheet-actions",
                            buttons = {
                                {
                                    text = a1.confirmText,
                                    variant = ButtonVariant.Emphasis,
                                    onActivated = a1.onConfirmActivated,
                                    isDisabled = not a1.isConfirmEnabled,
                                },
                            },
                        }
                    ),
                }
            ),
        }
    )

    if v2 == nil then
        return v3
    end

    return ReactRoblox.createPortal(v3, v2)
end