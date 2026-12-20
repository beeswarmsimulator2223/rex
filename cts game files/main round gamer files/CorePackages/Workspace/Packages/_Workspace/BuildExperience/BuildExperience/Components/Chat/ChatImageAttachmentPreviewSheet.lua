-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatImageAttachmentPreviewSheet
-- Decompile time: 1.88 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Image = Foundation.Image
local Sheet = Foundation.Sheet
local View = Foundation.View

return function(a1) -- Line: 20; upvalues: React (val), Sheet (val), View (val), Image (val); types: a1: table
    local v1 = a1.testId or "ChatImageAttachmentPreviewSheet"
    local u4 = a1.aspectRatio or 1
    local v2, u9 = React.useBinding(0)

    return React.createElement(
        Sheet.Root,
        {onClose = a1.onClose, snapPoints = {1}, testId = v1},
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true}
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    ImageViewport = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y padding-bottom-large",
                            onAbsoluteSizeChanged = function(a1) -- Line: 36; upvalues: u9 (val); types: a1: userdata
                                u9(a1.AbsoluteSize.X)
                            end,
                        },
                        {
                            Image = React.createElement(
                                Image,
                                {
                                    tag = "radius-medium",
                                    ImageContent = a1.image,
                                    ScaleType = Enum.ScaleType.Fit,
                                    Size = v2:map(function(a1) -- Line: 44; upvalues: u4 (val); types: a1: number
                                        return UDim2.new(1, 0, 0, (math.round(a1 / u4)))
                                    end),
                                    testId = ("%*.Image"):format(v1),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end