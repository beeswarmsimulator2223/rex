-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatTextAttachmentPreviewSheet
-- Decompile time: 4.74 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View

return function(a1) -- Line: 24; upvalues: React (val), Sheet (val), Text (val), View (val); types: a1: table
    local v1 = a1.testId or "ChatTextAttachmentPreviewSheet"
    local v2, u7 = React.useBinding(0)

    return React.createElement(
        Sheet.Root,
        {onClose = a1.onClose, snapPoints = {1}, testId = v1},
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                {
                    Title = if a1.title == nil then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "shrink auto-xy text-heading-small text-wrap text-align-x-left content-emphasis",
                                Text = a1.title,
                                testId = ("%*.Title"):format(v1),
                            }
                        ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    BodyViewport = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            Size = v2:map(function(a1) -- Line: 46; types: a1: number
                                return UDim2.new(1, 0, 0, (math.ceil(a1)))
                            end),
                        },
                        {
                            BodyLayout = React.createElement(
                                View,
                                {Size = UDim2.new(1, 0, 0, 100000)},
                                {
                                    Body = React.createElement(
                                        Text,
                                        {
                                            tag = "size-full-0 auto-y padding-bottom-large text-body-medium text-wrap text-align-x-left content-default",
                                            onAbsoluteSizeChanged = function(a1) -- Line: 54; upvalues: u7 (val); types: a1: userdata
                                                u7(a1.AbsoluteSize.Y)
                                            end,
                                            Text = a1.text,
                                            testId = ("%*.Body"):format(v1),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end