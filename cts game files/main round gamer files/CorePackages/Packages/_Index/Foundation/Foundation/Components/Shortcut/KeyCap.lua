-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Shortcut.KeyCap
-- Decompile time: 2.50 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Icon = require(Foundation.Components.Icon)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)

require(Foundation.Enums.InputPlatform)

local keyDisplay = require(script.Parent.keyDisplay)
require(script.Parent.useShortcutVariants)

return function(a1)
    -- Line: 26
    -- upvalues: keyDisplay (val), React (val), View (val), Icon (val), Text (val)
    -- types: a1: table
    local variantProps = a1.variantProps
    local v1 = keyDisplay.resolveKey(a1.keyCode, a1.platform)

    if v1 == nil then
        return nil
    end

    if v1.kind == "GamepadIcon" then
        return React.createElement(
            View,
            {
                tag = variantProps.capless.tag,
                LayoutOrder = a1.LayoutOrder,
                testId = a1.testId,
            },
            {
                Content = React.createElement(
                    Icon,
                    {
                        name = v1.icon,
                        size = variantProps.gamepadIcon.size,
                        style = variantProps.gamepadIcon.style,
                        testId = ("%*--icon"):format(a1.testId),
                    }
                ),
            }
        )
    end

    local v2 = false

    if v1.kind == "Text" then
        v2 = 1 < (utf8.len(v1.text) or 0)
    end

    local createElement_3 = React.createElement
    local v3 = {
        tag = variantProps.cap.tag,
        padding = if not v2 then
            nil
        else
            {
                left = UDim.new(0, variantProps.capWide.padding),
                right = UDim.new(0, variantProps.capWide.padding),
            },
        LayoutOrder = a1.LayoutOrder,
        testId = a1.testId,
    }
    local v4 = {}
    local v5 = if v1.kind ~= "Icon" then
        React.createElement(
            Text,
            {
                Text = v1.text,
                tag = variantProps.text.tag,
                testId = ("%*--text"):format(a1.testId),
            }
        )
    else
        React.createElement(
            Icon,
            {
                name = v1.icon,
                size = variantProps.icon.size,
                style = variantProps.icon.style,
                testId = ("%*--icon"):format(a1.testId),
            }
        )
    v4.Content = v5

    return createElement_3(View, v3, v4)
end