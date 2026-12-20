-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiDialog
-- Decompile time: 7.17 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local Orientation = Foundation.Enums.Orientation

return React.memo(function(a1)
    -- Line: 51
    -- upvalues: React (val), ButtonVariant (val), Dialog (val), Orientation (val)
    -- types: a1: table
    local bodyText = a1.bodyText or a1.bodyComponent
    local useCallback = React.useCallback
    local v1 = {a1.primaryButtonAction, a1.primaryButtonSideEffectAction}
    local v2 = useCallback(
        function() -- Line: 54; upvalues: a1 (val)
            if a1.primaryButtonAction then
                a1.primaryButtonAction()

                if a1.primaryButtonSideEffectAction then
                    a1.primaryButtonSideEffectAction()
                end
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.secondaryButtonAction, a1.secondaryButtonSideEffectAction}
    local v4 = useCallback_2(
        function() -- Line: 63; upvalues: a1 (val)
            if a1.secondaryButtonAction then
                a1.secondaryButtonAction()

                if a1.secondaryButtonSideEffectAction then
                    a1.secondaryButtonSideEffectAction()
                end
            end
        end,
        v3
    )
    v1 = nil

    if a1.primaryButtonAction or a1.primaryButtonText or a1.primaryButtonIcon then
        v1 = v1 or {}
        table.insert(
            v1,
            {
                testId = "--sdui-dialog-primary-button",
                variant = ButtonVariant.Emphasis,
                text = a1.primaryButtonText,
                icon = a1.primaryButtonIcon,
                onActivated = v2,
                inputDelay = a1.primaryButtonInputDelay,
            }
        )
    end

    if a1.secondaryButtonAction or a1.secondaryButtonText or a1.secondaryButtonIcon then
        v1 = v1 or {}
        table.insert(
            v1,
            {
                testId = "--sdui-dialog-secondary-button",
                variant = ButtonVariant.Standard,
                text = a1.secondaryButtonText,
                icon = a1.secondaryButtonIcon,
                onActivated = v4,
                inputDelay = a1.secondaryButtonInputDelay,
            }
        )
    end

    local createElement = React.createElement
    local Root = Dialog.Root
    local v5 = {size = a1.size, onClose = a1.onClose}
    v5.disablePortal = if a1.disablePortal == nil then true else a1.disablePortal
    v5.hasBackdrop = if a1.hasBackdrop == nil then true else a1.hasBackdrop
    local v6 = {}
    local v7 = a1.titleText and React.createElement(
        Dialog.Title,
        {text = a1.titleText}
    )
        or nil
    v6.DialogTitle = v7

    if not a1.image then
        v7 = nil
    else
        local createElement_3 = React.createElement
        local HeroMedia = Dialog.HeroMedia
        v7 = createElement_3(
            HeroMedia,
            {
                media = a1.image,
                aspectRatio = if a1.imageHeight == nil then
                    a1.imageAspectRatio or 1.7777777777777777
                else
                    a1.imageAspectRatio,
                mediaStyle = a1.imageStyle,
                height = a1.imageHeight,
                scaleType = a1.imageScaleType,
            }
        )
            or nil
    end

    v6.DialogMedia = v7

    if not bodyText then
        v7 = nil
    else
        local createElement_4 = React.createElement
        local Content = Dialog.Content
        v7 = createElement_4(
            Content,
            {LayoutOrder = 2},
            {
                BodyContent = if a1.bodyComponent then
                    a1.bodyComponent
                else
                    if not a1.bodyText then
                        nil
                    else
                        React.createElement(
                            Dialog.Text,
                            {Text = a1.bodyText}
                        ),
            }
        )
            or nil
    end

    v6.DialogContent = v7

    if not v1 then
        v7 = nil
    else
        local createElement_6 = React.createElement
        local Actions = Dialog.Actions
        local v8 = {LayoutOrder = 3, actions = v1, label = a1.actionsLabel}
        local actionsOrientation = a1.actionsOrientation or Orientation.Horizontal
        v8.orientation = actionsOrientation
        v7 = createElement_6(Actions, v8) or nil
    end

    v6.DialogActions = v7

    return createElement(Root, v5, v6)
end)