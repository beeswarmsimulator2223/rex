-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.Actions.DialogActions
-- Decompile time: 2.53 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ButtonGroup = require(Foundation.Components.ButtonGroup)

require(Foundation.Enums.ButtonVariant)

local DialogSize = require(Foundation.Enums.DialogSize)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local Orientation = require(Foundation.Enums.Orientation)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local withDefaults = require(Foundation.Utility.withDefaults)
local useDialogVariants = require(script.Parent.Parent.useDialogVariants).useDialogVariants
local useDialog = require(script.Parent.Parent.useDialog)
local u58 = {orientation = Orientation.Horizontal}

return function(a1)
    -- Line: 57
    -- upvalues: withDefaults (val), u58 (val), useDialogVariants (val), useDialog (val), DialogSize (val)
    -- upvalues: Orientation (val), React (val), View (val), ButtonGroup (val), FillBehavior (val), Text (val)
    -- types: a1: table
    local v1 = withDefaults(a1, u58)
    local v2 = useDialogVariants()
    local v3 = useDialog()
    local v4 = v3.responsiveSize == DialogSize.Small
    local v5 = false

    if v1.orientation == Orientation.Vertical then
        v5 = v4
    end

    local createElement = React.createElement
    local v6 = {
        tag = "col size-full-0 auto-y",
        LayoutOrder = v1.LayoutOrder,
        testId = ("%*--actions"):format(v3.testId),
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {LayoutOrder = 1}
    local actions = v1.actions or {}
    v8.buttons = actions
    local Vertical = if not v5 then Orientation.Horizontal else Orientation.Vertical
    v8.orientation = Vertical
    v8.fillBehavior = FillBehavior.Fill
    v8.testId = ("%*--actions-container"):format(v3.testId)
    v7.ActionsContainer = createElement_2(ButtonGroup, v8)
    v7.ActionsLabel = if not v1.label then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                Text = v1.label,
                tag = v2.actionsLabel.tag,
                testId = ("%*--actions-label"):format(v3.testId),
            }
        )

    return createElement(View, v6, v7)
end