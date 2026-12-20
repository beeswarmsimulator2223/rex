-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiContentRatingLabel
-- Decompile time: 12.33 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local FFlagSduiContentRatingLabelIarcSupport = require(Parent.SharedFlags).FFlagSduiContentRatingLabelIarcSupport
local Text = Foundation.Text
local Image = Foundation.Image
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local u30 = if not FFlagSduiContentRatingLabelIarcSupport then nil else ", "
local u34 = if not FFlagSduiContentRatingLabelIarcSupport then
    nil
else
    function(a1, a2, a3) -- Line: 38; upvalues: Cryo (val); types: a1: table?, a2: table?, a3: string
        local join = Cryo.List.join
        local v1 = if type(a2) ~= "table" then {} else a2
        local v2 = Cryo.List.filter(
            join(
                if type(a1) ~= "table" then {} else a1,
                v1
            ),
            function(a1) -- Line: 43
                local v1 = false

                if type(a1) == "string" then
                    v1 = a1 ~= ""
                end

                return v1
            end
        )

        if #v2 > 0 then
            return table.concat(v2, a3)
        end

        return nil
    end

return React.memo(function(a1)
    -- Line: 56
    -- upvalues: useScaledValue (val), useTokens (val), FFlagSduiContentRatingLabelIarcSupport (val), u30 (val)
    -- upvalues: u34 (val), React (val), View (val), Foundation (val), Text (val), Image (val)
    -- types: a1: table
    local createElement_2, createElement_3, createElement_4, fontStyle, titleFontStyle, v1, v2, v3, v4
    local v5 = useScaledValue(a1.width or 450)
    local v6 = useTokens()

    if not FFlagSduiContentRatingLabelIarcSupport then
        return React.createElement(
            View,
            {
                tag = "padding-medium gap-large radius-medium row align-y-center stroke-default size-full-0 auto-y",
                onActivated = a1.onActivated,
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                LayoutOrder = a1.layoutOrder,
            },
            {
                SizeConstraint = React.createElement(
                    "UISizeConstraint",
                    {
                        MaxSize = Vector2.new(v5, (1 / 0)),
                        MinSize = Vector2.new(0, v6.Size.Size_1700),
                    }
                ),
                RatingImage = if not a1.image then
                    nil
                else
                    React.createElement(
                        Image,
                        {
                            tag = "size-1700-1700",
                            LayoutOrder = 1,
                            Image = a1.image,
                            ScaleType = Enum.ScaleType.Fit,
                        }
                    ),
                RatingText = React.createElement(
                    Text,
                    {
                        tag = "fill auto-y text-wrap text-align-x-left",
                        LayoutOrder = 2,
                        Text = a1.displayText or "",
                        fontStyle = a1.fontStyle,
                    }
                ),
            }
        )
    end

    local v7 = false

    if type(a1.title) == "string" then
        v7 = a1.title ~= ""
    end

    local v8 = u34(a1.descriptors, a1.interactiveElements, if type(a1.descriptionSeparator) ~= "string" then u30 else if a1.descriptionSeparator == "" then u30 else a1.descriptionSeparator)
    local createElement = React.createElement
    local v9 = {
        tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium stroke-default radius-medium",
        sizeConstraint = {MaxSize = Vector2.new(v5, (1 / 0))},
        onActivated = a1.onActivated,
    }
    v9.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v9.LayoutOrder = a1.layoutOrder
    v9.testId = a1.testId
    local v10 = {RatingIcon = a1.iconComponent}

    if v7 then
        createElement_2 = React.createElement
        v2 = {}

        if not v7 then
            v3 = nil
        else
            createElement_3 = React.createElement
            v4 = {
                tag = "size-full-0 auto-y text-wrap text-align-x-left content-emphasis",
                LayoutOrder = 1,
                Text = a1.title,
            }
            titleFontStyle = a1.titleFontStyle or v6.Typography.TitleSmall
            v4.fontStyle = titleFontStyle
            v3 = createElement_3(Text, v4)
        end

        v2.RatingTitle = v3

        if not v8 then
            v3 = nil
        else
            createElement_4 = React.createElement
            v4 = {
                tag = "size-full-0 auto-y text-wrap text-align-x-left content-muted",
                LayoutOrder = 2,
                Text = v8,
            }
            fontStyle = a1.fontStyle or v6.Typography.BodySmall
            v4.fontStyle = fontStyle
            v3 = createElement_4(Text, v4)
        end

        v2.RatingDescription = v3
        v1 = createElement_2(
            View,
            {tag = "col fill auto-y", LayoutOrder = 2},
            v2
        )
    elseif not v8 then
        v1 = nil
    else
        createElement_2 = React.createElement
        v2 = {}

        if not v7 then
            v3 = nil
        else
            createElement_3 = React.createElement
            v4 = {
                tag = "size-full-0 auto-y text-wrap text-align-x-left content-emphasis",
                LayoutOrder = 1,
                Text = a1.title,
            }
            titleFontStyle = a1.titleFontStyle or v6.Typography.TitleSmall
            v4.fontStyle = titleFontStyle
            v3 = createElement_3(Text, v4)
        end

        v2.RatingTitle = v3

        if not v8 then
            v3 = nil
        else
            createElement_4 = React.createElement
            v4 = {
                tag = "size-full-0 auto-y text-wrap text-align-x-left content-muted",
                LayoutOrder = 2,
                Text = v8,
            }
            fontStyle = a1.fontStyle or v6.Typography.BodySmall
            v4.fontStyle = fontStyle
            v3 = createElement_4(Text, v4)
        end

        v2.RatingDescription = v3
        v1 = createElement_2(
            View,
            {tag = "col fill auto-y", LayoutOrder = 2},
            v2
        )
    end

    v10.TextColumn = v1

    return createElement(View, v9, v10)
end)