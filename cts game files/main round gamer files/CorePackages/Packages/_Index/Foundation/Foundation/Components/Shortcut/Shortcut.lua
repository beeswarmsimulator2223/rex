-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Shortcut.Shortcut
-- Decompile time: 5.04 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
require(Foundation.Enums.InputPlatform)

local InputSize = require(Foundation.Enums.InputSize)
local Placement = require(Foundation.Enums.Placement)

require(Foundation.Enums.ShortcutSeparator)

local ShortcutVariant = require(Foundation.Enums.ShortcutVariant)
local useInputPlatform = require(Foundation.Utility.useInputPlatform)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local KeyCap = require(script.Parent.KeyCap)
local Separator = require(script.Parent.Separator)
local keyDisplay = require(script.Parent.keyDisplay)
local useShortcutVariants = require(script.Parent.useShortcutVariants)
local u78 = {
    testId = "--foundation-shortcut",
    size = InputSize.XSmall,
    placement = Placement.Start,
    variant = ShortcutVariant.Standard,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 55
        -- upvalues: withDefaults (val), u78 (val), useTokens (val), useInputPlatform (val), useShortcutVariants (val)
        -- upvalues: React (val), Separator (val), keyDisplay (val), KeyCap (val), View (val), withCommonProps (val)
        -- upvalues: Placement (val), Text (val)
        local v1
        local v2 = withDefaults(a1, u78)
        local v3 = useTokens()
        local v4 = useInputPlatform()
        local v5 = useShortcutVariants(v3, v2.size, v2.variant)
        local v6 = {}
        local v7 = 0
        local v8 = 0

        for i, j in v2.shortcut do
            if j.separator ~= nil then
                v8 = v8 + 1
                v1 = ("Separator%*"):format(v8)
                v6[v1] = (React.createElement(
                    Separator,
                    {
                        separator = j.separator,
                        variantProps = v5,
                        LayoutOrder = i,
                        testId = ("%*--separator-%*"):format(v2.testId, v8),
                    }
                ))
            elseif j.keyCode ~= nil and not keyDisplay.isNonDisplayable(j.keyCode) then
                v7 = v7 + 1
                v1 = ("Key%*"):format(v7)
                v6[v1] = (React.createElement(
                    KeyCap,
                    {
                        keyCode = j.keyCode,
                        platform = v4,
                        variantProps = v5,
                        LayoutOrder = i,
                        testId = ("%*--key-%*"):format(v2.testId, v7),
                    }
                ))
            end
        end

        local createElement = React.createElement
        local v9 = withCommonProps(
            v2,
            {
                tag = v5.container.tag,
                layout = {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, v5.container.gap),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                },
                ref = a2,
            }
        )
        local v10 = {
            Keys = React.createElement(
                View,
                {
                    tag = v5.keys.tag,
                    LayoutOrder = if v2.placement ~= Placement.End then 1 else 2,
                    testId = ("%*--keys"):format(v2.testId),
                },
                v6
            ),
        }
        v10.Keybinding = if v2.keybinding == nil or v2.keybinding == "" then
            nil
        else
            React.createElement(
                Text,
                {
                    Text = v2.keybinding,
                    tag = v5.keybinding.tag,
                    LayoutOrder = if v2.placement ~= Placement.End then 2 else 1,
                    testId = ("%*--keybinding"):format(v2.testId),
                }
            )

        return createElement(View, v9, v10)
    end)
)