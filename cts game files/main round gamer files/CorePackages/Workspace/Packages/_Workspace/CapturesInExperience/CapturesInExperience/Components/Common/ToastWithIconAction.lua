-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.Common.ToastWithIconAction
-- Decompile time: 3.16 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 29
    -- upvalues: React (val), View (val), Image (val), Text (val), Button (val), ButtonVariant (val), InputSize (val)
    -- upvalues: FillBehavior (val)
    -- types: a1: table
    local v1 = false

    if a1.text ~= nil then
        v1 = a1.text ~= ""
    end

    return React.createElement(
        View,
        {
            tag = "col gap-medium auto-y padding-medium radius-medium bg-over-media-0",
            testId = "--captures-toast-with-icon-action",
            Size = UDim2.new(a1.width, UDim.new()),
        },
        {
            Header = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row gap-small size-full-0 auto-y"},
                {
                    Media = React.createElement(
                        Image,
                        {LayoutOrder = 1, tag = "size-1200-1200", Image = a1.icon}
                    ),
                    Content = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "col fill self-center gap-xxsmall auto-y"},
                        {
                            Header = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis",
                                    Text = a1.title,
                                }
                            ),
                            Body = if not v1 then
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
            Actions = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "row gap-small size-full-0 auto-y",
                    testId = "--captures-toast-with-icon-action--actions",
                },
                {
                    PrimaryAction = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            testId = "--captures-toast-with-icon-action--primary",
                            text = a1.actionText,
                            onActivated = a1.onAction,
                            variant = ButtonVariant.Emphasis,
                            size = InputSize.Medium,
                            fillBehavior = FillBehavior.Fill,
                        }
                    ),
                    IconAction = React.createElement(
                        Button,
                        {
                            LayoutOrder = 2,
                            testId = "--captures-toast-with-icon-action--icon",
                            icon = a1.iconActionIcon,
                            onActivated = a1.onIconAction,
                            variant = ButtonVariant.Standard,
                            size = InputSize.Medium,
                        }
                    ),
                }
            ),
        }
    )
end