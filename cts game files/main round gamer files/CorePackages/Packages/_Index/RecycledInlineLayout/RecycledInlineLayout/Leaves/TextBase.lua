-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Leaves.TextBase
-- Decompile time: 24.66 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local React = require(Parent.React)
local RichText = require(RecycledInlineLayout.Utils.RichText)
local SplitText = require(RecycledInlineLayout.Utils.SplitText)

require(RecycledInlineLayout.Types)

local getFontFace = require(RecycledInlineLayout.Utils.getFontFace)

local function fontSizeOf(a1) -- Line: 15
    if a1.fontStyle and a1.fontStyle.FontSize then
        return a1.fontStyle.FontSize
    end

    return 16
end

local function measureString(a1, a2, a3) -- Line: 20; upvalues: getFontFace (val), RichText (val); types: a2: string
    local v1 = getFontFace(a1.fontStyle)
    local FontSize = if not a1.fontStyle then
        16
    else
        if not a1.fontStyle.FontSize then 16 else a1.fontStyle.FontSize

    if RichText.hasTags(a1.EngineTags) then
        return a3.measureText(RichText.format(a2, a1.EngineTags), v1, FontSize, true)
    end

    return a3.measureText(a2, v1, FontSize)
end

local function foundationTextPadding(a1, a2) -- Line: 35
    local Typography = if not a1 then
        a2 and a2.Typography and a2.Typography.BodyLarge
    else
        if not a1.FontSize then
            a2 and a2.Typography and a2.Typography.BodyLarge
        else
            if not a1.LineHeight then
                a2 and a2.Typography and a2.Typography.BodyLarge
            else
                a1

    if Typography ~= nil and Typography.FontSize ~= nil and Typography.LineHeight ~= nil then
        return Typography.FontSize * (Typography.LineHeight - 1) / 2
    end

    return 0
end

local function withText(a1, a2) -- Line: 57; types: a2: string
    local v1 = table.clone(a1)
    v1.Text = a2

    return v1
end

local u36 = Font.fromEnum(Enum.Font.BuilderSans)

local function withDefaultColor(a1, a2) -- Line: 99
    local Default = a2.Color.Content.Default
    return a1:map(function(a1) -- Line: 101; upvalues: Default (val)
        local v1 = {}
        local Color3 = if not a1 then
            Default.Color3
        else
            if a1.Color3 == nil then Default.Color3 else a1.Color3
        v1.Color3 = Color3
        local Transparency = if not a1 then
            Default.Transparency
        else
            if a1.Transparency == nil then Default.Transparency else a1.Transparency
        v1.Transparency = Transparency

        return v1
    end)
end

local function fontFaceOf(a1) -- Line: 109; upvalues: getFontFace (val), u36 (val)
    return a1:map(function(a1) -- Line: 110; upvalues: getFontFace (upval), u36 (upval)
        return getFontFace(a1) or u36
    end)
end

local function fontSizeBinding(a1) -- Line: 115
    return a1:map(function(a1) -- Line: 116
        if a1 and a1.FontSize then
            return a1.FontSize
        end

        return 16
    end)
end

local function lineHeightOf(a1) -- Line: 172
    if a1.fontStyle and a1.fontStyle.LineHeight then
        return a1.fontStyle.LineHeight
    end

    return 1
end

local function colorHex(a1) -- Line: 176; types: a1: Vector2
    return string.format("#%02X%02X%02X", math.round(a1.R * 255), math.round(a1.G * 255), (math.round(a1.B * 255)))
end

local function strokeTag(a1, a2) -- Line: 188; types: a2: number?
    if a1 == nil then
        return nil
    end

    local v1 = {thickness = tostring(a2 or 1), transparency = tostring(a1.Transparency or 0)}

    if a1.Color3 ~= nil then
        local Color3 = a1.Color3
        v1.color = string.format("#%02X%02X%02X", math.round(Color3.R * 255), math.round(Color3.G * 255), (math.round(Color3.B * 255)))
    end

    return {name = "stroke", attributes = v1}
end

local function content(a1, a2, a3) -- Line: 203; upvalues: RichText (val); types: a1: string, a2: table?
    local v1 = if not RichText.hasTags(a2) then
        RichText.escape(a1)
    else
        RichText.format(a1, a2)

    if a3 ~= nil then
        v1 = ("%*%*</stroke>"):format(RichText.openTag(a3), v1)
    end

    return v1
end

local function markup(a1, a2)
    -- Line: 211
    -- upvalues: strokeTag (val), content (val), getFontFace (val), u36 (val), RichText (val)
    local v1 = if a2.strokeStyle ~= nil then
        nil
    else
        strokeTag(a1.strokeStyle, a1.strokeThickness)
    local v2 = content(a1.Text or "", a1.EngineTags, v1)
    local v3 = getFontFace(a1.fontStyle) or u36
    local v4 = getFontFace(a2.fontStyle) or u36

    if v3.Style == Enum.FontStyle.Italic and v4.Style ~= Enum.FontStyle.Italic then
        v2 = ("<i>%*</i>"):format(v2)
    end

    local v5 = {}

    if v3.Family ~= v4.Family then
        v5.family = v3.Family
    end

    if v3.Weight ~= v4.Weight then
        v5.weight = tostring(v3.Weight.Value)
    end

    if (if not a1.fontStyle then
        16
    else
        if not a1.fontStyle.FontSize then 16 else a1.fontStyle.FontSize)
        ~= (if not a2.fontStyle then
            16
        else
            if not a2.fontStyle.FontSize then 16 else a2.fontStyle.FontSize) then
        v5.size = tostring(if not a1.fontStyle then 16 else if not a1.fontStyle.FontSize then 16 else a1.fontStyle.FontSize)
    end

    local textStyle = a1.textStyle or {}
    local textStyle_2 = a2.textStyle or {}

    if textStyle.Color3 ~= nil and textStyle.Color3 ~= textStyle_2.Color3 then
        local Color3 = textStyle.Color3
        v5.color = string.format("#%02X%02X%02X", math.round(Color3.R * 255), math.round(Color3.G * 255), (math.round(Color3.B * 255)))
    end

    local v6 = textStyle.Transparency or 0

    if v6 ~= (textStyle_2.Transparency or 0) then
        v5.transparency = tostring(v6)
    end

    if next(v5) ~= nil then
        v2 = ("%*%*</font>"):format(
            RichText.openTag({name = "font", attributes = v5}),
            v2
        )
    end

    return v2
end

local function isItalic(a1) -- Line: 247; upvalues: getFontFace (val), u36 (val)
    local v1 = getFontFace(a1.fontStyle) or u36
    return v1.Style == Enum.FontStyle.Italic
end

local function hasColor(a1) -- Line: 252
    local v1 = false

    if a1.textStyle ~= nil then
        v1 = a1.textStyle.Color3 ~= nil
    end

    return v1
end

local function firstWhere(a1, a2) -- Line: 256; types: a1: table, a2: function
    for i, j in a1 do
        if a2(j) then
            return j
        end
    end

    return a1[1]
end

local function base(a1) -- Line: 268; upvalues: getFontFace (val), u36 (val); types: a1: table
    local v1, v2, v3
    local v4 = {}

    local function v5(a1) -- Line: 270; upvalues: getFontFace (upval), u36 (upval)
        local v1 = getFontFace(a1.fontStyle) or u36
        return not (v1.Style == Enum.FontStyle.Italic)
    end

    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a1, v6, v7 do
        v2 = getFontFace(j.fontStyle) or u36

        if not (v2.Style == Enum.FontStyle.Italic) then
            v4.fontStyle = j.fontStyle

            function v5(a1) -- Line: 273
                local v1 = false

                if a1.textStyle ~= nil then
                    v1 = a1.textStyle.Color3 ~= nil
                end

                return not v1
            end

            v6 = nil
            v7 = nil

            for k, n in v8, v6, v7 do
                v1 = false

                if n.textStyle ~= nil then
                    v1 = n.textStyle.Color3 ~= nil
                end

                if not v1 then
                    v4.textStyle = n.textStyle
                    v4.strokeStyle = v8[1].strokeStyle
                    v4.strokeThickness = v8[1].strokeThickness

                    return v4
                end
            end

            v3 = v8[1]
            v4.textStyle = v3.textStyle
            v4.strokeStyle = v8[1].strokeStyle
            v4.strokeThickness = v8[1].strokeThickness

            return v4
        end
    end

    v3 = v8[1]
    v4.fontStyle = v3.fontStyle

    function v5(a1) -- Line: 273
        local v1 = false

        if a1.textStyle ~= nil then
            v1 = a1.textStyle.Color3 ~= nil
        end

        return not v1
    end

    v6 = nil
    v7 = nil

    for m, i5 in v8, v6, v7 do
        v1 = false

        if i5.textStyle ~= nil then
            v1 = i5.textStyle.Color3 ~= nil
        end

        if not v1 then
            v4.textStyle = i5.textStyle
            v4.strokeStyle = v8[1].strokeStyle
            v4.strokeThickness = v8[1].strokeThickness

            return v4
        end
    end

    v3 = v8[1]
    v4.textStyle = v3.textStyle
    v4.strokeStyle = v8[1].strokeStyle
    v4.strokeThickness = v8[1].strokeThickness

    return v4
end

return {
    createMerge = function(a1) -- Line: 285; upvalues: lineHeightOf (val), markup (val), base (val)
        return {
            canMerge = function() -- Line: 287
                return true
            end,
            labelKey = lineHeightOf,
            markup = markup,
            base = base,
            sharedOnly = {"strokeStyle", "strokeThickness"},
            label = a1,
        }
    end,
    measure = function(a1, a2) -- Line: 28; upvalues: measureString (val)
        return measureString(a1, a1.Text or "", a2)
    end,
    measureFoundationText = function(a1, a2) -- Line: 53; upvalues: measureString (val)
        local v1 = measureString(a1, a1.Text or "", a2)
        local fontStyle = a1.fontStyle
        local new = Vector2.new
        local tokens = a2.tokens
        local Typography = if not fontStyle then
            tokens and tokens.Typography and tokens.Typography.BodyLarge
        else
            if not fontStyle.FontSize then
                tokens and tokens.Typography and tokens.Typography.BodyLarge
            else
                if not fontStyle.LineHeight then
                    tokens and tokens.Typography and tokens.Typography.BodyLarge
                else
                    fontStyle

        return v1
            + new(0, (if Typography == nil then 0 else if Typography.FontSize == nil then 0 else if Typography.LineHeight ~= nil then Typography.FontSize * (Typography.LineHeight - 1) / 2 else 0) * 2)
    end,
    withFoundationPadding = function(a1, a2, a3) -- Line: 49; types: a1: userdata
        local new = Vector2.new
        local tokens = a3.tokens
        local Typography = if not a2 then
            tokens and tokens.Typography and tokens.Typography.BodyLarge
        else
            if not a2.FontSize then
                tokens and tokens.Typography and tokens.Typography.BodyLarge
            else
                if not a2.LineHeight then
                    tokens and tokens.Typography and tokens.Typography.BodyLarge
                else
                    a2

        return a1
            + new(0, (if Typography == nil then 0 else if Typography.FontSize == nil then 0 else if Typography.LineHeight ~= nil then Typography.FontSize * (Typography.LineHeight - 1) / 2 else 0) * 2)
    end,
    split = function(a1, a2, a3, a4)
        -- Line: 63
        -- upvalues: SplitText (val), measureString (val)
        -- types: a2: number, a3: boolean
        local Symbol = if not a3 then
            a1.SplitBy or SplitText.SplitBy.Word
        else
            SplitText.SplitBy.Symbol
        local split = SplitText.split
        local v1 = a1.Text or ""
        local v2, v3 = split(
            Symbol,
            function(a1_2) -- Line: 71; upvalues: measureString (upval), a1 (val), a4 (val)
                return measureString(a1, a1_2, a4).X
            end,
            v1,
            a2
        )

        if v3 == nil then
            return a1, nil
        end

        local v4 = table.clone(a1)
        v4.Text = v2
        v1 = table.clone(a1)
        v1.Text = v3

        return v4, v1
    end,
    trimStart = function(a1) -- Line: 80
        local v1 = a1.Text or ""
        local v2 = string.gsub(v1, "^%s+", "")

        if v2 == "" then
            return nil
        end

        if v2 == v1 then
            return a1
        end

        local v3 = table.clone(a1)
        v3.Text = v2

        return v3
    end,
    trimEnd = function(a1) -- Line: 89
        local v1 = a1.Text or ""
        local v2 = string.gsub(v1, "%s+$", "")

        if v2 == v1 then
            return a1
        end

        local v3 = table.clone(a1)
        v3.Text = v2

        return v3
    end,
    styleProps = function(a1, a2) -- Line: 123; upvalues: getFontFace (val), u36 (val)
        local fontStyle = a1.fontStyle
        local textStyle = a1.textStyle
        local Default = a2.Color.Content.Default
        local v1 = textStyle:map(function(a1) -- Line: 101; upvalues: Default (val)
            local v1 = {}
            local Color3 = if not a1 then
                Default.Color3
            else
                if a1.Color3 == nil then Default.Color3 else a1.Color3
            v1.Color3 = Color3
            local Transparency = if not a1 then
                Default.Transparency
            else
                if a1.Transparency == nil then Default.Transparency else a1.Transparency
            v1.Transparency = Transparency

            return v1
        end)

        return {
            TextColor3 = v1:map(function(a1) -- Line: 127
                return a1.Color3
            end),
            TextTransparency = v1:map(function(a1) -- Line: 130
                return a1.Transparency
            end),
            FontFace = fontStyle:map(function(a1) -- Line: 110; upvalues: getFontFace (upval), u36 (upval)
                return getFontFace(a1) or u36
            end),
            TextSize = fontStyle:map(function(a1) -- Line: 116
                if a1 and a1.FontSize then
                    return a1.FontSize
                end

                return 16
            end),
            LineHeight = fontStyle:map(function(a1) -- Line: 135
                if a1 and a1.LineHeight then
                    return a1.LineHeight
                end

                return 1
            end),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
        }
    end,
    foundationProps = function(a1, a2) -- Line: 147; upvalues: getFontFace (val), u36 (val)
        local fontStyle = a1.fontStyle
        local v1 = {
            fontStyle = {
                Font = fontStyle:map(function(a1) -- Line: 110; upvalues: getFontFace (upval), u36 (upval)
                    return getFontFace(a1) or u36
                end),
                FontSize = fontStyle:map(function(a1) -- Line: 116
                    if a1 and a1.FontSize then
                        return a1.FontSize
                    end

                    return 16
                end),
            },
        }
        local textStyle = a1.textStyle
        local Default = a2.Color.Content.Default
        v1.textStyle = textStyle:map(function(a1) -- Line: 101; upvalues: Default (val)
            local v1 = {}
            local Color3 = if not a1 then
                Default.Color3
            else
                if a1.Color3 == nil then Default.Color3 else a1.Color3
            v1.Color3 = Color3
            local Transparency = if not a1 then
                Default.Transparency
            else
                if a1.Transparency == nil then Default.Transparency else a1.Transparency
            v1.Transparency = Transparency

            return v1
        end)
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center

        return v1
    end,
    useLineHeight = function(a1) -- Line: 157; upvalues: React (val)
        local u4 = React.useRef(nil)
        local v1 = {a1}

        React.useLayoutEffect(
            function() -- Line: 159; upvalues: u4 (val), a1 (val), React (upval)
                local function apply(a1) -- Line: 160; upvalues: u4 (upval)
                    local current = u4.current

                    if current ~= nil then
                        current.LineHeight = if not a1 then
                            1
                        else
                            if not a1.LineHeight then 1 else a1.LineHeight
                    end
                end

                local v1 = a1:getValue()
                local current = u4.current

                if current ~= nil then
                    current.LineHeight = if not v1 then
                        1
                    else
                        if not v1.LineHeight then 1 else v1.LineHeight
                end

                return React.__subscribeToBinding(a1, apply)
            end,
            v1
        )

        return u4
    end,
}