-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.ThumbnailToast
-- Decompile time: 3.72 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 39
    -- upvalues: React (val), Button (val), ButtonVariant (val), InputSize (val), FillBehavior (val), View (val)
    -- upvalues: Image (val), Text (val)
    -- types: a1: table
    local v1, v2
    local v3 = false

    if a1.text ~= nil then
        v3 = a1.text ~= ""
    end

    local v4 = {}
    local actions = a1.actions or {}
    local v5 = math.min(#actions, 2)

    for i = 1, v5 do
        v1 = actions[i]
        v2 = ("Action%*"):format(i)
        v4[v2] = (React.createElement(
            Button,
            {
                text = v1.text,
                onActivated = v1.onActivated,
                variant = ButtonVariant.Standard,
                size = InputSize.Medium,
                fillBehavior = FillBehavior.Fill,
                LayoutOrder = v5 - i,
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-small auto-y padding-medium radius-medium bg-over-media-0",
            testId = "--moments-thumbnail-toast",
            Size = UDim2.new(a1.width, UDim.new()),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Summary = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row gap-small align-y-top size-full-0 auto-y"},
                {
                    Thumbnail = React.createElement(
                        Image,
                        {
                            LayoutOrder = 1,
                            tag = "size-1200-1200 radius-small bg-shift-200",
                            testId = "--moments-thumbnail-toast--thumbnail",
                            Image = a1.thumbnail,
                            ScaleType = Enum.ScaleType.Crop,
                        }
                    ),
                    Content = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "fill auto-y col gap-xxsmall"},
                        {
                            Header = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis",
                                    Text = a1.title,
                                }
                            ),
                            Body = if not v3 then
                                nil
                            else
                                React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 2,
                                        tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
                                        Text = a1.text,
                                    }
                                ),
                        }
                    ),
                }
            ),
            Actions = if not (v5 > 0) then
                nil
            else
                React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y"},
                    v4
                ),
        }
    )
end