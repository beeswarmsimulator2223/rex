-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiImage
-- Decompile time: 0.98 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

return function(a1) -- Line: 39; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.Image,
        {
            AnchorPoint = a1.anchorPoint,
            AutomaticSize = a1.automaticSize,
            ClipsDescendants = a1.clipsDescendants,
            Image = a1.image,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            ResampleMode = a1.resampleMode,
            ScaleType = a1.scaleType,
            Size = a1.size,
            SizeConstraint = a1.sizeConstraint,
            TileSize = a1.tileSize,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            aspectRatio = a1.aspectRatio,
            backgroundStyle = a1.backgroundStyle,
            cornerRadius = a1.cornerRadius,
            cursor = a1.cursorType,
            imageStyle = a1.imageStyle,
            onActivated = a1.onActivated,
            tag = a1.tag,
            testId = a1.testId,
        }
    )
end