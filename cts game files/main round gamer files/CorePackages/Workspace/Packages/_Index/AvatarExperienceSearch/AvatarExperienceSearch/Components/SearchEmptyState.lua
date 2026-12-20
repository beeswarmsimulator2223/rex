-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Components.SearchEmptyState
-- Decompile time: 1.21 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local u24 = {emptyStateText = "Feature.Catalog.Search.LandingPage.Empty"}

local function mapTokens(a1) -- Line: 16
    return {
        backgroundColor = a1.Color.Surface.Surface_0.Color3,
        backgroundTransparency = a1.Color.Surface.Surface_0.Transparency,
        textColorGroup = a1.Color.Content.Emphasis,
        textFontGroup = a1.Typography.BodyLarge,
    }
end

return function(a1)
    -- Line: 29
    -- upvalues: useLocalization (val), u24 (val), useDesignTokens (val), mapTokens (val), React (val)
    -- upvalues: StyledTextLabel (val)
    -- types: a1: table
    local v1 = useLocalization(u24)
    local v2 = useDesignTokens(mapTokens)

    return React.createElement(
        StyledTextLabel,
        {
            fontStyle = v2.textFontGroup,
            colorStyle = v2.textColorGroup,
            text = a1.text or v1.emptyStateText,
            textTruncate = Enum.TextTruncate.AtEnd,
            textXAlignment = Enum.TextXAlignment.Center,
            textYAlignment = Enum.TextYAlignment.Center,
            automaticSize = Enum.AutomaticSize.XY,
            size = UDim2.fromScale(1, 1),
        }
    )
end