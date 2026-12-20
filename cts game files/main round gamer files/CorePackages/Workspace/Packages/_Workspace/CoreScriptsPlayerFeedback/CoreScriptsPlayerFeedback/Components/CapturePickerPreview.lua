-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.CapturePickerPreview
-- Decompile time: 2.14 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)

require(CoreScriptsPlayerFeedback.CaptureTypes)

return (React.memo(function(a1) -- Line: 15; upvalues: React (val); types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            PreviewImage = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    BackgroundColor3 = Color3.fromRGB(20, 20, 20),
                    ImageContent = Content.fromObject(a1.capture),
                    ScaleType = Enum.ScaleType.Fit,
                    Size = UDim2.new(1, 0, 0, 260),
                },
                {
                    Corner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 6)}
                    ),
                }
            ),
        }
    )
end))