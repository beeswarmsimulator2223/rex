-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ExpressionTray.ExpressionTabBar
-- Decompile time: 3.66 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local createNextOrder = (require(Parent.ReactUtils)).createNextOrder

return React.memo(function(a1)
    -- Line: 34
    -- upvalues: Foundation (val), React (val), createNextOrder (val)
    -- types: a1: table
    local View_4, createElement_5, v1, v2, v3, v4, v5
    local v6 = Foundation.Hooks.useTokens()
    local v7 = #a1.tabs > 1
    local v8 = {}
    local v9 = nil
    local v10 = nil

    for i, j in a1.tabs, v9, v10 do
        v1 = j.id == a1.activeTabId or not v7
        v2 = "Tab_" .. j.id
        createElement_5 = React.createElement
        View_4 = Foundation.View
        v3 = {tag = "auto-xy padding-x-small", LayoutOrder = i, testId = "expressionTab_" .. j.id}
        v3.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}

        function v3.onActivated() -- Line: 49; upvalues: a1 (val), j (val)
            a1.onTabActivated(j.id)
        end

        v3.selection = if not a1.focusNavEnabled then nil else if v7 then nil else {Selectable = false}
        v4 = {
            Label = React.createElement(
                Foundation.Text,
                {
                    Text = j.text,
                    tag = {
                        ["auto-xy text-label-medium"] = true,
                        ["content-emphasis"] = v1,
                        ["content-muted"] = not v1,
                    },
                }
            ),
        }
        v4.Indicator = if not v5 or not v7 then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    testId = "presetTabIndicator",
                    tag = "anchor-bottom-center",
                    Position = UDim2.new(0.5, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 2),
                    backgroundStyle = {Transparency = 0, Color3 = v6.Color.Content.Emphasis.Color3},
                }
            )
        v8[v2] = (createElement_5(View_4, v3, v4))
    end

    local v11 = createNextOrder()

    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y padding-small",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Tabs = React.createElement(
                Foundation.View,
                {tag = "row gap-medium auto-xy", LayoutOrder = v11()},
                v8
            ),
            Spacer = React.createElement(
                Foundation.View,
                {tag = "grow auto-y", LayoutOrder = v11()}
            ),
            Keyboard = if a1.showKeyboardButton == false then
                nil
            else
                React.createElement(
                    Foundation.IconButton,
                    {
                        testId = "expressionTrayKeyboardButton",
                        isCircular = true,
                        isDisabled = false,
                        LayoutOrder = v11(),
                        icon = {name = "keyboard", variant = "Regular"},
                        variant = Foundation.Enums.ButtonVariant.Utility,
                        size = Foundation.Enums.InputSize.Small,
                        onActivated = a1.onKeyboardActivated,
                    }
                ),
        }
    )
end)