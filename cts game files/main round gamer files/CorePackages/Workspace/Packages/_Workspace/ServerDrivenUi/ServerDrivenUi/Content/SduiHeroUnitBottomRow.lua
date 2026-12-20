-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiHeroUnitBottomRow
-- Decompile time: 13.65 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagLuaAppAlignHeroUnitBottomRowCtaButton = require(Parent.SharedFlags).FFlagLuaAppAlignHeroUnitBottomRowCtaButton
local FFlagLuaAppHeroUnitSecondaryLabelText = require(ServerDrivenUi.FFlagLuaAppHeroUnitSecondaryLabelText)

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), FFlagLuaAppHeroUnitSecondaryLabelText (val), React (val), normalizeFontFace (val)
    -- upvalues: FFlagLuaAppAlignHeroUnitBottomRowCtaButton (val)
    -- types: a1: table
    local v1
    local layoutOrder = a1.layoutOrder
    local zIndex = a1.zIndex
    local position = a1.position
    local v2 = useTokens()
    local CaptionSmall = if not FFlagLuaAppHeroUnitSecondaryLabelText then
        v2.Typography.BodySmall
    else
        v2.Typography.CaptionSmall
    local Color3 = if not FFlagLuaAppHeroUnitSecondaryLabelText then
        v2.Color.Extended.Gray.Gray_400.Color3
    else
        v2.DarkMode.Content.Muted.Color3
    local FontSize = nil
    local Size_400 = nil
    local u36 = nil
    local u43 = nil
    local u50 = nil

    if FFlagLuaAppHeroUnitSecondaryLabelText then
        FontSize = CaptionSmall.FontSize
        Size_400 = v2.Size.Size_400
        u36 = v2.Size.Size_2500 * 3
        local useMemo = React.useMemo
        v1 = {CaptionSmall.Font}
        u43 = useMemo(
            function() -- Line: 53; upvalues: normalizeFontFace (upval), CaptionSmall (val)
                return (normalizeFontFace(CaptionSmall.Font))
            end,
            v1
        )
        v1 = {u43}
        u50 = React.useMemo(
            function() -- Line: 56; upvalues: u43 (ref)
                local v1 = u43
                return Font.new(v1.Family, Enum.FontWeight.SemiBold, v1.Style)
            end,
            v1
        )
    end

    local useMemo_3 = React.useMemo
    v1 = {}
    local rightLabelContent = a1.rightLabelContent
    local labelText = a1.labelText
    local secondaryLabelText = if not FFlagLuaAppHeroUnitSecondaryLabelText then
        nil
    else
        a1.secondaryLabelText
    v1[1] = rightLabelContent
    v1[2] = labelText
    v1[3] = CaptionSmall
    v1[4] = Color3
    v1[5] = secondaryLabelText
    v1[6] = if not FFlagLuaAppHeroUnitSecondaryLabelText then nil else FontSize
    v1[7] = if not FFlagLuaAppHeroUnitSecondaryLabelText then nil else Size_400
    v1[8] = if not FFlagLuaAppHeroUnitSecondaryLabelText then nil else u36
    v1[9] = if not FFlagLuaAppHeroUnitSecondaryLabelText then nil else u43
    v1[10] = if not FFlagLuaAppHeroUnitSecondaryLabelText then nil else u50
    local v3 = useMemo_3(
        function()
            -- Line: 63
            -- upvalues: a1 (val), React (upval), FFlagLuaAppHeroUnitSecondaryLabelText (upval), FontSize (ref)
            -- upvalues: Size_400 (ref), CaptionSmall (val), u50 (ref), Color3 (val), u43 (ref), u36 (ref)
            -- upvalues: normalizeFontFace (upval)
            local createElement_2, labelText, secondaryLabelText, v1, v2, v3, v4

            if a1.rightLabelContent then
                return React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        AnchorPoint = Vector2.new(1, 1),
                        Position = UDim2.new(1, 0, 1, 0),
                    },
                    {Content = a1.rightLabelContent}
                )
            end

            if a1.labelText and a1.labelText ~= "" then
                if not FFlagLuaAppHeroUnitSecondaryLabelText then
                    return React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.new(0, 0, 0, CaptionSmall.FontSize * CaptionSmall.LineHeight),
                            Text = a1.labelText,
                            TextSize = CaptionSmall.FontSize,
                            FontFace = normalizeFontFace(CaptionSmall.Font),
                            TextColor3 = Color3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                            AnchorPoint = Vector2.new(1, 1),
                            Position = UDim2.new(1, 0, 1, 0),
                        }
                    )
                end

                labelText = a1.labelText
                secondaryLabelText = a1.secondaryLabelText
                v1 = FontSize
                v2 = Size_400
                createElement_2 = React.createElement
                v3 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.new(1, 0, 1, 0),
                }
                v4 = {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                v4.MaturityLabel = if not labelText or labelText == "" then
                    nil
                else
                    React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.new(0, 0, 0, CaptionSmall.FontSize * CaptionSmall.LineHeight),
                            Text = labelText,
                            TextSize = CaptionSmall.FontSize,
                            FontFace = u50,
                            TextColor3 = Color3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                        }
                    )
                v4.SecondaryLabel = if not secondaryLabelText or secondaryLabelText == "" then
                    nil
                else
                    React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            TextWrapped = true,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, v2),
                            Text = secondaryLabelText,
                            TextSize = v1,
                            LineHeight = CaptionSmall.LineHeight,
                            FontFace = u43,
                            TextColor3 = Color3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                        },
                        {
                            UISizeConstraint = React.createElement(
                                "UISizeConstraint",
                                {
                                    MaxSize = Vector2.new(u36, (math.max(v2, v1 * CaptionSmall.LineHeight * 2))),
                                }
                            ),
                        }
                    )

                return createElement_2("Frame", v3, v4)
            end

            if FFlagLuaAppHeroUnitSecondaryLabelText
                and a1.secondaryLabelText
                and a1.secondaryLabelText ~= "" then
                if not FFlagLuaAppHeroUnitSecondaryLabelText then
                    return React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.new(0, 0, 0, CaptionSmall.FontSize * CaptionSmall.LineHeight),
                            Text = a1.labelText,
                            TextSize = CaptionSmall.FontSize,
                            FontFace = normalizeFontFace(CaptionSmall.Font),
                            TextColor3 = Color3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                            AnchorPoint = Vector2.new(1, 1),
                            Position = UDim2.new(1, 0, 1, 0),
                        }
                    )
                end

                labelText = a1.labelText
                secondaryLabelText = a1.secondaryLabelText
                v1 = FontSize
                v2 = Size_400
                createElement_2 = React.createElement
                v3 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.new(1, 0, 1, 0),
                }
                v4 = {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                v4.MaturityLabel = if not labelText or labelText == "" then
                    nil
                else
                    React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.new(0, 0, 0, CaptionSmall.FontSize * CaptionSmall.LineHeight),
                            Text = labelText,
                            TextSize = CaptionSmall.FontSize,
                            FontFace = u50,
                            TextColor3 = Color3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                        }
                    )
                v4.SecondaryLabel = if not secondaryLabelText or secondaryLabelText == "" then
                    nil
                else
                    React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            TextWrapped = true,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, v2),
                            Text = secondaryLabelText,
                            TextSize = v1,
                            LineHeight = CaptionSmall.LineHeight,
                            FontFace = u43,
                            TextColor3 = Color3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                        },
                        {
                            UISizeConstraint = React.createElement(
                                "UISizeConstraint",
                                {
                                    MaxSize = Vector2.new(u36, (math.max(v2, v1 * CaptionSmall.LineHeight * 2))),
                                }
                            ),
                        }
                    )

                return createElement_2("Frame", v3, v4)
            end

            return nil
        end,
        v1
    )
    local createElement = React.createElement
    local v4 = {
        Size = UDim2.new(1, 0, 0, v2.Size.Size_1000),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = layoutOrder,
        ZIndex = zIndex,
        Position = position,
    }
    local Tag = React.Tag
    v4[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    local v5 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                ItemLineAlignment = if not FFlagLuaAppAlignHeroUnitBottomRowCtaButton then
                    Enum.ItemLineAlignment.Center
                else
                    Enum.ItemLineAlignment.Automatic,
            }
        ),
    }
    local ctaButton = if not FFlagLuaAppAlignHeroUnitBottomRowCtaButton then
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
            },
            {ButtonContent = a1.ctaButton}
        )
    else
        a1.ctaButton
    v5.CTAButtonContainer = ctaButton
    v5.LabelContainer = React.createElement(
        "Frame",
        {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
        },
        {
            UIFlexItem = React.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.Fill}
            ),
            Label = v3,
        }
    )

    return (createElement("Frame", v4, v5))
end)