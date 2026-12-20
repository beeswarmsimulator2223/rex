-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.ConfirmationDialog
-- Decompile time: 10.89 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local Orientation = Foundation.Enums.Orientation
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppPlayButtonPrivatePT = SharedFlags.FFlagLuaAppPlayButtonPrivatePT
local FFlagAppBloxConfirmationDialogBackCloses = SharedFlags.FFlagAppBloxConfirmationDialogBackCloses
local FFlagSplitPaneUnsavedDialogAlertStyle = SharedFlags.FFlagSplitPaneUnsavedDialogAlertStyle
local FFlagAppBloxConfirmationDialogConfirmVariant = SharedFlags.FFlagAppBloxConfirmationDialogConfirmVariant
local u42 = {}
u42[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u42[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local FFlagEnableSplitPane = (require(Parent.SharedFlags)).FFlagEnableSplitPane

return function(a1)
    -- Line: 70
    -- upvalues: useLocalization (val), FFlagAppBloxConfirmationDialogBackCloses (val), React (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u42 (val), useDefaultFocusBehavior (val)
    -- upvalues: FFlagLuaAppPlayButtonPrivatePT (val), FFlagAppBloxConfirmationDialogConfirmVariant (val)
    -- upvalues: ButtonVariant (val), FFlagSplitPaneUnsavedDialogAlertStyle (val), Dialog (val)
    -- upvalues: FFlagEnableSplitPane (val), Orientation (val)
    -- types: a1: table
    local onClose, v1
    local v2 = useLocalization({
        confirmButtonText = "CommonUI.Controls.Action.Confirm",
        cancelButtonText = "CommonUI.Controls.Action.Cancel",
    })

    if not FFlagAppBloxConfirmationDialogBackCloses then
        onClose = a1.onCancel
    else
        onClose = a1.onClose

        if not onClose then
            onClose = a1.onCancel
        end
    end

    local v3 = {onClose}
    v3, v1 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u42,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 85
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 91; upvalues: onClose (upval)
                            onClose()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v3
            ),
        }))
    )
    local v4 = nil

    if FFlagLuaAppPlayButtonPrivatePT then
        local v5 = {}
        local confirmButtonVariant = if not FFlagAppBloxConfirmationDialogConfirmVariant then
            ButtonVariant.Emphasis
        else
            if not a1.confirmButtonVariant then
                ButtonVariant.Emphasis
            else
                a1.confirmButtonVariant
        v5.variant = confirmButtonVariant
        local confirmButtonText = a1.confirmButtonText or v2.confirmButtonText
        v5.text = confirmButtonText
        v5.onActivated = a1.onConfirm
        v5.ref = v3
        local v6 = {}
        local cancelButtonVariant = if not FFlagSplitPaneUnsavedDialogAlertStyle then
            ButtonVariant.Standard
        else
            if not a1.cancelButtonVariant then
                ButtonVariant.Standard
            else
                a1.cancelButtonVariant
        v6.variant = cancelButtonVariant
        local cancelButtonText = a1.cancelButtonText or v2.cancelButtonText
        v6.text = cancelButtonText
        v6.onActivated = a1.onCancel
        v6.ref = if not a1.hideConfirmButton then nil else v3
        v4 = if not a1.hideConfirmButton then {v5, v6} else {v6}
    end

    local createElement = React.createElement
    local Root = Dialog.Root
    local v7 = {
        hasBackdrop = if not FFlagEnableSplitPane then
            true
        else
            if a1.hasBackdrop == nil then true else a1.hasBackdrop,
        disablePortal = a1.disablePortal,
    }
    v7.size = if not FFlagLuaAppPlayButtonPrivatePT then nil else a1.size
    v7.ref = v1
    v7.onClose = if FFlagEnableSplitPane then
        if a1.onClose == nil then
            if not a1.showCloseButton then nil else a1.onCancel
        else
            a1.onClose
    else
        if not FFlagAppBloxConfirmationDialogBackCloses then
            if not a1.showCloseButton then nil else a1.onCancel
        else
            if a1.onClose == nil then
                if not a1.showCloseButton then nil else a1.onCancel
            else
                a1.onClose
    local v8 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = a1.title}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v9 = {
        DialogText = React.createElement(
            Dialog.Text,
            {Text = a1.body}
        ),
    }
    v8.DialogContent = createElement_3(Content, nil, v9)
    local createElement_5 = React.createElement
    local Actions = Dialog.Actions
    local v10 = {
        orientation = if not FFlagLuaAppPlayButtonPrivatePT then
            nil
        else
            if not a1.orientButtonsVertically then nil else Orientation.Vertical,
    }

    if not FFlagLuaAppPlayButtonPrivatePT then
        v9 = {}
        local v11 = {}
        local confirmButtonVariant_2 = if not FFlagAppBloxConfirmationDialogConfirmVariant then
            ButtonVariant.Emphasis
        else
            if not a1.confirmButtonVariant then
                ButtonVariant.Emphasis
            else
                a1.confirmButtonVariant
        v11.variant = confirmButtonVariant_2
        local confirmButtonText_2 = a1.confirmButtonText or v2.confirmButtonText
        v11.text = confirmButtonText_2
        v11.onActivated = a1.onConfirm
        v11.ref = v3
        local v12 = {}
        local cancelButtonVariant_2 = if not FFlagSplitPaneUnsavedDialogAlertStyle then
            ButtonVariant.Standard
        else
            if not a1.cancelButtonVariant then
                ButtonVariant.Standard
            else
                a1.cancelButtonVariant
        v12.variant = cancelButtonVariant_2
        local cancelButtonText_2 = a1.cancelButtonText or v2.cancelButtonText
        v12.text = cancelButtonText_2
        v12.onActivated = a1.onCancel
        v9[1] = v11
        v9[2] = v12
    else
        v9 = v4
    end

    v10.actions = v9
    v8.DialogActions = createElement_5(Actions, v10)

    return createElement(Root, v7, v8)
end