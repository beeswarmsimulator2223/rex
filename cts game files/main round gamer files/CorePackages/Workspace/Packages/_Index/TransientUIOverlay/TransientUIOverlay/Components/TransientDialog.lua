-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TransientUIOverlay.TransientUIOverlay.Components.TransientDialog
-- Decompile time: 8.56 ms

local TransientUIOverlay = script:FindFirstAncestor("TransientUIOverlay")
local Parent = TransientUIOverlay.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local FoundationProvider = Foundation.FoundationProvider
local Orientation = Foundation.Enums.Orientation
local usePreferences = Foundation.Hooks.usePreferences

require(TransientUIOverlay.Types)

local GetTransientUIOverlayStore = require(TransientUIOverlay.Stores.GetTransientUIOverlayStore)

return function(a1)
    -- Line: 23
    -- upvalues: usePreferences (val), ButtonVariant (val), GetTransientUIOverlayStore (val), React (val), Dialog (val)
    -- upvalues: DialogSize (val), Orientation (val), FoundationProvider (val)
    local v1 = usePreferences()
    local v2 = {}
    local primaryActionText = a1.primaryActionText
    local onPrimaryActivated = a1.onPrimaryActivated

    if primaryActionText ~= nil and onPrimaryActivated ~= nil then
        table.insert(
            v2,
            {
                text = primaryActionText,
                variant = ButtonVariant.Emphasis,
                onActivated = function() -- Line: 33; upvalues: GetTransientUIOverlayStore (upval), onPrimaryActivated (val)
                    GetTransientUIOverlayStore(false).clearDialog()
                    onPrimaryActivated()
                end,
            }
        )
    end

    table.insert(
        v2,
        {
            text = a1.secondaryActionText,
            variant = ButtonVariant.Standard,
            onActivated = function() -- Line: 42; upvalues: GetTransientUIOverlayStore (upval), a1 (val)
                GetTransientUIOverlayStore(false).clearDialog()
                a1.onSecondaryActivated()
            end,
        }
    )

    local v3 = React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "transient-ui-dialog",
            onClose = if a1.onClose == nil then
                nil
            else
                function() -- Line: 52; upvalues: GetTransientUIOverlayStore (upval), a1 (val)
                    GetTransientUIOverlayStore(false).clearDialog()
                    a1.onClose()
                end,
            size = DialogSize.Small,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = a1.title}
            ),
            Content = if a1.body == nil then
                nil
            else
                React.createElement(
                    Dialog.Content,
                    {LayoutOrder = 2},
                    {
                        Body = React.createElement(
                            Dialog.Text,
                            {LayoutOrder = 1, Text = a1.body}
                        ),
                    }
                ),
            Actions = React.createElement(
                Dialog.Actions,
                {LayoutOrder = 3, orientation = Orientation.Horizontal, actions = v2}
            ),
        }
    )

    if a1.colorMode ~= nil then
        return (React.createElement(
            "Folder",
            nil,
            {
                Provider = React.createElement(
                    FoundationProvider,
                    {
                        colorMode = a1.colorMode,
                        device = a1.device,
                        preferences = {
                            preferredTextSize = v1.preferredTextSize,
                            preferredTransparency = v1.preferredTransparency,
                            reducedMotion = v1.reducedMotion,
                        },
                    },
                    {Dialog = v3}
                ),
            }
        ))
    end

    return v3
end