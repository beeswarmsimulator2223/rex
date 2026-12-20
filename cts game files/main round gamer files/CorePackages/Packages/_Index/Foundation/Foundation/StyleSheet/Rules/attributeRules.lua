-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.Rules.attributeRules
-- Decompile time: 45.37 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)

require(Foundation.Providers.Style.Tokens)
require(script.Parent.Types)

local cornerRules = require(script.Parent.cornerRules)
local shadowRules = require(script.Parent.shadowRules)
local tokenAttributePascalName = require(script.Parent.Parent.tokenAttributePascalName)

local function kebabToPascal(a1) -- Line: 27; types: a1: string
    return ((a1:gsub(
        "^%-?(.)",
        function(a1) -- Line: 29
            return a1:upper()
        end
    )):gsub(
        "%-(.)",
        function(a1) -- Line: 34
            return a1:upper()
        end
    ))
end

local function getTextPadding(a1, a2) -- Line: 41; types: a2: number
    return (UDim.new(0, (a1.TextSize / a2 * (a1.LineHeight * a2) - a1.TextSize) / 2))
end

local function DefaultSizeRules(a1, a2) -- Line: 50; types: a2: number
    local v1 = UDim.new(0, (a1.TextSize / a2 * (a1.LineHeight * a2) - a1.TextSize) / 2)
    return {
        {
            tag = "text-size-defaults",
            priority = -1,
            properties = {TextSize = "$TextSizeBodyLarge", LineHeight = a1.LineHeight},
            children = {
                {
                    tag = "text-size-defaults",
                    pseudo = "UIPadding",
                    priority = -1,
                    properties = {PaddingTop = "$TextPaddingBodyLarge", PaddingBottom = "$TextPaddingBodyLarge"},
                    attributes = {{name = "TextPaddingBodyLarge", value = v1}},
                },
            },
            attributes = {{name = "TextSizeBodyLarge", value = a1.TextSize}},
        },
    }
end

local function ListLayoutSpacingRules(a1, a2) -- Line: 88; upvalues: kebabToPascal (val), Dash (val)
    local v1, v2
    local v3 = {}

    for i, j in a1 do
        v1 = kebabToPascal(j.name)
        table.insert(
            v3,
            {
                pseudo = "UIListLayout",
                tag = ("gap-%*"):format(j.name),
                properties = {Padding = ("$Gap%*"):format(v1)},
                attributes = {{name = ("Gap%*"):format(v1), value = j.size}},
            }
        )
    end

    local v4 = {}

    for k, n in a2 do
        v2 = kebabToPascal(n.name)
        table.insert(
            v4,
            {
                pseudo = "UIListLayout",
                tag = ("gutter-%*"):format(n.name),
                properties = {Padding = ("$Gutter%*"):format(v2)},
                attributes = {{name = ("Gutter%*"):format(v2), value = n.size}},
            }
        )
    end

    return Dash.joinArrays(v3, v4)
end

local function CornerRules(a1) -- Line: 130; upvalues: cornerRules (val), kebabToPascal (val)
    return cornerRules(
        a1,
        function(a1) -- Line: 131; upvalues: kebabToPascal (upval)
            local v1 = kebabToPascal(a1.name)
            return {
                cornerValue = ("$Radius%*"):format(v1),
                attributes = {{name = ("Radius%*"):format(v1), value = a1.size}},
            }
        end
    )
end

local function ShadowRules(a1) -- Line: 145; upvalues: shadowRules (val)
    return shadowRules(a1)
end

local function SizeRules(a1) -- Line: 149; upvalues: kebabToPascal (val)
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v2 = kebabToPascal(j.name)
        table.insert(
            v3,
            {
                tag = ("size-%*"):format(j.name),
                properties = {Size = ("$Size%*"):format(v2)},
                attributes = {
                    {
                        name = ("Size%*"):format(v2),
                        value = UDim2.new(j.size, j.size),
                    },
                },
            }
        )

        for k, n in a1 do
            v1 = kebabToPascal(n.name)
            table.insert(
                v3,
                {
                    tag = ("size-%*-%*"):format(j.name, n.name),
                    properties = {Size = ("$Size%*_%*"):format(v2, v1)},
                    attributes = {
                        {
                            name = ("Size%*_%*"):format(v2, v1),
                            value = UDim2.new(j.size, n.size),
                        },
                    },
                }
            )
        end
    end

    return v3
end

local function TypographyRules(a1, a2) -- Line: 187; upvalues: kebabToPascal (val); types: a2: number
    local v1, v2
    local v3 = {}

    for i, j in a1 do
        v1 = kebabToPascal(i)
        v2 = UDim.new(0, (j.TextSize / a2 * (j.LineHeight * a2) - j.TextSize) / 2)

        table.insert(
            v3,
            {
                tag = ("text-%*"):format(i),
                properties = {
                    FontFace = ("$Font%*"):format(v1),
                    TextSize = ("$TextSize%*"):format(v1),
                    LineHeight = j.LineHeight,
                },
                attributes = {
                    {name = ("Font%*"):format(v1), value = j.Font},
                    {name = ("TextSize%*"):format(v1), value = j.TextSize},
                },
                children = {
                    {
                        pseudo = "UIPadding",
                        priority = 0,
                        tag = ("text-%*"):format(i),
                        properties = {
                            PaddingTop = ("$TextPadding%*"):format(v1),
                            PaddingBottom = ("$TextPadding%*"):format(v1),
                        },
                        attributes = {{name = ("TextPadding%*"):format(v1), value = v2}},
                    },
                },
            }
        )
    end

    return v3
end

local function PaddingRules(a1, a2) -- Line: 234; upvalues: kebabToPascal (val)
    local v1, v2, v3, v4, v5
    local v6 = {}

    for i, j in a1 do
        v5 = kebabToPascal(j.name)
        table.insert(
            v6,
            {
                pseudo = "UIPadding",
                tag = ("padding-%*"):format(j.name),
                properties = {
                    PaddingTop = ("$Padding%*"):format(v5),
                    PaddingBottom = ("$Padding%*"):format(v5),
                    PaddingLeft = ("$Padding%*"):format(v5),
                    PaddingRight = ("$Padding%*"):format(v5),
                },
                attributes = {{name = ("Padding%*"):format(v5), value = j.size}},
            }
        )
    end

    for k, n in a2 do
        v5 = kebabToPascal(n.name)
        table.insert(
            v6,
            {
                pseudo = "UIPadding",
                tag = ("margin-%*"):format(n.name),
                properties = {
                    PaddingTop = ("$Margin%*"):format(v5),
                    PaddingBottom = ("$Margin%*"):format(v5),
                    PaddingLeft = ("$Margin%*"):format(v5),
                    PaddingRight = ("$Margin%*"):format(v5),
                },
                attributes = {{name = ("Margin%*"):format(v5), value = n.size}},
            }
        )
    end

    local v7 = {
        x = {"PaddingLeft", "PaddingRight"},
        y = {"PaddingTop", "PaddingBottom"},
        top = {"PaddingTop"},
        bottom = {"PaddingBottom"},
        left = {"PaddingLeft"},
        right = {"PaddingRight"},
    }
    local v8 = nil
    local v9 = nil
    local v10, v11 = a1, a2

    for m, i5 in v7, v8, v9 do
        v1 = nil
        v2 = nil

        for i6, i7 in v10, v1, v2 do
            v3 = kebabToPascal(i7.name)
            v4 = {}

            for i8, i9 in i5 do
                v4[i9] = (("$Padding%*"):format(v3))
            end

            table.insert(
                v6,
                {
                    pseudo = "UIPadding",
                    tag = ("padding-%*-%*"):format(m, i7.name),
                    properties = v4,
                    attributes = {{name = ("Padding%*"):format(v3), value = i7.size}},
                }
            )
        end

        v1 = nil
        v2 = nil

        for i10, i11 in v11, v1, v2 do
            v3 = kebabToPascal(i11.name)
            v4 = {}

            for i12, i13 in i5 do
                v4[i13] = (("$Margin%*"):format(v3))
            end

            table.insert(
                v6,
                {
                    pseudo = "UIPadding",
                    tag = ("margin-%*-%*"):format(m, i11.name),
                    properties = v4,
                    attributes = {{name = ("Margin%*"):format(v3), value = i11.size}},
                }
            )
        end
    end

    return v6
end

local u44 = {
    Content = {"content"},
    Stroke = {"stroke"},
    Shift = {"bg"},
    Surface = {"bg"},
    OverMedia = {"bg"},
    System = {"bg", "content", "stroke"},
    Extended = {},
    Common = {},
    Selection = {},
    State = {},
    None = {},
}

local function GuiObjectDefaultRules() -- Line: 347
    return {{tag = "gui-object-defaults", priority = -1, properties = {BackgroundTransparency = 1}}}
end

local function DefaultFontRules(a1) -- Line: 359
    return {
        {
            tag = "text-defaults",
            priority = -1,
            properties = {FontFace = "$FontBodyLarge"},
            attributes = {{name = "FontBodyLarge", value = a1.Typography.BodyLarge.Font}},
        },
    }
end

local function DefaultColorRules(a1) -- Line: 378
    return {
        {
            tag = "text-color-defaults",
            priority = -1,
            properties = {
                TextColor3 = "$ColorContentDefaultColor3",
                TextTransparency = "$ColorContentDefaultTransparency",
            },
            attributes = {
                {
                    name = "ColorContentDefaultColor3",
                    value = a1.Color.Content.Default.Color3,
                },
                {
                    name = "ColorContentDefaultTransparency",
                    value = a1.Color.Content.Default.Transparency,
                },
            },
        },
    }
end

local function BackgroundRules(a1, a2)
    -- Line: 403
    -- upvalues: u44 (val), tokenAttributePascalName (val), kebabToPascal (val)
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if table.find(u44[i], "bg") then
            for k, n in j do
                v1 = tokenAttributePascalName(i, k)
                table.insert(
                    v3,
                    {
                        tag = ("bg-%*"):format(k),
                        properties = {
                            BackgroundColor3 = ("$Color%*%*Color3"):format(i, v1),
                            BackgroundTransparency = ("$Color%*%*Transparency"):format(i, v1),
                        },
                        attributes = {
                            {name = ("Color%*%*Color3"):format(i, v1), value = n.Color3},
                            {
                                name = ("Color%*%*Transparency"):format(i, v1),
                                value = n.Transparency,
                            },
                        },
                    }
                )
            end
        end
    end

    for m, i5 in a2 do
        v2 = kebabToPascal(m)
        table.insert(
            v3,
            {
                tag = ("bg-%*"):format(m),
                properties = {
                    BackgroundColor3 = ("$Color%*BackgroundColor3"):format(v2),
                    BackgroundTransparency = ("$Color%*BackgroundTransparency"):format(v2),
                },
                attributes = {
                    {
                        name = ("Color%*BackgroundColor3"):format(v2),
                        value = i5.Background.Color3,
                    },
                    {
                        name = ("Color%*BackgroundTransparency"):format(v2),
                        value = i5.Background.Transparency,
                    },
                },
            }
        )
    end

    return v3
end

local function StrokeSizeRules(a1) -- Line: 455; upvalues: kebabToPascal (val)
    local v1
    local v2 = {}

    for i, j in a1 do
        if j.name ~= "none" then
            v1 = kebabToPascal(j.name)
            table.insert(
                v2,
                {
                    pseudo = "UIStroke",
                    tag = ("stroke-%*"):format(j.name),
                    properties = {Thickness = ("$StrokeThickness%*"):format(v1)},
                    attributes = {{name = ("StrokeThickness%*"):format(v1), value = j.size}},
                }
            )
        end
    end

    return v2
end

local function StrokeRules(a1, a2)
    -- Line: 482
    -- upvalues: u44 (val), tokenAttributePascalName (val), kebabToPascal (val)
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if table.find(u44[i], "stroke") then
            for k, n in j do
                v1 = tokenAttributePascalName(i, k)
                table.insert(
                    v3,
                    {
                        pseudo = "UIStroke",
                        tag = ("stroke-%*"):format(k),
                        properties = {
                            Color = ("$Color%*%*Color3"):format(i, v1),
                            Transparency = ("$Color%*%*Transparency"):format(i, v1),
                        },
                        attributes = {
                            {name = ("Color%*%*Color3"):format(i, v1), value = n.Color3},
                            {
                                name = ("Color%*%*Transparency"):format(i, v1),
                                value = n.Transparency,
                            },
                        },
                    }
                )
            end
        end
    end

    for m, i5 in a2 do
        v2 = kebabToPascal(m)
        table.insert(
            v3,
            {
                pseudo = "UIStroke",
                tag = ("stroke-%*"):format(m),
                properties = {
                    Color = ("$Color%*BorderColor3"):format(v2),
                    Transparency = ("$Color%*BorderTransparency"):format(v2),
                },
                attributes = {
                    {name = ("Color%*BorderColor3"):format(v2), value = i5.Border.Color3},
                    {
                        name = ("Color%*BorderTransparency"):format(v2),
                        value = i5.Border.Transparency,
                    },
                },
            }
        )
    end

    for i6, i7 in {
        center = Enum.BorderStrokePosition.Center,
        inner = Enum.BorderStrokePosition.Inner,
        outer = Enum.BorderStrokePosition.Outer,
    } do
        table.insert(
            v3,
            {
                pseudo = "UIStroke",
                tag = ("stroke-position-%*"):format(i6),
                properties = {BorderStrokePosition = i7},
            }
        )
    end

    return v3
end

local function ContentRules(a1, a2)
    -- Line: 552
    -- upvalues: u44 (val), tokenAttributePascalName (val), kebabToPascal (val)
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if table.find(u44[i], "content") then
            for k, n in j do
                v1 = tokenAttributePascalName(i, k)
                table.insert(
                    v3,
                    {
                        tag = ("content-%*"):format(k),
                        properties = {
                            ImageColor3 = ("$Color%*%*Color3"):format(i, v1),
                            ImageTransparency = ("$Color%*%*Transparency"):format(i, v1),
                            TextColor3 = ("$Color%*%*Color3"):format(i, v1),
                            TextTransparency = ("$Color%*%*Transparency"):format(i, v1),
                        },
                        attributes = {
                            {name = ("Color%*%*Color3"):format(i, v1), value = n.Color3},
                            {
                                name = ("Color%*%*Transparency"):format(i, v1),
                                value = n.Transparency,
                            },
                        },
                    }
                )
            end
        end
    end

    for m, i5 in a2 do
        v2 = kebabToPascal(m)
        table.insert(
            v3,
            {
                tag = ("content-%*"):format(m),
                properties = {
                    ImageColor3 = ("$Color%*ForegroundColor3"):format(v2),
                    ImageTransparency = ("$Color%*ForegroundTransparency"):format(v2),
                    TextColor3 = ("$Color%*ForegroundColor3"):format(v2),
                    TextTransparency = ("$Color%*ForegroundTransparency"):format(v2),
                },
                attributes = {
                    {
                        name = ("Color%*ForegroundColor3"):format(v2),
                        value = i5.Foreground.Color3,
                    },
                    {
                        name = ("Color%*ForegroundTransparency"):format(v2),
                        value = i5.Foreground.Transparency,
                    },
                },
            }
        )
    end

    return v3
end

local function DeprecatedColorRules(a1) -- Line: 608; upvalues: tokenAttributePascalName (val)
    local v1, v2
    local v3 = {}

    for i, j in a1.System do
        v1 = i:sub(8)
        v2 = tokenAttributePascalName("System", i)

        table.insert(
            v3,
            {
                tag = ("bg-%*"):format(v1),
                properties = {
                    BackgroundColor3 = ("$ColorSystem%*Color3"):format(v2),
                    BackgroundTransparency = ("$ColorSystem%*Transparency"):format(v2),
                },
                attributes = {
                    {name = ("ColorSystem%*Color3"):format(v2), value = j.Color3},
                    {name = ("ColorSystem%*Transparency"):format(v2), value = j.Transparency},
                },
                deprecatedFor = ("bg-%*"):format(i),
            }
        )

        if v1 ~= "emphasis" then
            table.insert(
                v3,
                {
                    tag = ("content-%*"):format(v1),
                    properties = {
                        ImageColor3 = ("$ColorSystem%*Color3"):format(v2),
                        ImageTransparency = ("$ColorSystem%*Transparency"):format(v2),
                        TextColor3 = ("$ColorSystem%*Color3"):format(v2),
                        TextTransparency = ("$ColorSystem%*Transparency"):format(v2),
                    },
                    attributes = {
                        {name = ("ColorSystem%*Color3"):format(v2), value = j.Color3},
                        {
                            name = ("ColorSystem%*Transparency"):format(v2),
                            value = j.Transparency,
                        },
                    },
                    deprecatedFor = ("content-%*"):format(i),
                }
            )

            table.insert(
                v3,
                {
                    pseudo = "UIStroke",
                    tag = ("stroke-%*"):format(v1),
                    properties = {
                        Color = ("$ColorSystem%*Color3"):format(v2),
                        Transparency = ("$ColorSystem%*Transparency"):format(v2),
                    },
                    attributes = {
                        {name = ("ColorSystem%*Color3"):format(v2), value = j.Color3},
                        {
                            name = ("ColorSystem%*Transparency"):format(v2),
                            value = j.Transparency,
                        },
                    },
                    deprecatedFor = ("stroke-%*"):format(i),
                }
            )
        end
    end

    return v3
end

local function EngineDefaultBypassRules() -- Line: 687
    return {
        {tag = "x-default-transparency", properties = {BackgroundTransparency = 0}},
        {tag = "x-default-text-size", properties = {TextSize = 8}},
    }
end

local function ListLayoutRules() -- Line: 704; upvalues: Dash (val)
    local v1 = {
        {
            tag = "row",
            pseudo = "UIListLayout",
            properties = {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
        },
        {
            tag = "col",
            pseudo = "UIListLayout",
            properties = {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
        },
    }
    local v2 = {
        {
            tag = "align-x-left",
            pseudo = "UIListLayout",
            properties = {HorizontalAlignment = Enum.HorizontalAlignment.Left},
        },
        {
            tag = "align-x-center",
            pseudo = "UIListLayout",
            properties = {HorizontalAlignment = Enum.HorizontalAlignment.Center},
        },
        {
            tag = "align-x-right",
            pseudo = "UIListLayout",
            properties = {HorizontalAlignment = Enum.HorizontalAlignment.Right},
        },
        {
            tag = "align-y-top",
            pseudo = "UIListLayout",
            properties = {VerticalAlignment = Enum.VerticalAlignment.Top},
        },
        {
            tag = "align-y-center",
            pseudo = "UIListLayout",
            properties = {VerticalAlignment = Enum.VerticalAlignment.Center},
        },
        {
            tag = "align-y-bottom",
            pseudo = "UIListLayout",
            properties = {VerticalAlignment = Enum.VerticalAlignment.Bottom},
        },
    }
    local v3 = {}

    for i, j in {
        none = Enum.UIFlexAlignment.None,
        fill = Enum.UIFlexAlignment.Fill,
        around = Enum.UIFlexAlignment.SpaceAround,
        between = Enum.UIFlexAlignment.SpaceBetween,
        evenly = Enum.UIFlexAlignment.SpaceEvenly,
    } do
        table.insert(
            v3,
            {
                pseudo = "UIListLayout",
                tag = ("flex-%*"):format(i),
                properties = {HorizontalFlex = j, VerticalFlex = j},
            }
        )

        table.insert(
            v3,
            {
                pseudo = "UIListLayout",
                tag = ("flex-x-%*"):format(i),
                properties = {HorizontalFlex = j},
            }
        )

        table.insert(
            v3,
            {
                pseudo = "UIListLayout",
                tag = ("flex-y-%*"):format(i),
                properties = {VerticalFlex = j},
            }
        )
    end

    local v4 = {
        auto = Enum.ItemLineAlignment.Automatic,
        start = Enum.ItemLineAlignment.Start,
        center = Enum.ItemLineAlignment.Center,
        ["end"] = Enum.ItemLineAlignment.End,
        stretch = Enum.ItemLineAlignment.Stretch,
    }
    local v5 = {}

    for k, n in v4 do
        table.insert(
            v5,
            {
                pseudo = "UIListLayout",
                tag = ("items-%*"):format(k),
                properties = {ItemLineAlignment = n},
            }
        )
    end

    return Dash.joinArrays(
        v1,
        v2,
        {
            {tag = "wrap", pseudo = "UIListLayout", properties = {Wraps = true}},
            {tag = "no-wrap", pseudo = "UIListLayout", properties = {Wraps = false}},
        },
        v3,
        v5
    )
end

local function FlexItemRules() -- Line: 846; upvalues: Dash (val)
    local v1 = {
        {
            tag = "grow",
            pseudo = "UIFlexItem",
            properties = {FlexMode = Enum.UIFlexMode.Grow},
        },
        {
            tag = "shrink",
            pseudo = "UIFlexItem",
            properties = {FlexMode = Enum.UIFlexMode.Shrink},
        },
        {
            tag = "fill",
            pseudo = "UIFlexItem",
            properties = {FlexMode = Enum.UIFlexMode.Fill},
        },
        {
            tag = "no-flex",
            pseudo = "UIFlexItem",
            properties = {FlexMode = Enum.UIFlexMode.None},
        },
    }
    local v2 = {}
    local v3 = {}

    for i in {1, 2, 3, 4, 5} do
        table.insert(
            v2,
            {
                pseudo = "UIFlexItem",
                tag = ("grow-%*"):format(i),
                properties = {FlexMode = Enum.UIFlexMode.Custom, GrowRatio = i},
            }
        )

        table.insert(
            v3,
            {
                pseudo = "UIFlexItem",
                tag = ("shrink-%*"):format(i),
                properties = {FlexMode = Enum.UIFlexMode.Custom, ShrinkRatio = i},
            }
        )
    end

    local v4 = {
        auto = Enum.ItemLineAlignment.Automatic,
        start = Enum.ItemLineAlignment.Start,
        center = Enum.ItemLineAlignment.Center,
        ["end"] = Enum.ItemLineAlignment.End,
        stretch = Enum.ItemLineAlignment.Stretch,
    }
    local v5 = {}

    for j, k in v4 do
        table.insert(
            v5,
            {
                pseudo = "UIFlexItem",
                tag = ("self-%*"):format(j),
                properties = {ItemLineAlignment = k},
            }
        )
    end

    return Dash.joinArrays(v1, v2, v3, v5)
end

local function TextRules() -- Line: 925
    local v1 = {}

    for i, j in {
        left = Enum.TextXAlignment.Left,
        center = Enum.TextXAlignment.Center,
        right = Enum.TextXAlignment.Right,
    } do
        table.insert(
            v1,
            {tag = ("text-align-x-%*"):format(i), properties = {TextXAlignment = j}}
        )
    end

    for k, n in {
        top = Enum.TextYAlignment.Top,
        center = Enum.TextYAlignment.Center,
        bottom = Enum.TextYAlignment.Bottom,
    } do
        table.insert(
            v1,
            {tag = ("text-align-y-%*"):format(k), properties = {TextYAlignment = n}}
        )
    end

    for m, i5 in {
        none = Enum.TextTruncate.None,
        ["end"] = Enum.TextTruncate.AtEnd,
        split = Enum.TextTruncate.SplitWord,
    } do
        table.insert(
            v1,
            {tag = ("text-truncate-%*"):format(m), properties = {TextTruncate = i5}}
        )
    end

    table.insert(
        v1,
        {tag = "text-wrap", properties = {TextWrapped = true}}
    )

    table.insert(
        v1,
        {tag = "text-no-wrap", properties = {TextWrapped = false}}
    )

    return v1
end

local function AutomaticSizeRules() -- Line: 990
    local v1 = {
        none = Enum.AutomaticSize.None,
        x = Enum.AutomaticSize.X,
        y = Enum.AutomaticSize.Y,
        xy = Enum.AutomaticSize.XY,
    }
    local v2 = {}

    for i, j in v1 do
        table.insert(
            v2,
            {tag = ("auto-%*"):format(i), properties = {AutomaticSize = j}}
        )
    end

    return v2
end

local function PositionRules() -- Line: 1012
    local v1 = {}
    local v2 = {top = 0, center = 0.5, bottom = 1}
    local v3 = {left = 0, center = 0.5, right = 1}
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        for k, n in v2 do
            table.insert(
                v1,
                {
                    tag = ("position-%*-%*"):format(k, i),
                    properties = {Position = UDim2.fromScale(j, n)},
                }
            )
        end
    end

    return v1
end

local function AnchorPointRules() -- Line: 1030
    local v1 = {}
    local v2 = {top = 0, center = 0.5, bottom = 1}
    local v3 = {left = 0, center = 0.5, right = 1}
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        for k, n in v2 do
            table.insert(
                v1,
                {
                    tag = ("anchor-%*-%*"):format(k, i),
                    properties = {AnchorPoint = Vector2.new(j, n)},
                }
            )
        end
    end

    return v1
end

local function ClipsDescendantRules() -- Line: 1048
    return {
        {tag = "clip", properties = {ClipsDescendants = true}},
        {tag = "no-clip", properties = {ClipsDescendants = false}},
    }
end

local function roundDecimals(a1, a2) -- Line: 1065; types: a1: number, a2: number
    local v1 = 10 ^ a2
    return math.round(a1 * v1) / v1
end

local function AspectRatioRules() -- Line: 1070
    local v1 = {}

    for i, j in {{1, 1}, {5, 4}, {4, 3}, {3, 2}, {16, 9}, {2, 1}} do
        table.insert(
            v1,
            {
                pseudo = "UIAspectRatioConstraint",
                tag = ("aspect-%*-%*"):format(j[1], j[2]),
                properties = {AspectRatio = math.round(j[1] / j[2] * 1000) / 1000},
            }
        )

        if j[1] ~= j[2] then
            table.insert(
                v1,
                {
                    pseudo = "UIAspectRatioConstraint",
                    tag = ("aspect-%*-%*"):format(j[2], j[1]),
                    properties = {AspectRatio = math.round(j[2] / j[1] * 1000) / 1000},
                }
            )
        end
    end

    return v1
end

return {
    rulesGenerator = function(a1, a2)
        -- Line: 1098
        -- upvalues: Dash (val), GuiObjectDefaultRules (val), EngineDefaultBypassRules (val), FlexItemRules (val)
        -- upvalues: TextRules (val), AutomaticSizeRules (val), PositionRules (val), AnchorPointRules (val)
        -- upvalues: ClipsDescendantRules (val), AspectRatioRules (val), ListLayoutRules (val)
        -- upvalues: ListLayoutSpacingRules (val), cornerRules (val), kebabToPascal (val), shadowRules (val)
        -- upvalues: SizeRules (val), StrokeSizeRules (val), PaddingRules (val), DefaultColorRules (val)
        -- upvalues: DeprecatedColorRules (val), BackgroundRules (val), StrokeRules (val), ContentRules (val)
        -- upvalues: DefaultFontRules (val), DefaultSizeRules (val), TypographyRules (val)
        local colors = a2.colors
        local variants = a2.variants
        local gaps = a2.gaps
        local gutters = a2.gutters
        local radii = a2.radii
        local sizes = a2.sizes
        local strokes = a2.strokes
        local typography = a2.typography
        local paddings = a2.paddings
        local margins = a2.margins

        return (Dash.joinArrays(GuiObjectDefaultRules(), EngineDefaultBypassRules(), FlexItemRules(), TextRules(), AutomaticSizeRules(), PositionRules(), AnchorPointRules(), ClipsDescendantRules(), (AspectRatioRules()))),
            (Dash.joinArrays(
                ListLayoutRules(),
                ListLayoutSpacingRules(gaps, gutters),
                cornerRules(
                    radii,
                    function(a1) -- Line: 131; upvalues: kebabToPascal (upval)
                        local v1 = kebabToPascal(a1.name)
                        return {
                            cornerValue = ("$Radius%*"):format(v1),
                            attributes = {{name = ("Radius%*"):format(v1), value = a1.size}},
                        }
                    end
                ),
                shadowRules(a1),
                SizeRules(sizes),
                StrokeSizeRules(strokes),
                (PaddingRules(paddings, margins))
            )),
            (Dash.joinArrays(DefaultColorRules(a1), DeprecatedColorRules(colors), BackgroundRules(colors, variants), StrokeRules(colors, variants), (ContentRules(colors, variants)))),
            (Dash.joinArrays(DefaultFontRules(a1), DefaultSizeRules(typography["body-large"], a1.Config.Text.NominalScale), (TypographyRules(typography, a1.Config.Text.NominalScale))))
    end,
}