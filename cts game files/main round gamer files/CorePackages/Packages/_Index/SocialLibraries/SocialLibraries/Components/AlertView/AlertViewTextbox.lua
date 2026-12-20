-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertView.AlertViewTextbox
-- Decompile time: 3.27 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local Cryo = dependencies.Cryo
local Images = require(script.Parent.Images)
local normalizeFontFace = dependencies.Foundation.Utility.normalizeFontFace
local u23 = Color3.fromRGB(200, 200, 200)
local u29 = Rect.new(7, 8, 7, 8)
local u34 = Roact.PureComponent:extend("AlertViewTextbox")
u34.defaultProps = {LayoutOrder = 0, Text = ""}

function u34.render(a1)
    -- Line: 20
    -- upvalues: UIBlox (val), u29 (val), Roact (val), Images (val), normalizeFontFace (val), u23 (val)
    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 21
        -- upvalues: a1 (val), u29 (upval), Roact (upval), Images (upval), normalizeFontFace (upval), u23 (upval)
        local v1 = Vector2.new(0, 0)
        local v2 = Vector2.new(0, 0)
        local Font = a1_2.Font
        local LayoutOrder = a1.props.LayoutOrder
        local PlaceholderText = a1.props.PlaceholderText
        local Theme = a1_2.Theme
        local v3 = u29
        local createElement = Roact.createElement
        local v4 = {
            BackgroundTransparency = 1,
            ImageRectSize = v2,
            Image = Images.buttonStroke.Image,
            ImageColor3 = Theme.UIDefault.Color,
            ImageRectOffset = v1,
            LayoutOrder = LayoutOrder,
            ScaleType = Enum.ScaleType.Slice,
            Size = UDim2.new(1, 0, 0, 30),
            SliceCenter = v3,
        }
        local v5 = {}
        local createElement_2 = Roact.createElement
        local v6 = {
            BackgroundTransparency = 1,
            ClearTextOnFocus = false,
            FontFace = normalizeFontFace(Font.Header2.Font),
            PlaceholderText = PlaceholderText,
            PlaceholderColor3 = u23,
            Position = UDim2.new(0, 6, 0, 0),
            Size = UDim2.new(1, -12, 1, 0),
            Text = a1.props.Text,
            TextColor3 = Theme.TextDefault.Color,
            TextSize = Font.BaseSize * Font.CaptionBody.RelativeSize,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
        }

        v6[Roact.Change.Text] = function(a1_2) -- Line: 58; upvalues: a1 (upval)
            if a1.props.onTextChanged then
                a1.props.onTextChanged(a1_2.Text)
            end
        end

        v6[Roact.Ref] = a1.props.forwardRef
        v5.Textbox = createElement_2("TextBox", v6)

        return createElement("ImageLabel", v4, v5)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 70; upvalues: Roact (val), u34 (val), Cryo (val)
    return Roact.createElement(
        u34,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)