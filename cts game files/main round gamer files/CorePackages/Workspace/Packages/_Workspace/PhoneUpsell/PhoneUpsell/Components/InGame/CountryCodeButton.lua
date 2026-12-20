-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.InGame.CountryCodeButton
-- Decompile time: 2.97 ms

local Parent = script:FindFirstAncestor("PhoneUpsell").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local Roact = require(Parent.Roact)
local normalizeFontFace = (require(Parent.Foundation)).Utility.normalizeFontFace

return function(a1)
    -- Line: 25
    -- upvalues: useStyle (val), React (val), ImageSetLabel (val), GetImageData (val), normalizeFontFace (val)
    -- upvalues: Roact (val)
    -- types: a1: table
    local v1 = useStyle()
    local Tokens = v1.Tokens
    local v2 = {
        Base = {
            Field = {Typography = Tokens.Typography.BodyLarge},
            FieldValue = {ContentColor = Tokens.Color.Content.Emphasis},
        },
    }
    local size = a1.size
    local layoutOrder = a1.layoutOrder
    local countryPrefix = a1.countryPrefix
    local Color3 = if not a1.error then
        v1.Theme.UIDefault.Color
    else
        Tokens.Color.System.Alert.Color3
    local Transparency = v1.Theme.UIDefault.Transparency
    local font = a1.font or v2.Base.Field.Typography.Font
    local textSize = a1.textSize or v2.Base.Field.Typography.FontSize
    local createElement = React.createElement
    local v3 = {
        ZIndex = 2,
        BackgroundTransparency = 1,
        Size = size,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(9, 9, 9, 9),
        Image = GetImageData("LuaApp/buttons/buttonStroke"),
        ImageColor3 = Color3,
        ImageTransparency = Transparency,
        LayoutOrder = layoutOrder,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Text = countryPrefix,
        FontFace = normalizeFontFace(font),
        TextSize = textSize,
        TextColor3 = v2.Base.FieldValue.ContentColor.Color3,
        TextTransparency = v2.Base.FieldValue.ContentColor.Transparency,
    }
    v5[Roact.Event.Activated] = a1.onButtonClick
    v5[Roact.Ref] = a1.forwardRef
    v4.Button = createElement_2("TextButton", v5)

    return createElement(ImageSetLabel, v3, v4)
end