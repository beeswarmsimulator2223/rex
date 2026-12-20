-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.CarouselUserTile.PlayerName
-- Decompile time: 1.19 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local llama = dependencies.llama
local UIBlox = dependencies.UIBlox
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Style = UIBlox.Style

require(script.Parent.StyleTypes)

local u25 = {width = (require(script.Parent.Constants)).TILE_SIZE}

return function(a1)
    -- Line: 24
    -- upvalues: llama (val), u25 (val), Style (val), Roact (val), StyledTextLabel (val)
    -- types: a1: table
    local u6 = llama.Dictionary.join(u25, a1)
    return Style.withStyle(function(a1) -- Line: 27; upvalues: Roact (upval), StyledTextLabel (upval), u6 (val)
        local Theme = a1.Theme
        local Font = a1.Font

        return Roact.createElement(
            StyledTextLabel,
            {
                lineHeight = 1,
                fluidSizing = false,
                richText = false,
                layoutOrder = u6.layoutOrder,
                text = u6.name,
                fontStyle = Font.CaptionHeader,
                colorStyle = Theme.TextEmphasis,
                size = UDim2.fromOffset(u6.width, Font.BaseSize * Font.CaptionHeader.RelativeSize),
                textTruncate = Enum.TextTruncate.AtEnd,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Center,
            }
        )
    end)
end