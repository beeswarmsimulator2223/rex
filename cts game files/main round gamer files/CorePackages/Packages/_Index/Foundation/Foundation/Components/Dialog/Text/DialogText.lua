-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.Text.DialogText
-- Decompile time: 1.09 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local useDialogVariants = require(script.Parent.Parent.useDialogVariants).useDialogVariants
local useDialog = require(script.Parent.Parent.useDialog)

return function(a1)
    -- Line: 19
    -- upvalues: useDialogVariants (val), useDialog (val), React (val), Text (val)
    -- types: a1: table
    return React.createElement(
        Text,
        {
            RichText = true,
            Text = a1.Text,
            tag = (useDialogVariants()).contentText.tag,
            LayoutOrder = a1.LayoutOrder,
            testId = ("%*--text"):format((useDialog()).testId),
        }
    )
end