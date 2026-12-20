-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.IconTextTileContent
-- Decompile time: 2.31 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 25
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = a1.testId or "IconTextTileContent"
    local CaptionSmall = useTokens().Typography.CaptionSmall

    return React.createElement(
        View,
        {tag = "col flex-y-between size-full padding-small", testId = v1},
        {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = a1.iconName,
                    size = IconSize.Small,
                    testId = ("%*.Icon"):format(v1),
                }
            ),
            TextRow = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "row",
                    Size = UDim2.new(1, 0, 0, (math.ceil(2 * CaptionSmall.FontSize * CaptionSmall.LineHeight))),
                },
                {
                    Text = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "fill size-0-full text-caption-small text-wrap text-align-x-left text-align-y-bottom text-truncate-end content-emphasis",
                            Text = a1.text,
                            testId = ("%*.Text"):format(v1),
                        }
                    ),
                    Suffix = if a1.suffix == nil then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "size-0-full auto-x text-caption-small text-align-y-bottom content-emphasis",
                                Text = a1.suffix,
                                testId = ("%*.Suffix"):format(v1),
                            }
                        ),
                }
            ),
        }
    )
end