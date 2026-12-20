-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Shortcut.Separator
-- Decompile time: 1.10 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Text = require(Foundation.Components.Text)
local ShortcutSeparator = require(Foundation.Enums.ShortcutSeparator)

require(script.Parent.useShortcutVariants)

local u22 = {[ShortcutSeparator.Or] = "/", [ShortcutSeparator.More] = "…"}

return function(a1) -- Line: 27; upvalues: React (val), Text (val), u22 (val); types: a1: table
    return React.createElement(
        Text,
        {
            Text = u22[a1.separator],
            tag = a1.variantProps.separator.tag,
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        }
    )
end