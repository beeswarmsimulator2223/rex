-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ButtonGroup.ButtonGroup
-- Decompile time: 4.90 ms

local v1
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.BuilderIcons)

local React = require(Parent.React)
local Button = require(Foundation.Components.Button)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local IconButton = require(Foundation.Components.IconButton)
local InputSize = require(Foundation.Enums.InputSize)
local Orientation = require(Foundation.Enums.Orientation)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local devAssert = require(Foundation.Utility.devAssert)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u56 = {
    maxButtonCount = 3,
    testId = "--foundation-button-group",
    orientation = Orientation.Horizontal,
    size = InputSize.Medium,
}
local u59 = {}
u59[ButtonVariant.Standard] = ButtonVariant.Standard
u59[ButtonVariant.Emphasis] = ButtonVariant.Emphasis
u59[ButtonVariant.SoftEmphasis] = ButtonVariant.SoftEmphasis
u59[ButtonVariant.Utility] = ButtonVariant.Utility
u59[ButtonVariant.Alert] = ButtonVariant.Alert

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 93
        -- upvalues: withDefaults (val), u56 (val), devAssert (val), Orientation (val), FillBehavior (val), React (val)
        -- upvalues: IconButton (val), u59 (val), Button (val), View (val), withCommonProps (val)
        local createElement_2, createElement_3, testId, testId_3, text, v1, v2, v3, v4
        local v5 = withDefaults(a1, u56)

        devAssert(#v5.buttons <= v5.maxButtonCount, (("ButtonGroup: a maximum of %* buttons is supported, got %*."):format(v5.maxButtonCount, #v5.buttons)))

        local v6 = v5.orientation == Orientation.Vertical
            or v5.fillBehavior == FillBehavior.Fill
        local Fill = if v4 then nil else if not v6 then nil else FillBehavior.Fill
        local v7 = {}
        local v8 = nil
        local v9 = nil

        for i, j in v5.buttons, v8, v9 do
            v1 = j.kind or "Button"
            text = j.text
            v2 = ("%*-%*"):format(i, text)

            if v1 ~= "IconButton" then
                createElement_3 = React.createElement
                v3 = {
                    text = j.text,
                    onActivated = j.onActivated,
                    variant = j.variant,
                    isDisabled = j.isDisabled,
                    isLoading = j.isLoading,
                    icon = if typeof(j.icon) ~= "string" then nil else j.icon,
                    inputDelay = j.inputDelay,
                    ref = j.ref,
                    size = v5.size,
                    fillBehavior = Fill,
                    LayoutOrder = i,
                }
                testId_3 = j.testId or ("%*--button-%*"):format(v5.testId, i)
                v3.testId = testId_3
                v7[v2] = (createElement_3(Button, v3))
            else
                devAssert(j.icon ~= nil, (("ButtonGroup: icon is required for IconButton items (index %*)."):format(i)))

                createElement_2 = React.createElement
                v3 = {
                    icon = j.icon,
                    onActivated = j.onActivated,
                    variant = if not j.variant then nil else u59[j.variant],
                    isDisabled = j.isDisabled,
                    isCircular = j.isCircular,
                    inputDelay = j.inputDelay,
                    ref = j.ref,
                    size = v5.size,
                    LayoutOrder = i,
                }
                testId = j.testId or ("%*--button-%*"):format(v5.testId, i)
                v3.testId = testId
                v7[v2] = (createElement_2(IconButton, v3))
            end
        end

        return React.createElement(
            View,
            withCommonProps(
                v5,
                {
                    tag = {
                        ["gap-small"] = true,
                        ["col flex-x-fill"] = v4,
                        row = not v4 and v6,
                        ["row wrap"] = not v4 and not v6,
                        ["size-full-0 auto-y"] = v6,
                        ["auto-xy"] = not v6,
                    },
                    ref = v10,
                }
            ),
            v7
        )
    end)
)