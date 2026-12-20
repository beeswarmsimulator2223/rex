-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Banner.Subcomponents.UpsellContent
-- Decompile time: 2.89 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local InputSize = require(Foundation.Enums.InputSize)
local Icon = require(Foundation.Components.Icon)
local IconButton = require(Foundation.Components.IconButton)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Thumbnail = require(script.Parent.Thumbnail)
local useUpsellContentVariants = require(script.Parent.useUpsellContentVariants)
local Icon_2 = BuilderIcons.Icon

return function(a1)
    -- Line: 35
    -- upvalues: useTokens (val), useUpsellContentVariants (val), React (val), View (val), Thumbnail (val), Text (val)
    -- upvalues: Icon (val), Icon_2 (val), IconButton (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local v1 = useUpsellContentVariants(useTokens(), a1.density)
    local v2 = a1.onActivated ~= nil
    local createElement = React.createElement
    local v3 = {LayoutOrder = 1, tag = v1.container.tag}
    v3.testId = ("%*--upsell-content"):format(a1.testId)
    local v4 = {
        Thumbnail = if not a1.thumbnail then
            nil
        else
            React.createElement(
                Thumbnail,
                {
                    LayoutOrder = 1,
                    thumbnail = a1.thumbnail,
                    density = a1.density,
                    testId = a1.testId,
                }
            ),
    }
    v4.Content = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = v1.content.tag,
            testId = ("%*--upsell-content--body"):format(a1.testId),
        },
        {
            Title = if not a1.title then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        Text = a1.title,
                        tag = v1.title.tag,
                        testId = ("%*--title"):format(a1.testId),
                    }
                ),
            Description = if not a1.description then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        Text = a1.description,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        sizeConstraint = v1.description.sizeConstraint,
                        tag = v1.description.tag,
                        testId = ("%*--description"):format(a1.testId),
                    }
                ),
        }
    )
    v4.Chevron = if not v2 then
        nil
    else
        React.createElement(
            Icon,
            {
                LayoutOrder = 3,
                name = Icon_2.ChevronSmallRight,
                testId = ("%*--chevron"):format(a1.testId),
            }
        )
    v4.Close = if not a1.onClose or v2 then
        nil
    else
        React.createElement(
            IconButton,
            {
                isCircular = true,
                LayoutOrder = 4,
                onActivated = a1.onClose,
                icon = Icon_2.X,
                variant = ButtonVariant.Utility,
                size = InputSize.Small,
                testId = ("%*--close"):format(a1.testId),
            }
        )

    return createElement(View, v3, v4)
end