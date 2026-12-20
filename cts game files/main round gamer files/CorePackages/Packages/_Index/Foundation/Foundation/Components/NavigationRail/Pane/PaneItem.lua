-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.Pane.PaneItem
-- Decompile time: 2.36 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Badge = require(Foundation.Components.Badge)
local BadgeVariant = require(Foundation.Enums.BadgeVariant)

require(script.Parent.PaneTypes)

local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local usePaneItemVariants = require(script.Parent.usePaneItemVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: useTokens (val), usePaneItemVariants (val), React (val), View (val), Text (val), Badge (val)
    -- upvalues: BadgeVariant (val)
    -- types: a1: table
    local v1 = usePaneItemVariants(useTokens(), a1.depth, a1.isActive)
    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            onActivated = if a1.onActivated == nil then
                nil
            else
                function() -- Line: 34; upvalues: a1 (val)
                    if a1.onActivated ~= nil then
                        a1.onActivated(a1.item)
                    end
                end,
            padding = v1.container.padding,
            tag = v1.container.tag,
            testId = a1.testId,
        },
        {
            Text = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = v1.text.tag,
                    testId = ("%*--text"):format(a1.testId),
                    Text = a1.item.text,
                }
            ),
            Badge = if a1.item.badge == nil then
                nil
            else
                React.createElement(
                    Badge,
                    {
                        LayoutOrder = 2,
                        testId = ("%*--badge"):format(a1.testId),
                        text = a1.item.badge,
                        variant = BadgeVariant.Neutral,
                    }
                ),
        }
    )
end)