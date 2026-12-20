-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.HeaderLogo
-- Decompile time: 4.48 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Images = require(Parent.FoundationImages).Images
local FFlagThemeAssetsFromTokens = require(Parent.SharedFlags).FFlagThemeAssetsFromTokens
local ThemeName = if not FFlagThemeAssetsFromTokens then Foundation.Enums.ThemeName else nil
local Constants = if not FFlagThemeAssetsFromTokens then
    require(script.Parent.Parent.Constants)
else
    nil
local u35 = if not FFlagThemeAssetsFromTokens then "icons/logo/letterform" else nil
local u38 = if not FFlagThemeAssetsFromTokens then "icons/logo/letterform_classic" else nil
local u41 = if not FFlagThemeAssetsFromTokens then 30 else nil
local u57 = if not FFlagThemeAssetsFromTokens then
    Images[u38].ImageRectSize.X / Images[u38].ImageRectSize.Y
else
    nil

return function()
    -- Line: 22
    -- upvalues: useTokens (val), FFlagThemeAssetsFromTokens (val), Images (val), React (val), Foundation (val)
    -- upvalues: ThemeName (val), u38 (val), u35 (val), u41 (val), u57 (val), Constants (val)
    local v1
    local v2 = useTokens()

    if FFlagThemeAssetsFromTokens then
        local Wordmark = v2.Assets.Wordmark
        v1 = Images[Wordmark.Image]

        if v1 and v1.ImageRectSize then
            local ImageRectSize = v1.ImageRectSize
            return React.createElement(
                Foundation.Image,
                {
                    LayoutOrder = 2,
                    tag = "size-full-full",
                    testId = "--core-ui-flyout-header-logo",
                    AnchorPoint = Vector2.zero,
                    Image = Wordmark.Image,
                    imageStyle = if not Wordmark.Tinted then nil else v2.Color.Content.Emphasis,
                    ScaleType = Enum.ScaleType.Fit,
                    Size = UDim2.fromOffset(Wordmark.Height * ImageRectSize.X / ImageRectSize.Y, Wordmark.Height),
                }
            )
        end

        return nil
    end

    local v3 = if not (v2.Config.Theme.Name == ThemeName.Classic) then u35 else u38
    local v4 = if not v1 then nil else Images[v3]
    local Size_500 = v2.Size.Size_500
    local v5 = if not v1 then
        Vector2.new(Size_500 * Constants.ROBLOX_LOGO_ASPECT_RATIO, Size_500)
    else
        Vector2.new(u41 * v2.Config.UI.Scale * u57, u41 * v2.Config.UI.Scale)

    return React.createElement(
        React.Fragment,
        nil,
        {
            TitleOrRobloxLogoFrame = React.createElement(
                Foundation.Image,
                {
                    LayoutOrder = 2,
                    tag = "size-full-full",
                    testId = "--core-ui-flyout-header-logo",
                    AnchorPoint = Vector2.zero,
                    Image = if not v4 then v3 else v4.Image,
                    imageRect = if not v4 then nil else {offset = v4.ImageRectOffset, size = v4.ImageRectSize},
                    imageStyle = if not v1 then v2.Color.Content.Emphasis else nil,
                    ScaleType = Enum.ScaleType.Fit,
                    Size = UDim2.fromOffset(v5.X, v5.Y),
                }
            ),
        }
    )
end