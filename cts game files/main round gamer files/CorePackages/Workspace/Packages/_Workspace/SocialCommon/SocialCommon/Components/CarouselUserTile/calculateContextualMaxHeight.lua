-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.CarouselUserTile.calculateContextualMaxHeight
-- Decompile time: 2.67 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local Text = require(Parent.AppCommonLib).Text
local Constants = require(script.Parent.Constants)

require(Parent.UIBlox)

return function(a1) -- Line: 16; upvalues: Constants (val), Text (val); types: a1: table
    local nameTopPadding = a1 and a1.nameTopPadding or Constants.NAME_TOP_PADDING
    local contextualTopPadding = a1 and a1.contextualTopPadding or Constants.CONTEXTUAL_TOP_PADDING
    local maxLinesNumber = a1 and a1.maxLinesNumber or Constants.LINES_MAX
    local font = a1.font
    local v1 = Text.GetTextHeight("", font.CaptionHeader.Font, font.BaseSize * font.CaptionHeader.RelativeSize, 10000)
    local v2 = (Text.GetTextHeight("", font.CaptionBody.Font, font.BaseSize * font.CaptionBody.RelativeSize, 10000))
        * maxLinesNumber

    return nameTopPadding + v1 + contextualTopPadding + v2
end