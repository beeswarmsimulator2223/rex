-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.AssetsCarousel.PriceFooter
-- Decompile time: 4.69 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useStyle = UIBlox.Core.Style.useStyle
local Images = UIBlox.App.ImageSet.Images
local Localization = require(Parent.Localization)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useLocalization = Localization.Hooks.useLocalization
local FFlagProfilePlatformFixResaleLimitedPrice = require(ProfilePlatform.Flags.FFlagProfilePlatformFixResaleLimitedPrice)
local u39 = Images["icons/common/robux"]

return function(a1)
    -- Line: 29
    -- upvalues: useStyle (val), useLocalization (val), TextKeys (val), FFlagProfilePlatformFixResaleLimitedPrice (val)
    -- upvalues: React (val), ImageSetLabel (val), u39 (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useStyle()
    local Font = v1.Font
    local Theme = v1.Theme
    local v2 = Font.BaseSize * Font.SubHeader1.RelativeSize
    local v3 = Vector2.new(v2, v2)
    local v4 = useLocalization({freeText = TextKeys.CatalogLabelFree, offSaleText = TextKeys.CatalogLabelOffSale})
    local offSaleText = nil
    local v5 = false

    if not a1.isOffSale then
        if a1.price == 0 then
            offSaleText = v4.freeText
        elseif a1.price then
            offSaleText = tostring(a1.price)
            v5 = true
        end
    elseif not FFlagProfilePlatformFixResaleLimitedPrice
        or not a1.lowestResalePrice
        or not (0 < a1.lowestResalePrice) then
        offSaleText = v4.offSaleText
    else
        offSaleText = tostring(a1.lowestResalePrice)
        v5 = true
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            Position = UDim2.fromOffset(0, -4),
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 4),
                }
            ),
            Icon = if not v5 then
                nil
            else
                React.createElement(
                    ImageSetLabel,
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        Image = u39,
                        ImageColor3 = Theme.IconEmphasis.Color,
                        ImageTransparency = Theme.IconEmphasis.Transparency,
                        Size = UDim2.fromOffset(v3.X, v3.Y),
                    }
                ),
            Text = React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, if not v5 then 0 else -(v3.X + 4), 1, 0),
                    FontFace = normalizeFontFace(v1.Tokens.Typography.TitleLarge.Font),
                    TextColor3 = Theme.SecondaryContent.Color,
                    TextTransparency = Theme.SecondaryContent.Transparency,
                    TextSize = v2,
                    Text = offSaleText,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                }
            ),
        }
    )
end