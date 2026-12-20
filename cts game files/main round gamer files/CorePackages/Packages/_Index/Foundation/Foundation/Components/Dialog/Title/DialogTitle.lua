-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.Title.DialogTitle
-- Decompile time: 2.54 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local useDialog = require(script.Parent.Parent.useDialog)
local useDialogVariants = (require(script.Parent.Parent.useDialogVariants)).useDialogVariants

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), useDialog (val), useDialogVariants (val), React (val), View (val), Constants (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useDialog()
    local v3 = useDialogVariants()

    return React.createElement(
        View,
        {
            tag = v3.title.tag,
            LayoutOrder = Constants.MIN_LAYOUT_ORDER + 1,
            padding = {
                right = if not v2.hasHeroMedia then
                    UDim.new(0, v3.closeAffordance.offset + v1.Size.Size_1000)
                else
                    nil,
                top = if not v2.hasHeroMedia then UDim.new(0, v1.Size.Size_500) else nil,
            },
            testId = ("%*--title"):format(v2.testId),
        },
        {
            Title = React.createElement(
                Text,
                {tag = v3.titleText.tag, Text = a1.text}
            ),
        }
    )
end