-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.CloseConfirmationDialog
-- Decompile time: 11.10 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useMobilePage = require(AccountUpgrade.MobilePage.useMobilePage)
local FFlagLuaAppSsoLinkCandidate = require(AccountUpgrade.Flags.FFlagLuaAppSsoLinkCandidate)
local u46 = table.freeze({})

return function(a1)
    -- Line: 60
    -- upvalues: Foundation (val), useMobilePage (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FFlagLuaAppSsoLinkCandidate (val), u46 (val), useLocalization (val), React (val), View (val)
    -- upvalues: Icon (val), IconVariant (val), IconSize (val), Text (val), ButtonVariant (val), Dialog (val)
    -- upvalues: DialogSize (val), Orientation (val)
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local v3 = useMobilePage()
    local v4 = useFocusRoot({isAutoFocusRoot = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp})
    local v5 = (if not FFlagLuaAppSsoLinkCandidate then u46 else a1).testId
        or "account-upgrade-close-dialog"
    local v6 = useLocalization({
        titleText = if not v1.titleText then
            v1.titleKey or "Authentication.SignUp.Header.CancelAccountCreation"
        else
            nil,
        bodyText = if not v1.bodyText then
            v1.bodyKey or "Authentication.SignUp.Subtitle.YoureAlmostThereClose"
        else
            nil,
        continueSetupText = if not v1.primaryText then
            v1.primaryKey or "Authentication.SignUp.Action.ContinueSetup"
        else
            nil,
        cancelText = if not v1.secondaryText then
            v1.secondaryKey or "Authentication.SignUp.Action.Cancel"
        else
            nil,
    })
    local v7 = {}
    local titleText = v1.titleText or v6.titleText
    v7.titleText = titleText
    local bodyText = v1.bodyText or v6.bodyText
    v7.bodyText = bodyText
    local primaryText = v1.primaryText or v6.continueSetupText
    v7.continueSetupText = primaryText
    local secondaryText = v1.secondaryText or v6.cancelText
    v7.cancelText = secondaryText
    local v8, u80 = React.useState(false)
    local u84 = React.useRef(false)
    local onSignOut = a1.onSignOut
    local v9 = {onSignOut}
    local v10 = React.useCallback(
        function() -- Line: 90; upvalues: u84 (val), u80 (val), onSignOut (val)
            if u84.current then
                return
            end

            u84.current = true
            u80(true)
            onSignOut()
        end,
        v9
    )
    local onBack = a1.onBack
    local v11 = {onBack}
    v9 = React.useCallback(
        function() -- Line: 100; upvalues: u84 (val), onBack (val)
            if not u84.current then
                onBack()
            end
        end,
        v11
    )
    local v12 = ("%*--title"):format(v5)
    v11 = if not v1.icon then
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                LayoutOrder = 1,
                Text = v7.titleText,
                testId = v12,
            }
        )
    else
        React.createElement(
            View,
            {tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1},
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = v1.icon,
                        variant = IconVariant.Filled,
                        size = IconSize.Large,
                        style = v2.Color.System.Warning,
                        testId = ("%*--icon"):format(v5),
                    }
                ),
                Title = React.createElement(
                    Text,
                    {
                        tag = "fill auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                        LayoutOrder = 2,
                        Text = v7.titleText,
                        testId = v12,
                    }
                ),
            }
        )
    local v13 = {
        {
            text = v7.continueSetupText,
            variant = ButtonVariant.Emphasis,
            onActivated = v9,
            isDisabled = v8,
        },
        {
            text = v7.cancelText,
            variant = ButtonVariant.Standard,
            onActivated = v10,
            isLoading = v8,
        },
    }
    local createElement_5 = React.createElement
    local Root = Dialog.Root
    local v14 = {
        disablePortal = false,
        hasBackdrop = true,
        ref = v4,
        size = DialogSize.Small,
        testId = v5,
    }
    local v15 = {
        Header = React.createElement(
            View,
            {
                tag = "col gap-xsmall size-full-0 auto-y",
                LayoutOrder = 1,
                padding = {
                    top = UDim.new(0, v2.Size.Size_450),
                    bottom = UDim.new(0, v2.Padding.Large),
                },
                testId = ("%*--header"):format(v5),
            },
            {
                Title = v11,
                Body = React.createElement(
                    Dialog.Text,
                    {LayoutOrder = 2, Text = v7.bodyText}
                ),
            }
        ),
    }
    local createElement_8 = React.createElement
    local Actions = Dialog.Actions
    local v16 = {LayoutOrder = 3, actions = v13}
    local Vertical = if not v3 then Orientation.Horizontal else Orientation.Vertical
    v16.orientation = Vertical
    v15.Actions = createElement_8(Actions, v16)

    return createElement_5(Root, v14, v15)
end