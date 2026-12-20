-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Overlays.GameTileOverlayTextPill
-- Decompile time: 3.45 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local React = require(Parent.React)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local Style = require(Parent.Style)
local Colors = Style.Colors
local LightTheme = Style.Themes.LightTheme
local GetTextSize = Style.GetTextSize
local useDesignTokens = Style.useDesignTokens

return function(a1)
    -- Line: 20
    -- upvalues: useDesignTokens (val), React (val), GetTextSize (val), Colors (val), LightTheme (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    if a1.text and string.len(a1.text) ~= 0 then
        local v1 = useDesignTokens()
        local Size_200 = v1.Size.Size_200
        local Size_150 = v1.Size.Size_150
        local Font = v1.Typography.HeadingLarge.Font
        local FontSize_300 = v1.FontSize.FontSize_300
        local useMemo = React.useMemo
        local v2 = {a1.text, FontSize_300, Font}
        local u23 = useMemo(
            function() -- Line: 33; upvalues: GetTextSize (upval), a1 (val), FontSize_300 (val), Font (val)
                return GetTextSize(a1.text, FontSize_300, Font, Vector2.new((1 / 0), (1 / 0)))
            end,
            v2
        )

        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0.1,
                BackgroundColor3 = Colors.White,
                Position = a1.Position,
                AnchorPoint = a1.AnchorPoint,
                AutomaticSize = Enum.AutomaticSize.XY,
            },
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(1, 0)}
                ),
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, Size_150),
                        PaddingLeft = UDim.new(0, Size_200),
                        PaddingBottom = UDim.new(0, Size_150),
                        PaddingRight = UDim.new(0, Size_200),
                    }
                ),
                TextLabel = React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        TextWrapped = false,
                        Size = UDim2.fromOffset(u23.X, u23.Y),
                        Text = a1.text,
                        TextColor3 = LightTheme.TextEmphasis.Color3,
                        FontFace = normalizeFontFace(Font),
                        TextSize = FontSize_300,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    },
                    {
                        UISizeConstraint = React.createElement(
                            "UISizeConstraint",
                            {
                                MaxSize = a1.maxWidthBinding:map(function(a1)
                                    -- Line: 66
                                    -- upvalues: Size_200 (val), u23 (val)
                                    -- types: a1: number
                                    local v1 = a1 - Size_200 * 2

                                    if v1 > 0 then
                                        return (Vector2.new(v1, u23.Y))
                                    end

                                    return nil
                                end),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return nil
end