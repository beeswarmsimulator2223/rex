-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiText
-- Decompile time: 2.46 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FFlagSduiTextEmptyFallback = require(Parent.SharedFlags).FFlagSduiTextEmptyFallback
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local FFlagSduiImageShare = (require(Parent.SharedFlags)).FFlagSduiImageShare

return function(a1)
    -- Line: 55
    -- upvalues: React (val), Foundation (val), FFlagSduiTextEmptyFallback (val), FFlagSduiImageShare (val)
    -- types: a1: table
    return React.createElement(
        Foundation.Text,
        {
            AnchorPoint = a1.anchorPoint,
            AutomaticSize = a1.automaticSize,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            RichText = a1.richText,
            Rotation = a1.rotation,
            Size = a1.size,
            SizeConstraint = a1.sizeConstraint,
            Text = if not FFlagSduiTextEmptyFallback then a1.text else a1.text or "",
            TextScaled = if not FFlagSduiImageShare then nil else a1.textScaled,
            TextTruncate = a1.textTruncate,
            TextWrapped = a1.textWrapped,
            TextXAlignment = a1.textXAlignment,
            TextYAlignment = a1.textYAlignment,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            aspectRatio = a1.aspectRatio,
            backgroundStyle = a1.backgroundStyle,
            cornerRadius = a1.cornerRadius,
            cursor = a1.cursorType,
            fontStyle = a1.fontStyle,
            isDisabled = a1.isDisabled,
            onActivated = a1.onActivated,
            onSecondaryActivated = a1.onSecondaryActivated,
            padding = a1.padding,
            scale = a1.scale,
            selection = if a1.selectable == nil then nil else {Selectable = a1.selectable},
            tag = a1.tag,
            testId = a1.testId,
            textStyle = a1.textStyle,
        },
        a1.children
    )
end