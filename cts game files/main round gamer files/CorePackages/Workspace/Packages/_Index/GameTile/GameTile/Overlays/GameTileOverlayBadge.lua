-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Overlays.GameTileOverlayBadge
-- Decompile time: 6.32 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local React = require(Parent.React)
local useTokens = Foundation.Hooks.useTokens
local u23 = {}

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: u23 (val), useTokens (val), React (val), GetTextSize (val), Icon (val), IconSize (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    local v1
    local icons = a1.icons or u23
    local u5 = a1.text or ""
    local v2 = #icons > 0
    local u15 = #u5 > 0
    local v3 = useTokens()
    local backgroundColorStyle = a1.styleOptions and a1.styleOptions.backgroundColorStyle
        or v3.Color.Extended.White.White_90
    local contentColorStyle = a1.styleOptions and a1.styleOptions.contentColorStyle
        or v3.LightMode.Content.Emphasis
    local cornerRadius = a1.styleOptions and a1.styleOptions.cornerRadius
        or UDim.new(1, 0)
    local Size_150 = if u15 then
        v3.Size.Size_200
    else
        if not (#icons > 1) then v3.Size.Size_150 else v3.Size.Size_200
    local verticalPadding = a1.styleOptions and a1.styleOptions.verticalPadding
        or v3.Size.Size_150
    local XSmall = v3.Padding.XSmall
    local TitleSmall = v3.Typography.TitleSmall
    local Size_400 = v3.Size.Size_400
    local useMemo = React.useMemo
    local v4 = {u5, u15, TitleSmall.FontSize, TitleSmall.Font}
    local v5 = useMemo(
        function() -- Line: 61; upvalues: u15 (val), GetTextSize (upval), u5 (val), TitleSmall (val)
            if u15 then
                return (GetTextSize(u5, TitleSmall.FontSize, TitleSmall.Font, Vector2.new((1 / 0), (1 / 0))))
            end

            return (Vector2.new(0, 0))
        end,
        v4
    )

    if not u15 and not v2 then
        return nil
    end

    local v6 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, verticalPadding),
                PaddingLeft = UDim.new(0, Size_150),
                PaddingBottom = UDim.new(0, verticalPadding),
                PaddingRight = UDim.new(0, Size_150),
            }
        ),
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, XSmall),
            }
        ),
    }
    local u260 = 0

    for i, j in icons do
        v1 = ("Icon%*"):format(i)
        v6[v1] = (React.createElement(
            Icon,
            {LayoutOrder = i, name = j, size = IconSize.Small, style = contentColorStyle}
        ))
        u260 = u260 + (Size_400 + XSmall)
    end

    if u15 then
        v6.BadgeText = React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextWrapped = false,
                LayoutOrder = #icons + 1,
                Size = UDim2.fromOffset(v5.X, v5.Y),
                Text = u5,
                TextColor3 = contentColorStyle.Color3,
                FontFace = normalizeFontFace(TitleSmall.Font),
                TextSize = TitleSmall.FontSize,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextTruncate = Enum.TextTruncate.AtEnd,
            },
            {
                UISizeConstraint = React.createElement(
                    "UISizeConstraint",
                    {
                        MaxSize = a1.maxWidthBinding:map(function(a1)
                            -- Line: 115
                            -- upvalues: Size_150 (val), u260 (ref)
                            -- types: a1: number
                            local v1 = a1 - 2 * Size_150 - u260

                            if v1 > 0 then
                                return (Vector2.new(v1, (1 / 0)))
                            end

                            return nil
                        end),
                    }
                ),
            }
        )
    end

    return (React.createElement(
        "Frame",
        {
            BackgroundColor3 = backgroundColorStyle.Color3,
            BackgroundTransparency = backgroundColorStyle.Transparency,
            Position = a1.Position,
            AnchorPoint = a1.AnchorPoint,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = cornerRadius}
            ),
            BadgeContent = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY},
                v6
            ),
        }
    ))
end)