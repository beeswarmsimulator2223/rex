-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Subscription.SubscriptionTitle
-- Decompile time: 14.45 ms

local Parent = script.Parent.Parent.Parent
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local React = require(Parent.React)
local withStyle = UIBlox.Style.withStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local v1 = Roact.PureComponent:extend("SubscriptionTitle")
v1.validateProps = t.strictInterface({
    name = t.string,
    displayPrice = t.string,
    subscriptionProviderName = t.string,
    period = t.string,
    disclaimerText = t.string,
    layoutOrder = t.number,
    contentHeight = t.number,
    itemIcon = t.any,
})

local function createSubscriptionInfo(a1, a2)
    -- Line: 55
    -- upvalues: withStyle (val), React (val), normalizeFontFace (val)
    -- types: a1: table
    return withStyle(function(a1_2)
        -- Line: 56
        -- upvalues: React (upval), a1 (val), a2 (val), normalizeFontFace (upval)
        local Theme = a1_2.Theme
        local createElement = React.createElement
        local v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
        }
        local v2 = {}
        local createElement_2 = React.createElement
        local v3 = {SortOrder = Enum.SortOrder.LayoutOrder}
        v3.HorizontalAlignment = a2 and Enum.HorizontalAlignment.Left
            or Enum.HorizontalAlignment.Center
        v3.Padding = UDim.new(0, 8)
        v2.Layout = createElement_2("UIListLayout", v3)
        local v4 = {}
        local createElement_3 = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 20),
            Text = a1.subscriptionProviderName,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextEmphasis.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v5.TextXAlignment = a2 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v5.LayoutOrder = a1.layoutOrder
        v4.AppName = createElement_3("TextLabel", v5)
        local v6 = {}
        local createElement_4 = React.createElement
        local v7 = {
            BackgroundTransparency = 1,
            TextSize = 20,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 20),
            Text = a1.name,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextEmphasis.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v7.TextXAlignment = a2 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v7.LayoutOrder = a1.layoutOrder + 1
        v6.Title = createElement_4("TextLabel", v7)
        v3 = {}
        local createElement_5 = React.createElement
        local v8 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            BackgroundColor3 = Color3.fromRGB(255, 0, 0),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder + 2,
        }
        local v9 = {}
        local createElement_6 = React.createElement
        local v10 = {SortOrder = Enum.SortOrder.LayoutOrder}
        v10.HorizontalAlignment = a2 and Enum.HorizontalAlignment.Left
            or Enum.HorizontalAlignment.Center
        v10.FillDirection = Enum.FillDirection.Horizontal
        v9.Layout = createElement_6("UIListLayout", v10)
        local createElement_7 = React.createElement
        v10 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            RichText = true,
            TextWrapped = true,
            Size = UDim2.new(0, 0, 0, 16),
            Text = a1.displayPrice,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextDefault.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v10.TextXAlignment = a2 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v10.LayoutOrder = a1.layoutOrder + 1
        v10.AutomaticSize = Enum.AutomaticSize.X
        v9.Price = createElement_7("TextLabel", v10)
        local createElement_8 = React.createElement
        v10 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            RichText = true,
            TextWrapped = true,
            Size = UDim2.new(0, 0, 0, 16),
            Text = a1.period,
            TextColor3 = Theme.TextDefault.Color,
            TextTransparency = Theme.TextDefault.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v10.TextXAlignment = a2 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v10.LayoutOrder = a1.layoutOrder + 1
        v10.AutomaticSize = Enum.AutomaticSize.X
        v9.Period = createElement_8("TextLabel", v10)
        v3.PriceFrame = createElement_5("Frame", v8, v9)
        v5 = {}
        local createElement_9 = React.createElement
        v9 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 16),
            Text = a1.disclaimerText,
            TextColor3 = Theme.TextDefault.Color,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v9.TextXAlignment = a2 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v9.LayoutOrder = a1.layoutOrder + 3
        v5.DisclaimerText = createElement_9("TextLabel", v9)

        return createElement("Frame", v1, v2, v4, v6, v3, v5)
    end)
end

local function createCompactSubscriptionTitle(a1)
    -- Line: 157
    -- upvalues: React (val), ImageSetLabel (val), withStyle (val), normalizeFontFace (val)
    local createElement = React.createElement
    local v1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v2 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 24),
            }
        ),
        Icon = React.createElement(
            ImageSetLabel,
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 96, 0, 96),
                ScaleType = Enum.ScaleType.Fit,
                AutomaticSize = Enum.AutomaticSize.X,
                Image = a1.itemIcon,
            }
        ),
    }
    local u40 = true
    v2.SubscriptionInfo = withStyle(function(a1_2)
        -- Line: 56
        -- upvalues: React (upval), a1 (val), u40 (val), normalizeFontFace (upval)
        local Theme = a1_2.Theme
        local createElement = React.createElement
        local v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
        }
        local v2 = {}
        local createElement_2 = React.createElement
        local v3 = {SortOrder = Enum.SortOrder.LayoutOrder}
        v3.HorizontalAlignment = u40 and Enum.HorizontalAlignment.Left
            or Enum.HorizontalAlignment.Center
        v3.Padding = UDim.new(0, 8)
        v2.Layout = createElement_2("UIListLayout", v3)
        local v4 = {}
        local createElement_3 = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 20),
            Text = a1.subscriptionProviderName,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextEmphasis.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v5.TextXAlignment = u40 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v5.LayoutOrder = a1.layoutOrder
        v4.AppName = createElement_3("TextLabel", v5)
        local v6 = {}
        local createElement_4 = React.createElement
        local v7 = {
            BackgroundTransparency = 1,
            TextSize = 20,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 20),
            Text = a1.name,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextEmphasis.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v7.TextXAlignment = u40 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v7.LayoutOrder = a1.layoutOrder + 1
        v6.Title = createElement_4("TextLabel", v7)
        v3 = {}
        local createElement_5 = React.createElement
        local v8 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            BackgroundColor3 = Color3.fromRGB(255, 0, 0),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder + 2,
        }
        local v9 = {}
        local createElement_6 = React.createElement
        local v10 = {SortOrder = Enum.SortOrder.LayoutOrder}
        v10.HorizontalAlignment = u40 and Enum.HorizontalAlignment.Left
            or Enum.HorizontalAlignment.Center
        v10.FillDirection = Enum.FillDirection.Horizontal
        v9.Layout = createElement_6("UIListLayout", v10)
        local createElement_7 = React.createElement
        v10 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            RichText = true,
            TextWrapped = true,
            Size = UDim2.new(0, 0, 0, 16),
            Text = a1.displayPrice,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextDefault.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v10.TextXAlignment = u40 and Enum.TextXAlignment.Left
            or Enum.TextXAlignment.Center
        v10.LayoutOrder = a1.layoutOrder + 1
        v10.AutomaticSize = Enum.AutomaticSize.X
        v9.Price = createElement_7("TextLabel", v10)
        local createElement_8 = React.createElement
        v10 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            RichText = true,
            TextWrapped = true,
            Size = UDim2.new(0, 0, 0, 16),
            Text = a1.period,
            TextColor3 = Theme.TextDefault.Color,
            TextTransparency = Theme.TextDefault.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v10.TextXAlignment = u40 and Enum.TextXAlignment.Left
            or Enum.TextXAlignment.Center
        v10.LayoutOrder = a1.layoutOrder + 1
        v10.AutomaticSize = Enum.AutomaticSize.X
        v9.Period = createElement_8("TextLabel", v10)
        v3.PriceFrame = createElement_5("Frame", v8, v9)
        v5 = {}
        local createElement_9 = React.createElement
        v9 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 16),
            Text = a1.disclaimerText,
            TextColor3 = Theme.TextDefault.Color,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v9.TextXAlignment = u40 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v9.LayoutOrder = a1.layoutOrder + 3
        v5.DisclaimerText = createElement_9("TextLabel", v9)

        return createElement("Frame", v1, v2, v4, v6, v3, v5)
    end)

    return createElement("Frame", v1, v2)
end

local function createNormalSubscriptionTitle(a1)
    -- Line: 182
    -- upvalues: React (val), ImageSetLabel (val), withStyle (val), normalizeFontFace (val)
    local createElement = React.createElement
    local v1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v2 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, 24),
            }
        ),
        Icon = React.createElement(
            ImageSetLabel,
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 96, 0, 96),
                ScaleType = Enum.ScaleType.Fit,
                AutomaticSize = Enum.AutomaticSize.X,
                Image = a1.itemIcon,
            }
        ),
    }
    local u40 = false
    v2.SubscriptionInfo = withStyle(function(a1_2)
        -- Line: 56
        -- upvalues: React (upval), a1 (val), u40 (val), normalizeFontFace (upval)
        local Theme = a1_2.Theme
        local createElement = React.createElement
        local v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
        }
        local v2 = {}
        local createElement_2 = React.createElement
        local v3 = {SortOrder = Enum.SortOrder.LayoutOrder}
        v3.HorizontalAlignment = u40 and Enum.HorizontalAlignment.Left
            or Enum.HorizontalAlignment.Center
        v3.Padding = UDim.new(0, 8)
        v2.Layout = createElement_2("UIListLayout", v3)
        local v4 = {}
        local createElement_3 = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 20),
            Text = a1.subscriptionProviderName,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextEmphasis.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v5.TextXAlignment = u40 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v5.LayoutOrder = a1.layoutOrder
        v4.AppName = createElement_3("TextLabel", v5)
        local v6 = {}
        local createElement_4 = React.createElement
        local v7 = {
            BackgroundTransparency = 1,
            TextSize = 20,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 20),
            Text = a1.name,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextEmphasis.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v7.TextXAlignment = u40 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v7.LayoutOrder = a1.layoutOrder + 1
        v6.Title = createElement_4("TextLabel", v7)
        v3 = {}
        local createElement_5 = React.createElement
        local v8 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            BackgroundColor3 = Color3.fromRGB(255, 0, 0),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder + 2,
        }
        local v9 = {}
        local createElement_6 = React.createElement
        local v10 = {SortOrder = Enum.SortOrder.LayoutOrder}
        v10.HorizontalAlignment = u40 and Enum.HorizontalAlignment.Left
            or Enum.HorizontalAlignment.Center
        v10.FillDirection = Enum.FillDirection.Horizontal
        v9.Layout = createElement_6("UIListLayout", v10)
        local createElement_7 = React.createElement
        v10 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            RichText = true,
            TextWrapped = true,
            Size = UDim2.new(0, 0, 0, 16),
            Text = a1.displayPrice,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextDefault.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v10.TextXAlignment = u40 and Enum.TextXAlignment.Left
            or Enum.TextXAlignment.Center
        v10.LayoutOrder = a1.layoutOrder + 1
        v10.AutomaticSize = Enum.AutomaticSize.X
        v9.Price = createElement_7("TextLabel", v10)
        local createElement_8 = React.createElement
        v10 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            RichText = true,
            TextWrapped = true,
            Size = UDim2.new(0, 0, 0, 16),
            Text = a1.period,
            TextColor3 = Theme.TextDefault.Color,
            TextTransparency = Theme.TextDefault.Transparency,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v10.TextXAlignment = u40 and Enum.TextXAlignment.Left
            or Enum.TextXAlignment.Center
        v10.LayoutOrder = a1.layoutOrder + 1
        v10.AutomaticSize = Enum.AutomaticSize.X
        v9.Period = createElement_8("TextLabel", v10)
        v3.PriceFrame = createElement_5("Frame", v8, v9)
        v5 = {}
        local createElement_9 = React.createElement
        v9 = {
            BackgroundTransparency = 1,
            TextSize = 16,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 16),
            Text = a1.disclaimerText,
            TextColor3 = Theme.TextDefault.Color,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
        }
        v9.TextXAlignment = u40 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        v9.LayoutOrder = a1.layoutOrder + 3
        v5.DisclaimerText = createElement_9("TextLabel", v9)

        return createElement("Frame", v1, v2, v4, v6, v3, v5)
    end)

    return createElement("Frame", v1, v2)
end

function v1.getTitleHeight(a1, a2) -- Line: 207
    if a2 > 216 then
        return 216
    end

    return 96
end

function v1.render(a1)
    -- Line: 215
    -- upvalues: createNormalSubscriptionTitle (val), createCompactSubscriptionTitle (val)
    if 216 < a1.props.contentHeight then
        return createNormalSubscriptionTitle(a1.props)
    end

    return createCompactSubscriptionTitle(a1.props)
end

return v1