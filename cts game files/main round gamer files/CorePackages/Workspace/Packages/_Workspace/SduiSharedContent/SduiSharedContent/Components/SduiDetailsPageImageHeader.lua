-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiDetailsPageImageHeader
-- Decompile time: 1.26 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local View = Foundation.View
local Image = Foundation.Image

return React.memo(function(a1) -- Line: 42; upvalues: React (val), View (val), Image (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center",
            Size = a1.size,
            Position = a1.position,
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            backgroundStyle = a1.backgroundStyle,
            AutomaticSize = a1.automaticSize,
            testId = a1.testId,
        },
        {
            Image = React.createElement(
                Image,
                {
                    Image = a1.image,
                    Size = a1.imageSize,
                    TileSize = a1.tileSize,
                    ScaleType = a1.scaleType,
                    ResampleMode = a1.resampleMode,
                    imageStyle = a1.imageStyle,
                    tag = a1.imageTag,
                    SizeConstraint = a1.imageSizeConstraint,
                }
            ),
        }
    )
end)