-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Toast.Toast
-- Decompile time: 6.36 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local Logger = require(Foundation.Utility.Logger)
local Button = require(Foundation.Components.Button)
local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useCursor = require(Foundation.Providers.Cursor.useCursor)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(Foundation.Enums.ButtonVariant)

local FillBehavior = require(Foundation.Enums.FillBehavior)
local InputSize = require(Foundation.Enums.InputSize)
local u70 = {testId = "--foundation-toast"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 48
        -- upvalues: withDefaults (val), u70 (val), useTokens (val), useCursor (val), React (val), Logger (val)
        -- upvalues: InputSize (val), FillBehavior (val), Dash (val), Button (val), useScaledValue (val), View (val)
        -- upvalues: withCommonProps (val), Image (val), Text (val)
        local v1 = withDefaults(a1, u70)
        local v2 = useTokens()
        local v3 = useCursor({
            radius = UDim.new(0, v2.Radius.Medium),
            offset = v2.Size.Size_200,
            borderWidth = v2.Stroke.Thicker,
        })
        local actions = v1.actions
        local v4 = {actions}
        local v5 = React.useMemo(
            function()
                -- Line: 58
                -- upvalues: actions (val), Logger (upval), InputSize (upval), FillBehavior (upval), Dash (upval)
                -- upvalues: React (upval), Button (upval)
                local v1 = {}

                if actions then
                    local v2, v3, v4

                    for i, j in actions do
                        if i > 2 then
                            Logger:warning((("Toast only supports up to %* actions"):format(2)))
                            return v1
                        end

                        v2 = {
                            LayoutOrder = #actions - i,
                            size = InputSize.Medium,
                            fillBehavior = FillBehavior.Fill,
                        }
                        v3 = Dash.union(j, v2)
                        v4 = "ToastButton" .. i
                        v1[v4] = (React.createElement(Button, v3))
                    end
                end

                return v1
            end,
            v4
        )
        local icon = v1.icon and v1.icon ~= ""
        local title = v1.title and v1.title ~= ""
        local text = v1.text and v1.text ~= ""
        local width = v1.width or UDim.new(0, useScaledValue(400))
        local createElement = React.createElement
        local v6 = withCommonProps(
            v1,
            {
                tag = "row gap-small auto-y padding-medium radius-medium bg-over-media-0",
                Size = UDim2.new(width, UDim.new()),
                Position = UDim2.fromScale(0.5, 0.1),
                selection = {Selectable = false, SelectionImageObject = v3},
                ref = a2,
            }
        )
        local v7 = {
            Media = if not icon then
                nil
            else
                React.createElement(
                    Image,
                    {
                        LayoutOrder = 1,
                        tag = "size-1200-1200",
                        Image = v1.icon,
                        testId = ("%*--media"):format(v1.testId),
                    }
                ),
        }
        local createElement_3 = React.createElement
        local v8 = {
            LayoutOrder = 2,
            tag = {["fill self-center auto-y"] = true, ["col gap-xxsmall"] = title or text},
        }
        v8.testId = ("%*--content"):format(v1.testId)
        local v9 = {
            Header = if not title then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis",
                        Text = v1.title,
                        testId = ("%*--header"):format(v1.testId),
                    }
                ),
        }
        v9.Body = if not text then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
                    Text = v1.text,
                    testId = ("%*--body"):format(v1.testId),
                }
            )
        v9.Actions = if not actions or not (#actions > 0) then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    tag = {
                        ["row gap-small size-full-0 auto-y"] = true,
                        ["padding-top-small"] = title or text,
                    },
                    testId = ("%*--actions"):format(v1.testId),
                },
                v5
            )
        v7.Content = createElement_3(View, v8, v9)

        return createElement(View, v6, v7)
    end)
)