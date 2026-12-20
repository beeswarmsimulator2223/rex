-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.CarouselUserTile.PlayerName
-- Decompile time: 2.51 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local GetTextSize = require(Parent.Style).GetTextSize
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local u30 = {width = (require(script.Parent.Constants)).TILE_SIZE}

return function(a1)
    -- Line: 25
    -- upvalues: Cryo (val), u30 (val), useStyle (val), React (val), GetTextSize (val), StyledTextLabel (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u30, a1)
    local u8 = useStyle()
    local Theme = u8.Theme
    local Font = u8.Font

    return React.createElement(
        StyledTextLabel,
        {
            lineHeight = 1,
            fluidSizing = false,
            richText = true,
            layoutOrder = u6.layoutOrder,
            text = u6.name,
            fontStyle = Font.CaptionHeader,
            colorStyle = Theme.TextEmphasis,
            size = UDim2.fromOffset(
                u6.width,
                (React.useMemo(
                    function() -- Line: 33; upvalues: GetTextSize (upval), u6 (val), Font (val), u8 (val)
                        return GetTextSize(u6.name, Font.BaseSize * Font.CaptionHeader.RelativeSize, u8.Tokens.Typography.CaptionLarge.Font, Vector2.new(10000, 10000)).Y
                    end,
                    {
                        u6.name,
                        Font.BaseSize * Font.CaptionHeader.RelativeSize,
                        u8.Tokens.Typography.CaptionLarge.Font,
                    }
                ))
            ),
            textTruncate = Enum.TextTruncate.AtEnd,
            textXAlignment = Enum.TextXAlignment.Left,
            textYAlignment = Enum.TextYAlignment.Center,
        }
    )
end