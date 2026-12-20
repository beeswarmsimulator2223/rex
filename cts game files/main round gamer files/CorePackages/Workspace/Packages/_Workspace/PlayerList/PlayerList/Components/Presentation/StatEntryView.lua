-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.StatEntryView
-- Decompile time: 9.14 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useTokens = Foundation.Hooks.useTokens
local FFlagFontFacePlayerList = require(Parent.SharedFlags).FFlagFontFacePlayerList
local FormatStatString = require(Parent_2.Common.FormatStatString)
local useStyle = UIBlox.Core.Style.useStyle
local useLayoutValues = require(Parent_2.Common.useLayoutValues)

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: useStyle (val), useLayoutValues (val), FFlagFontFacePlayerList (val), useTokens (val)
    -- upvalues: normalizeFontFace (val), React (val), FormatStatString (val)
    -- types: a1: table
    local Font
    local v1 = useStyle()
    local v2 = useLayoutValues()
    local v3 = if not FFlagFontFacePlayerList then nil else useTokens()
    local StatTextSize = v2.StatTextSize
    local TextDefault = v1.Theme.TextDefault
    local textStyle = a1.textStyle
    local Color = if not textStyle then TextDefault.Color else textStyle.Color
    local Transparency = if not textStyle then TextDefault.Transparency else textStyle.Transparency
    local StrokeColor = if not textStyle then nil else textStyle.StrokeColor
    local StrokeTransparency = if not textStyle then
        nil
    else
        if not textStyle.StrokeTransparency then nil else textStyle.StrokeTransparency

    if v2.IsTenFoot then
        Font = if not FFlagFontFacePlayerList then
            v2.StatFont
        else
            normalizeFontFace(v2.StatFont)

        if a1.isTeamEntry then
            Font = if not FFlagFontFacePlayerList then
                v2.TeamStatFont
            else
                normalizeFontFace(v2.TeamStatFont)
        end
    else
        Font = if not FFlagFontFacePlayerList then
            v1.Font.CaptionHeader.Font
        else
            normalizeFontFace(v3.Typography.CaptionLarge.Font)
    end

    local useMemo = React.useMemo
    local v4 = {
        a1.showStatTitle,
        Font,
        StatTextSize,
        Color,
        Transparency,
        StrokeColor,
        StrokeTransparency,
    }
    local v5 = useMemo(
        function()
            -- Line: 66
            -- upvalues: a1 (val), FormatStatString (upval), FFlagFontFacePlayerList (upval), Font (ref)
            -- upvalues: StatTextSize (val), Color (val), Transparency (val), StrokeColor (val)
            -- upvalues: StrokeTransparency (val)
            local v1 = {
                BackgroundTransparency = 1,
                Text = a1.statValue:map(function(a1) -- Line: 68; upvalues: FormatStatString (upval)
                    return FormatStatString(a1)
                end),
            }
            local v2 = a1.showStatTitle and UDim2.fromScale(1, 0.5)
                or UDim2.fromScale(1, 1)
            v1.Size = v2
            v2 = a1.showStatTitle and UDim2.fromScale(0, 0.5) or UDim2.fromScale(0, 0)
            v1.Position = v2
            v1.Font = if not FFlagFontFacePlayerList then Font else nil
            v1.FontFace = if not FFlagFontFacePlayerList then nil else Font
            v1.TextSize = StatTextSize
            v1.TextColor3 = Color
            v1.TextTransparency = Transparency
            v1.TextStrokeColor3 = StrokeColor
            v1.TextStrokeTransparency = StrokeTransparency
            v1.TextTruncate = Enum.TextTruncate.AtEnd

            return v1
        end,
        v4
    )
    local createElement = React.createElement
    local v6 = {
        BorderSizePixel = 0,
        Size = UDim2.new(0, v2.StatEntrySizeX, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        LayoutOrder = a1.layoutOrder,
    }
    v6.BackgroundTransparency = if not a1.backgroundStyle then
        1
    else
        a1.backgroundStyle.Transparency
    v6.BackgroundColor3 = if not a1.backgroundStyle then nil else a1.backgroundStyle.Color
    local v7 = {}
    local v8 = if not a1.showStatTitle or not a1.statName then
        React.createElement("TextLabel", v5)
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)},
            {
                StatTitle = React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Text = a1.statName,
                        Size = UDim2.fromScale(1, 0.5),
                        Position = UDim2.fromScale(0, 0),
                        Font = if not FFlagFontFacePlayerList then v2.TitleStatFont else nil,
                        FontFace = if not FFlagFontFacePlayerList then nil else normalizeFontFace(v2.TitleStatFont),
                        TextSize = StatTextSize,
                        TextColor3 = Color,
                        TextTransparency = Transparency,
                        TextStrokeColor3 = StrokeColor,
                        TextStrokeTransparency = StrokeTransparency,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                ),
                StatText = React.createElement("TextLabel", v5),
            }
        )
    v7.PlayerStatDisplay = v8
    v7.DoubleOverLay = if not a1.doubleOverlay or not a1.overlayStyle then
        nil
    else
        React.createElement(
            "Frame",
            {
                ZIndex = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = a1.overlayStyle.Transparency,
                BackgroundColor3 = a1.overlayStyle.Color,
            }
        )
    v7.OverlayFrame = if not a1.overlayStyle then
        nil
    else
        React.createElement(
            "Frame",
            {
                ZIndex = 2,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = a1.overlayStyle.Transparency,
                BackgroundColor3 = a1.overlayStyle.Color,
            }
        )

    return (createElement("Frame", v6, v7))
end)