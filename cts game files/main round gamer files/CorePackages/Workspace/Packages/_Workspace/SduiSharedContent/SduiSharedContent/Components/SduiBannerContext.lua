-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiBannerContext
-- Decompile time: 1.09 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local BannerContext = Foundation.BannerContext

return React.memo(function(a1) -- Line: 28; upvalues: React (val), BannerContext (val); types: a1: table
    return React.createElement(
        BannerContext,
        {
            text = a1.text,
            variant = a1.variant,
            presentation = a1.presentation,
            icon = a1.icon,
            link = a1.link,
            onClose = a1.onClose,
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            testId = a1.testId,
        }
    )
end)