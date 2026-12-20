-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.CarouselUserTile.calculateContextualMaxHeight
-- Decompile time: 1.25 ms

local Constants = require(script.Parent.Constants)
require(script.Parent.StyleTypes)

return function(a1) -- Line: 12; upvalues: Constants (val); types: a1: table
    local nameTopPadding = a1 and a1.nameTopPadding or Constants.NAME_TOP_PADDING
    local contextualTopPadding = a1 and a1.contextualTopPadding or Constants.CONTEXTUAL_TOP_PADDING
    local maxLinesNumber = a1 and a1.maxLinesNumber or Constants.LINES_MAX
    local font = a1.font
    local v1 = font.BaseSize * font.CaptionHeader.RelativeSize
    local v2 = font.BaseSize * font.CaptionBody.RelativeSize * maxLinesNumber

    return nameTopPadding + v1 + contextualTopPadding + v2
end