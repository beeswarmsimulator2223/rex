-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiPlaceholder
-- Decompile time: 2.70 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

require(Parent.SduiCompat)

return React.memo(function(a1) -- Line: 25; upvalues: useTokens (val), React (val); types: a1: table
    local v1 = useTokens()
    local backgroundStyle = a1.backgroundStyle or v1.Color.Surface.Surface_200
    local cornerRadius = a1.cornerRadius or UDim.new(0, v1.Radius.Medium)
    local v2 = true

    if not (0 < cornerRadius.Offset) then
        v2 = 0 < cornerRadius.Scale
    end

    local createElement = React.createElement
    local v3 = {
        AnchorPoint = a1.anchorPoint,
        AutomaticSize = a1.automaticSize,
        BackgroundColor3 = backgroundStyle.Color3,
        BackgroundTransparency = a1.transparencyBinding or 0,
        BorderSizePixel = 0,
        LayoutOrder = a1.layoutOrder,
        Position = a1.position,
    }
    local size = a1.size or UDim2.fromScale(1, 0)
    v3.Size = size
    v3.ZIndex = a1.zIndex
    local Tag = React.Tag
    v3[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)

    return createElement(
        "Frame",
        v3,
        {
            UICorner = if not v2 then nil else React.createElement(
                "UICorner",
                {CornerRadius = cornerRadius}
            ),
        }
    )
end)