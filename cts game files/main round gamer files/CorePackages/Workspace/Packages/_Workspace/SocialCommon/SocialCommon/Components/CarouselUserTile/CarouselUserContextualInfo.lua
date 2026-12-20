-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.CarouselUserTile.CarouselUserContextualInfo
-- Decompile time: 13.57 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local Text = require(Parent.AppCommonLib).Text
local Constants = require(script.Parent.Constants)
local u42 = {maxNumberOfLines = Constants.LINES_MAX, lineWidth = Constants.TILE_SIZE}

function CarouselUserContextualInfo(a1)
    -- Line: 51
    -- upvalues: Cryo (val), u42 (val), useStyle (val), useTextSizeOffset (val), IconSize (val), React (val), Text (val)
    -- upvalues: ImageSetLabel (val), Images (val), StyledTextLabel (val)
    -- types: a1: table
    local lineWidth, v1
    local u6 = Cryo.Dictionary.join(u42, a1)
    local icon = u6.icon
    local label = u6.label
    local v2 = useStyle()
    local u12 = useTextSizeOffset()
    local Theme = v2.Theme
    local Font = v2.Font
    local font = label.font

    if not font then
        font = Font.CaptionBody
    end

    local text = label.text

    if not icon then
        lineWidth = u6.lineWidth
    else
        lineWidth = u6.lineWidth - (IconSize.Small + 2)

        if not lineWidth then
            lineWidth = u6.lineWidth
        end
    end

    local useMemo = React.useMemo
    local v3 = {
        font.Font,
        Font.BaseSize,
        font.RelativeSize,
        u6.maxNumberOfLines,
        text,
        u12,
        lineWidth,
    }
    local v4 = useMemo(
        function()
            -- Line: 64
            -- upvalues: Font (val), font (val), u12 (val), u6 (val), Text (upval), text (val), lineWidth (val)
            return (math.min((Font.BaseSize * font.RelativeSize + u12) * u6.maxNumberOfLines, (Text.GetTextHeight(text or "", font.Font, Font.BaseSize * font.RelativeSize, lineWidth))))
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {
        BackgroundTransparency = 1,
        LayoutOrder = u6.layoutOrder,
        Size = UDim2.new(1, 0, 1, 0),
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 2),
    }
    v6.UIListLayout = createElement_2("UIListLayout", v7)

    if not icon or not icon.path then
        v1 = nil
    else
        local createElement_3 = React.createElement
        v7 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(IconSize.Small, IconSize.Small),
        }
        local v8 = {
            layout = React.createElement(
                "UIListLayout",
                {
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
        }
        local createElement_5 = React.createElement
        local v9 = {LayoutOrder = 1, BackgroundTransparency = 1, Image = Images[icon.path]}
        local color = icon.color or Theme.IconDefault.Color
        v9.ImageColor3 = color
        local transparency = icon.transparency or Theme.IconDefault.Transparency
        v9.ImageTransparency = transparency
        local size = icon.size or UDim2.fromOffset(IconSize.Small, IconSize.Small)
        v9.Size = size
        v9.AnchorPoint = Vector2.new(0.5, 0.5)
        v9.Position = UDim2.fromScale(0.5, 0.5)
        v8.ImageLabel = createElement_5(ImageSetLabel, v9)
        v1 = createElement_3("Frame", v7, v8)
    end

    v6.IconFrame = v1

    if not text then
        v1 = nil
    else
        local createElement_6 = React.createElement
        v7 = {
            layoutOrder = 2,
            lineHeight = 1,
            fluidSizing = false,
            richText = false,
            size = UDim2.fromOffset(lineWidth, v4),
            text = text,
            textXAlignment = Enum.TextXAlignment.Left,
            textYAlignment = Enum.TextYAlignment.Top,
            textTruncate = Enum.TextTruncate.AtEnd,
            fontStyle = font,
        }
        local colorStyle = label.colorStyle or Theme.SecondaryContent
        v7.colorStyle = colorStyle
        v1 = createElement_6(StyledTextLabel, v7)
    end

    v6.ContextualText = v1

    return createElement("Frame", v5, v6)
end

return CarouselUserContextualInfo