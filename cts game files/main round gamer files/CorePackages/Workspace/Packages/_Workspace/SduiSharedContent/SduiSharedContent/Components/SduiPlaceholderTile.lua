-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiPlaceholderTile
-- Decompile time: 4.90 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

require(Parent.SduiCompat)

local SduiPlaceholder = require(script.Parent.SduiPlaceholder)

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: useTokens (val), React (val), SduiPlaceholder (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local Scale = v2.Config.UI.Scale
    local imageAspectRatio = if not a1.imageAspectRatio then
        1
    else
        if not (0 < a1.imageAspectRatio) then 1 else a1.imageAspectRatio
    local lineGap = a1.lineGap or v2.Gap.XSmall
    local v3 = (a1.lineHeight or 8) * Scale
    local v4 = math.max(a1.titleLineCount or 1, 0)
    local v5 = math.clamp(a1.titleLineWidthFraction or 0.7, 0, 1)
    local v6 = math.clamp(a1.subtitleLineWidthFraction or 0.55, 0, 1)
    local v7 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, lineGap),
            }
        ),
    }

    for i = 1, v4 do
        v1 = ("TitleLine%*"):format(i)
        v7[v1] = (React.createElement(
            SduiPlaceholder,
            {
                backgroundStyle = a1.backgroundStyle,
                cornerRadius = a1.cornerRadius,
                layoutOrder = i,
                size = UDim2.new(v5, 0, 0, v3),
                transparencyBinding = a1.transparencyBinding,
            }
        ))
    end

    if a1.showSubtitle then
        v7.SubtitleLine = React.createElement(
            SduiPlaceholder,
            {
                backgroundStyle = a1.backgroundStyle,
                cornerRadius = a1.cornerRadius,
                layoutOrder = v4 + 1,
                size = UDim2.new(v6, 0, 0, v3),
                transparencyBinding = a1.transparencyBinding,
            }
        )
    end

    local createElement_4 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.layoutOrder,
        Position = a1.position,
    }
    local size = a1.size or UDim2.fromScale(1, 1)
    v8.Size = size
    v8.ZIndex = a1.zIndex

    return createElement_4(
        "Frame",
        v8,
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, v2.Gap.Medium),
                }
            ),
            ImageWrapper = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 1 / imageAspectRatio, 0),
                    SizeConstraint = Enum.SizeConstraint.RelativeXX,
                },
                {
                    UIAspectRatioConstraint = React.createElement(
                        "UIAspectRatioConstraint",
                        {AspectRatio = imageAspectRatio}
                    ),
                    ImagePlaceholder = React.createElement(
                        SduiPlaceholder,
                        {
                            backgroundStyle = a1.backgroundStyle,
                            cornerRadius = a1.imageCornerRadius,
                            size = UDim2.fromScale(1, 1),
                            transparencyBinding = a1.transparencyBinding,
                        }
                    ),
                }
            ),
            LineContainer = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                v7
            ),
        }
    )
end)