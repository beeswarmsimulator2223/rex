-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.Subcomponents.CardHeader
-- Decompile time: 5.35 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.BuilderIcons)

local React = require(Parent.React)
local Badge = require(Foundation.Components.Badge)

require(Foundation.Enums.CardHeaderSize)

local Icon = require(Foundation.Components.Icon)
local InputSize = require(Foundation.Enums.InputSize)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getSharedVariants = require(Foundation.Components.Button.getSharedVariants)
local useCardHeaderVariants = require(script.Parent.Parent.useCardHeaderVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), useCardHeaderVariants (val), React (val), View (val), Badge (val), Text (val)
    -- upvalues: Icon (val), getSharedVariants (val), InputSize (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local badge = a1.badge
    local v3 = false

    if a1.eyebrow ~= nil then
        v3 = a1.title ~= nil
    end

    local v4 = not v3

    if v4 then
        v4 = false

        if a1.description == nil then
            v4 = badge == nil
        end
    end

    local v5 = useCardHeaderVariants(v2, a1.headerSize, v4)
    local gap = v5.titleRow.gap
    local name = if typeof(a1.icon) ~= "table" then a1.icon else a1.icon.name
    local variant = if typeof(a1.icon) ~= "table" then nil else a1.icon.variant
    local v6 = if a1.descriptionLineClamp == nil then
        nil
    else
        v5.description.lineHeight * a1.descriptionLineClamp
    local createElement = React.createElement
    local v7 = {LayoutOrder = 1, tag = v5.headerText.tag}
    v7.testId = ("%*--header-content"):format(a1.testId)
    local v8 = {
        Badge = if not badge then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = v5.badge.tag,
                    testId = ("%*--badge-container"):format(a1.testId),
                },
                {
                    Badge = React.createElement(
                        Badge,
                        {
                            text = badge.text,
                            icon = badge.icon,
                            variant = badge.variant,
                            size = v5.badge.size,
                            testId = ("%*--badge"):format(a1.testId),
                        }
                    ),
                }
            ),
    }
    v8.Eyebrow = if not v3 then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                Text = a1.eyebrow,
                tag = v5.eyebrow.tag,
                testId = ("%*--eyebrow"):format(a1.testId),
            }
        )

    if a1.title == nil then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 3,
                tag = v5.titleRow.tag,
                layout = if not gap then
                    nil
                else
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, gap),
                    },
                testId = ("%*--title-row"):format(a1.testId),
            },
            {
                Icon = if not name then
                    nil
                else
                    React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            name = name,
                            variant = variant,
                            size = v5.icon.size,
                            testId = ("%*--icon"):format(a1.testId),
                        }
                    ),
                Title = if not a1.title then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            Text = a1.title,
                            tag = v5.title.tag,
                            testId = ("%*--title"):format(a1.testId),
                        }
                    ),
            }
        )
    end

    v8.TitleRow = v1

    if not a1.description then
        v1 = nil
    else
        v1 = React.createElement(
            Text,
            {
                LayoutOrder = 4,
                Text = a1.description,
                TextTruncate = if not v6 then nil else Enum.TextTruncate.AtEnd,
                sizeConstraint = if not v6 then nil else {MaxSize = Vector2.new((1 / 0), v6)},
                tag = v5.description.tag,
                testId = ("%*--description"):format(a1.testId),
            }
        )
    end

    v8.Description = v1

    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = v5.header.tag,
            sizeConstraint = {
                MinSize = Vector2.new(0, (getSharedVariants(v2)).sizes[InputSize.Small].container.height),
            },
            testId = ("%*--header"):format(a1.testId),
        },
        {Text = createElement(View, v7, v8), Actions = a1.actions}
    )
end