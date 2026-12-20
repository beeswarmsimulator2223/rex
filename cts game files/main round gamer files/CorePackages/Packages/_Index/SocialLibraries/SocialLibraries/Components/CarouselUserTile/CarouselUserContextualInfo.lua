-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.CarouselUserTile.CarouselUserContextualInfo
-- Decompile time: 4.80 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local llama = dependencies.llama
local UIBlox = dependencies.UIBlox
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Style = UIBlox.Style
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize

require(script.Parent.StyleTypes)

local Constants = require(script.Parent.Constants)
local u34 = {maxNumberOfLines = Constants.LINES_MAX, lineWidth = Constants.TILE_SIZE}

return function(a1)
    -- Line: 45
    -- upvalues: llama (val), u34 (val), Style (val), Roact (val), IconSize (val), ImageSetLabel (val), Images (val)
    -- upvalues: StyledTextLabel (val)
    -- types: a1: table
    local u6 = llama.Dictionary.join(u34, a1)
    local icon = u6.icon
    local label = u6.label

    return Style.withStyle(function(a1)
        -- Line: 50
        -- upvalues: label (val), Roact (upval), u6 (val), icon (val), IconSize (upval), ImageSetLabel (upval)
        -- upvalues: Images (upval), StyledTextLabel (upval)
        local v1
        local Theme = a1.Theme
        local Font = a1.Font
        local font = label.font or Font.CaptionBody
        local text = label.text
        local createElement = Roact.createElement
        local v2 = {BackgroundTransparency = 1, LayoutOrder = u6.layoutOrder}
        local v3 = {}
        local createElement_2 = Roact.createElement
        local v4 = {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2),
        }
        v3.UIListLayout = createElement_2("UIListLayout", v4)

        if not icon or not icon.path then
            v1 = nil
        else
            local createElement_3 = Roact.createElement
            v4 = {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(IconSize.Small, IconSize.Small),
            }
            local v5 = {
                layout = Roact.createElement(
                    "UIListLayout",
                    {
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    }
                ),
            }
            local createElement_5 = Roact.createElement
            local v6 = {LayoutOrder = 1, BackgroundTransparency = 1, Image = Images[icon.path]}
            local color = icon.color or Theme.IconDefault.Color
            v6.ImageColor3 = color
            local transparency = icon.transparency or Theme.IconDefault.Transparency
            v6.ImageTransparency = transparency
            local size = icon.size or UDim2.fromOffset(IconSize.Small, IconSize.Small)
            v6.Size = size
            v6.AnchorPoint = Vector2.new(0.5, 0.5)
            v6.Position = UDim2.fromScale(0.5, 0.5)
            v5.ImageLabel = createElement_5(ImageSetLabel, v6)
            v1 = createElement_3("Frame", v4, v5)
        end

        v3.IconFrame = v1

        if not text then
            v1 = nil
        else
            local createElement_6 = Roact.createElement
            v4 = {
                layoutOrder = 2,
                lineHeight = 1,
                fluidSizing = false,
                richText = false,
                size = UDim2.fromOffset(icon and u6.lineWidth - (IconSize.Small + 2) or u6.lineWidth, Font.BaseSize * font.RelativeSize * u6.maxNumberOfLines),
                text = text,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Top,
                textTruncate = Enum.TextTruncate.AtEnd,
                fontStyle = font,
            }
            local colorStyle = label.colorStyle or Theme.SecondaryContent
            v4.colorStyle = colorStyle
            v1 = createElement_6(StyledTextLabel, v4)
        end

        v3.ContextualText = v1

        return createElement("Frame", v2, v3)
    end)
end