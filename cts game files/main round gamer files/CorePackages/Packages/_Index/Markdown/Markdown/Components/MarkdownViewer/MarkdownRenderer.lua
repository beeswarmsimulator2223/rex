-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.MarkdownViewer.MarkdownRenderer
-- Decompile time: 34.93 ms

local MessageBusService = game:GetService("MessageBusService")
local Parent = script:FindFirstAncestor("Components").Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Dash = require(Parent_2.Dash)
local Foundation = require(Parent_2.Foundation)
local InlineLayout = require(Parent_2.InlineLayout)
local MarkdownCore = require(Parent_2.MarkdownCore)
local View = Foundation.View
local Text = Foundation.Text
local Divider = Foundation.Divider
local Utils = Parent.Utils
local TextElement = InlineLayout.Components.InlineLayoutElements.TextElement
local SelectableTextElement = InlineLayout.Components.InlineLayoutElements.SelectableTextElement
local LinkElement = InlineLayout.Components.InlineLayoutElements.LinkElement
local ImageElement = InlineLayout.Components.InlineLayoutElements.ImageElement
local HardBreakElement = InlineLayout.Components.InlineLayoutElements.HardBreakElement
local mergeContexts = require(Utils.mergeContexts)
local processSoftBreaks = require(Utils.processSoftBreaks)
local shouldUseTopPadding = require(Utils.shouldUseTopPadding)
local TextStyle = require(Utils.TextStyle)
local MarkdownTable = require(script.Parent.Parent.NodeRenderers.MarkdownTable)
local renderInline = require(script.Parent.Parent.NodeRenderers.renderInline)
local renderTag = require(script.Parent.Parent.NodeRenderers.renderTag)
local recycledElements = require(script.Parent.Parent.NodeRenderers.recycledElements)
local BulletList = MarkdownCore.Components.BulletList
local getBaseTextElementEngineTags = TextStyle.getBaseTextElementEngineTags
local getCodeTextStyles = TextStyle.getCodeTextStyles
local normalizeStyleFont = TextStyle.normalizeStyleFont

require(Parent.Types)

local Highlighter = MarkdownCore.Utils.Highlighter
local getNodeTypeConfig = require(Parent.Utils.getNodeTypeConfig)
local isInlineElement = InlineLayout.Utils.isInlineElement
local Flags = MarkdownCore.Flags
local FFlagMarkdownTables = Flags.FFlagMarkdownTables

if not FFlagMarkdownTables then
    FFlagMarkdownTables = Flags.FFlagMarkdownTagFallbacks
end

local BuilderSans = Enum.Font.BuilderSans
local u109 = UDim2.fromOffset(16, 16)
local Code = Enum.Font.Code
local u115 = Font.new("rbxasset://fonts/families/BuilderMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)

local function u116(a1) -- Line: 53; types: a1: string
    print((("[Default link callback]: URL [%*] is clicked"):format(a1)))
end

local u117 = {renderers = {}}

local function getFontFace(a1, a2) -- Line: 61
    local fontFace = a1.fontFace or a1.font

    if typeof(fontFace) == "Font" then
        return fontFace
    end

    if fontFace then
        return Font.fromEnum(fontFace)
    end

    return Font.fromEnum(a2)
end

local function render(a1, a2)
    -- Line: 72
    -- upvalues: FFlagMarkdownTables (val), u117 (val), getNodeTypeConfig (val), isInlineElement (val)
    if not a1 then
        return nil
    end

    local renderers = if not FFlagMarkdownTables then
        u117.renderers
    else
        if not a2.renderers then u117.renderers else a2.renderers
    local v1 = renderers[a1.name]

    if not v1 then
        warn((("No renderer found for node: %*"):format(a1.name)))
        return nil
    end

    local v2 = v1(a1, a2)
    local v3 = getNodeTypeConfig(a1)
    local isElement = if not a2.recycledInlineLayout then
        isInlineElement
    else
        a2.recycledInlineLayout.isElement

    if v3 and not v3.validateRenderResult(v2, isElement) then
        warn((("Invalid render result for node: %* %* of type: %*"):format(a1.name, a1.text, a1.type)))
    end

    return v2
end

local function processChildren(a1, a2) -- Line: 97; upvalues: getNodeTypeConfig (val), render (val)
    local type_2, v1
    local children = a1.children

    if not children then
        return {}
    end

    local v2 = getNodeTypeConfig(a1)
    local children_2 = v2 and v2.children or {}
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in children, v4, v5 do
        type_2 = j.type

        if not children_2[type_2] then
            warn((("Invalid child node type. Parent node: %* %* of type: %* has invalid child node: %* %* of type: %*"):format(a1.name, a1.text, a1.type, j.name, j.text, type_2)))
        end

        v1 = render(j, a2)

        if v1 then
            if not (#v1 > 0) then
                table.insert(v3, v1)
            else
                for k, n in v1 do
                    table.insert(v3, n)
                end
            end
        end
    end

    return v3
end

local function computeLineNumbers(a1) -- Line: 173; types: a1: string
    local v1
    local v2 = #a1
    local v3 = {}
    local v4 = 1
    local v5 = 0

    while v5 <= v2 do
        v1 = string.find(a1, "\n", v5, true)

        if not v1 then
            break
        end

        v3[v4] = (tostring(v4))
        v4 = v4 + 1
        v5 = v1 + 1
    end

    v3[v4] = (tostring(v4))

    return table.concat(v3, "\n")
end

local function copyToClipboard(a1) -- Line: 192; upvalues: MessageBusService (val)
    pcall(function() -- Line: 193; upvalues: MessageBusService (upval), a1 (val)
        local MessageId = MessageBusService:GetMessageId("ExternalContentSharing", "setClipboardText")
        return MessageBusService:Publish(
            MessageId,
            {text = a1}
        )
    end)
end

local u139 = Dash.memoize(function(a1) -- Line: 201; upvalues: MessageBusService (val)
    return function() -- Line: 202; upvalues: a1 (val), MessageBusService (upval)
        local u0 = a1
        pcall(function() -- Line: 193; upvalues: MessageBusService (upval), u0 (val)
            local MessageId = MessageBusService:GetMessageId("ExternalContentSharing", "setClipboardText")
            return MessageBusService:Publish(
                MessageId,
                {text = u0}
            )
        end)
    end
end)

local function renderText(a1, a2)
    -- Line: 447
    -- upvalues: Flags (val), BuilderSans (val), recycledElements (val), processSoftBreaks (val)
    -- upvalues: getBaseTextElementEngineTags (val), SelectableTextElement (val), TextElement (val)
    local fontFace

    if not Flags.FFlagMarkdownAssistantParity then
        local textStyles = a2.textStyles
        local fontFace_2 = textStyles.fontFace or textStyles.font
        fontFace = if typeof(fontFace_2) ~= "Font" then
            if not fontFace_2 then Font.fromEnum(BuilderSans) else Font.fromEnum(fontFace_2)
        else
            fontFace_2
    else
        fontFace = a2.textStyles.fontFace
    end

    local color_2 = if typeof(a2.textStyles.color) ~= "string" then
        a2.textStyles.color
    else
        Color3.fromHex(a2.textStyles.color)

    if a2.recycledInlineLayout then
        return recycledElements.text(a2.recycledInlineLayout, a1, a2.textStyles, fontFace, color_2)
    end

    local v1 = {
        LayoutOrder = a1.index,
        Text = processSoftBreaks(a1.text),
        EngineTags = getBaseTextElementEngineTags(a2.textStyles),
        fontStyle = {Font = fontFace, FontSize = a2.textStyles.textSize},
        textStyle = {Color3 = color_2, Transparency = a2.textStyles.transparency},
        viewTags = a2.textStyles.viewTags,
        tag = if not Flags.FFlagMarkdownTables then nil else a2.textStyles.textTags,
    }

    if a2.textStyles.selectable then
        return SelectableTextElement.new(v1)
    end

    return TextElement.new(v1)
end

local function renderHardBreak(a1, a2) -- Line: 480; upvalues: HardBreakElement (val)
    if a2.recycledInlineLayout then
        return a2.recycledInlineLayout.HardBreak
    end

    return HardBreakElement
end

u117.defaultRenderers = {
    ROOT = function(a1, a2) -- Line: 129; upvalues: React (val), View (val)
        return React.createElement(
            View,
            {tag = "size-full-0 auto-y col", BorderSizePixel = 0, backgroundStyle = {Transparency = 1}},
            (a2.processChildren(a1, a2))
        )
    end,
    HEADING = function(a1, a2)
        -- Line: 140
        -- upvalues: React (val), View (val), shouldUseTopPadding (val), renderInline (val), mergeContexts (val)
        local v1 = math.clamp(if not a1.attributes then 1 else if type(a1.attributes.depth) ~= "number" then 1 else a1.attributes.depth, 1, #a2.headerStyles)
        local createElement = React.createElement
        local v2 = {tag = "size-full-0 auto-y", key = tostring(a1.index), LayoutOrder = a1.index}
        local v3 = {}
        local v4 = shouldUseTopPadding(a1)
            and React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, 20)}
            )
        v3.UIPadding = v4
        v3.InlineLayout = renderInline(
            a1,
            mergeContexts(
                a2,
                {textStyles = a2.headerStyles[v1]}
            )
        )

        return createElement(View, v2, v3)
    end,
    PARAGRAPH = function(a1, a2) -- Line: 159; upvalues: React (val), View (val), shouldUseTopPadding (val), renderInline (val)
        local createElement = React.createElement
        local v1 = {tag = "size-full-0 auto-y", key = tostring(a1.index), LayoutOrder = a1.index}
        local v2 = {}
        local v3 = shouldUseTopPadding(a1)
            and React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, 10)}
            )
        v2.UIPadding = v3
        v2.InlineLayout = renderInline(a1, a2)

        return createElement(View, v1, v2)
    end,
    CODE_BLOCK = function(a1, a2)
        -- Line: 207
        -- upvalues: Highlighter (val), getCodeTextStyles (val), Flags (val), u115 (val), Code (val)
        -- upvalues: computeLineNumbers (val), React (val), View (val), shouldUseTopPadding (val), Foundation (val)
        -- upvalues: u139 (val), Text (val), Dash (val)
        local fontFace
        local language = if not a1.attributes then nil else a1.attributes.language
        local text = a1.text
        local v1 = text

        if language == "lua" then
            v1 = Highlighter.highlight(text, a2.colorScheme)
        end

        local v2 = getCodeTextStyles(a2)
        local v3 = {TextWrapped = false, tag = "auto-xy padding-small align-y-top"}
        local v4 = {FontSize = v2.textSize}

        if not Flags.FFlagMarkdownAssistantParity then
            local fontFace_2 = v2.fontFace or v2.font
            fontFace = if typeof(fontFace_2) ~= "Font" then
                if not fontFace_2 then Font.fromEnum(Code) else Font.fromEnum(fontFace_2)
            else
                fontFace_2
        else
            fontFace = v2.fontFace or u115
        end

        v4.Font = fontFace
        v4.LineHeight = v2.lineHeight
        v3.fontStyle = v4
        v3.TextXAlignment = Enum.TextXAlignment.Left
        local v5 = v3
        v3 = {
            RichText = true,
            ZIndex = 1,
            Text = v1,
            textStyle = {Color3 = Highlighter.getTokenColor("iden")},
        }
        v4 = {
            ZIndex = 0,
            TextSelectable = true,
            Text = text,
            textStyle = {Transparency = 0.4, Color3 = Highlighter.getTokenColor("iden")},
        }
        local codeBackgroundStyles = a2.codeBackgroundStyles or {}
        local backgroundColor3 = codeBackgroundStyles.backgroundColor3
            or Highlighter.getTokenColor("background")
        local v6 = codeBackgroundStyles.backgroundTransparency or 0
        local v7 = nil
        local codeSettings = a2.codeSettings and a2.codeSettings.showLineNumbers

        if codeSettings then
            v7 = computeLineNumbers(text)
        end

        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y col",
                BorderSizePixel = 0,
                key = tostring(a1.index),
                LayoutOrder = a1.index,
                backgroundStyle = {Transparency = 1},
            },
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = if not shouldUseTopPadding(a1) then nil else UDim.new(0, 10),
                        PaddingBottom = UDim.new(0, 10),
                    }
                ),
                TitleBar = if not (a2.codeSettings and a2.codeSettings.showCopyButton) then
                    nil
                else
                    React.createElement(
                        Foundation.View,
                        {
                            tag = "size-full-0 auto-y row align-x-right bg-shift-300 radius-small",
                            LayoutOrder = 1,
                        },
                        {
                            CopyToClipboardButton = React.createElement(
                                Foundation.IconButton,
                                {
                                    size = Foundation.Enums.InputSize.Small,
                                    icon = {
                                        name = Foundation.Enums.IconName.TwoStackedSquares,
                                    },
                                    onActivated = u139(text),
                                }
                            ),
                        }
                    ),
                CodeWrapper = React.createElement(
                    Foundation.View,
                    {
                        LayoutOrder = 2,
                        tag = {["size-full-0 auto-y"] = true, ["row align-y-center"] = codeSettings},
                    },
                    {
                        LineNumbers = if not codeSettings then
                            nil
                        else
                            React.createElement(
                                Foundation.Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-0-0 auto-xy text-align-x-right text-align-y-center padding-small bg-shift-100 content-emphasis",
                                    Text = v7,
                                    fontStyle = v5.fontStyle,
                                }
                            ),
                        ScrollFrameWrapper = React.createElement(
                            Foundation.View,
                            {
                                tag = "size-full-0 auto-y fill",
                                LayoutOrder = 2,
                                Size = UDim2.fromScale(1, 0),
                            },
                            {
                                ScrollFrame = React.createElement(
                                    "ScrollingFrame",
                                    {
                                        BorderSizePixel = 0,
                                        BackgroundColor3 = backgroundColor3,
                                        BackgroundTransparency = v6,
                                        ScrollingDirection = Enum.ScrollingDirection.X,
                                        Size = UDim2.fromScale(1, 0),
                                        AutomaticSize = Enum.AutomaticSize.Y,
                                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                                    },
                                    {
                                        HighlightedCode = React.createElement(Text, Dash.join(v5, v3)),
                                        SelectableCodeWrapper = React.createElement(
                                            Foundation.View,
                                            {tag = v5.tag},
                                            {
                                                SelectableCode = React.createElement(
                                                    "TextBox",
                                                    {
                                                        BackgroundTransparency = 1,
                                                        TextEditable = false,
                                                        TextWrapped = false,
                                                        ClearTextOnFocus = false,
                                                        Text = v4.Text,
                                                        FontFace = v5.fontStyle.Font,
                                                        TextSize = v5.fontStyle.FontSize,
                                                        TextColor3 = v4.textStyle.Color3,
                                                        TextTransparency = v4.textStyle.Transparency,
                                                        TextXAlignment = Enum.TextXAlignment.Left,
                                                        TextYAlignment = Enum.TextYAlignment.Center,
                                                        ZIndex = v4.ZIndex,
                                                        Size = UDim2.fromScale(0, 0),
                                                        AutomaticSize = Enum.AutomaticSize.XY,
                                                        LineHeight = a2.codeStyles.lineHeight,
                                                    }
                                                ),
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end,
    STYLED_TEXT = function(a1, a2) -- Line: 429; upvalues: Dash (val), mergeContexts (val)
        local style = if not a1.attributes then
            nil
        else
            if not a1.attributes.style then nil else a1.attributes.style
        local v1 = {}

        if style == "BOLD" or style == "BOLD_2" then
            v1.bold = true
        elseif style == "ITALIC" or style == "ITALIC_2" then
            v1.italic = true
        elseif style == "UNDERLINE" then
            v1.underline = true
        elseif style == "STRIKE" then
            v1.strike = true
        elseif style == "INLINE_CODE" then
            v1 = Dash.joinDeep(
                a2.codeStyles,
                {selectable = true}
            )
        end

        return (a2.processChildren(
            a1,
            mergeContexts(
                a2,
                {textStyles = v1}
            )
        ))
    end,
    TEXT = renderText,
    LINK = function(a1, a2)
        -- Line: 488
        -- upvalues: mergeContexts (val), recycledElements (val), Dash (val), isInlineElement (val)
        -- upvalues: HardBreakElement (val), LinkElement (val)
        local url

        if not a1.attributes then
            url = a1.url

            if not url then
                url = ""
            end
        else
            url = a1.attributes.url

            if not url then
                url = a1.url

                if not url then
                    url = ""
                end
            end
        end

        local v1 = a2.processChildren(
            a1,
            mergeContexts(
                a2,
                {textStyles = {color = a2.linkStyles.linkColor}}
            )
        )

        local function onActivated() -- Line: 498; upvalues: a2 (val), url (val)
            a2.linkCallback(url)
        end

        if a2.recycledInlineLayout then
            return recycledElements.link(a2.recycledInlineLayout, v1, onActivated)
        end

        return LinkElement.new(
            Dash.filter(
                v1,
                function(a1) -- Line: 505; upvalues: isInlineElement (upval), HardBreakElement (upval)
                    return isInlineElement(a1) and a1 ~= HardBreakElement
                end
            ),
            {onActivated = onActivated}
        )
    end,
    LIST = function(a1, a2)
        -- Line: 350
        -- upvalues: React (val), View (val), render (val), Dash (val), BulletList (val), Flags (val), BuilderSans (val)
        -- upvalues: shouldUseTopPadding (val)
        local fontFace, v1
        local v2 = {}
        local v3 = nil

        for i = #a1.children, 1, -1 do
            v1 = a1.children[i]

            if v1.name == "LIST" then
                v3 = v1
            elseif not v3 then
                table.insert(
                    v2,
                    1,
                    {
                        Prefix = if not v1.attributes then nil else v1.attributes.prefix,
                        Item = render(v1, a2),
                    }
                )
            else
                table.insert(
                    v2,
                    1,
                    {
                        Prefix = if not v1.attributes then nil else v1.attributes.prefix,
                        Item = React.createElement(
                            View,
                            {
                                tag = "size-full-0 auto-y col",
                                BorderSizePixel = 0,
                                backgroundStyle = {Transparency = 1},
                            },
                            {
                                Item = render(
                                    Dash.join(
                                        v1,
                                        {index = 1}
                                    ),
                                    a2
                                ),
                                List = render(
                                    Dash.join(
                                        v3,
                                        {index = 2}
                                    ),
                                    a2
                                ),
                            }
                        ),
                    }
                )

                v3 = nil
            end
        end

        local createElement_2 = React.createElement
        local v4 = {
            TextWrapped = true,
            tag = "size-full-0 auto-y",
            key = tostring(a1.index),
            LayoutOrder = a1.index,
            Items = v2,
        }
        v1 = {}

        if not Flags.FFlagMarkdownAssistantParity then
            local textStyles = a2.textStyles
            local fontFace_2 = textStyles.fontFace or textStyles.font
            fontFace = if typeof(fontFace_2) ~= "Font" then
                if not fontFace_2 then
                    Font.fromEnum(BuilderSans)
                else
                    Font.fromEnum(fontFace_2)
            else
                fontFace_2
        else
            fontFace = a2.textStyles.fontFace
        end

        v1.Font = fontFace
        local color_2 = if typeof(a2.textStyles.color) ~= "string" then
            a2.textStyles.color
        else
            Color3.fromHex(a2.textStyles.color)
        v1.TextColor = color_2
        v1.TextSize = a2.textStyles.textSize
        v1.LineHeight = a2.textStyles.textSize
        v4.ListStyle = v1
        v1 = {}
        local v5 = shouldUseTopPadding(a1)
            and React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, 10)}
            )
        v1.UIPadding = v5

        return createElement_2(BulletList, v4, v1)
    end,
    LIST_ITEM = function(a1, a2) -- Line: 419; upvalues: React (val), View (val), renderInline (val)
        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                key = tostring(a1.index),
                LayoutOrder = a1.index,
            },
            {InlineLayout = renderInline(a1, a2)}
        )
    end,
    DIVIDER = function(a1) -- Line: 513; upvalues: React (val), View (val), shouldUseTopPadding (val), Divider (val)
        local createElement = React.createElement
        local v1 = {tag = "size-full-0 auto-y", key = tostring(a1.index), LayoutOrder = a1.index}
        local v2 = {}
        local v3 = shouldUseTopPadding(a1)
            and React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, 10)}
            )
        v2.UIPadding = v3
        v2.Divider = React.createElement(Divider)

        return createElement(View, v1, v2)
    end,
    QUOTE = function(a1, a2) -- Line: 528; upvalues: React (val), View (val), renderInline (val), mergeContexts (val)
        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y padding-small",
                key = tostring(a1.index),
                LayoutOrder = a1.index,
                backgroundStyle = {Transparency = 1},
            },
            {
                InlineLayoutWrapper = React.createElement(
                    View,
                    {
                        tag = "size-full-0 auto-y",
                        backgroundStyle = {Transparency = 0.9, Color3 = Color3.fromRGB(163, 162, 165)},
                    },
                    {
                        InlineLayout = renderInline(
                            a1,
                            mergeContexts(
                                a2,
                                {textStyles = {italic = true, transparency = 0.5}}
                            )
                        ),
                    }
                ),
            }
        )
    end,
    IMAGE = function(a1, a2) -- Line: 552; upvalues: u109 (val), recycledElements (val), ImageElement (val)
        local url = a1.attributes and a1.attributes.url or a1.url or nil

        if not a2.recycledInlineLayout then
            return ImageElement.new({
                LayoutOrder = a1.index,
                Image = url,
                Size = a2.imageStyles.size,
                backgroundStyle = {
                    Transparency = a2.imageStyles.backgroundTransparency,
                    Color3 = a2.imageStyles.backgroundColor3,
                },
                imageStyle = {Transparency = a2.imageStyles.transparency},
                ScaleType = a2.imageStyles.scaleType,
                ResampleMode = a2.imageStyles.resampleMode,
                tag = a2.imageStyles.tags,
            })
        end

        local size = a2.imageStyles.size or u109

        return recycledElements.image(a2.recycledInlineLayout, url, size.X.Offset, size.Y.Offset, a2.imageStyles)
    end,
    TAG = renderTag,
    BREAK = renderHardBreak,
    LINE_BREAK = renderHardBreak,
}

if Flags.FFlagMarkdownTables then
    u117.defaultRenderers.TABLE = MarkdownTable.renderTable
    u117.defaultRenderers.TABLE_ROW = MarkdownTable.renderTableRow
    u117.defaultRenderers.TABLE_HEADER = MarkdownTable.renderTableRow
    u117.defaultRenderers.TABLE_CELL = MarkdownTable.renderTableCell
end

if Flags.FFlagMarkdownTagFallbacks then
    u117.defaultRenderers.ACTION = renderText
end

function u117.render(a1, a2)
    -- Line: 619
    -- upvalues: u117 (val), Flags (val), normalizeStyleFont (val), Dash (val), u115 (val), BuilderSans (val)
    -- upvalues: Code (val), u109 (val), u116 (val), processChildren (val), FFlagMarkdownTables (val), render (val)
    -- types: a2: table
    local v1
    u117.renderers = a2.userRenderers
    local v2 = table.clone(
        a2.markdownRendererProps or {}
    )

    if not Flags.FFlagMarkdownAssistantParity then
        v1 = {
            textStyles = {textSize = 18, font = BuilderSans},
            codeStyles = {textSize = 18, lineHeight = 1.111, font = Code},
            headerStyles = {
                {textSize = 54, font = BuilderSans},
                {textSize = 45, font = BuilderSans},
                {textSize = 36, font = BuilderSans},
                {textSize = 27, font = BuilderSans},
            },
        }
    else
        v2.textStyles = normalizeStyleFont(v2.textStyles)
        v2.codeStyles = normalizeStyleFont(v2.codeStyles)

        if v2.headerStyles then
            v2.headerStyles = Dash.map(v2.headerStyles, normalizeStyleFont)
        end

        local BodyMedium = a2.tokens.Typography.BodyMedium
        local fontFace = normalizeStyleFont({font = BodyMedium.Font}).fontFace
        local FontSize = BodyMedium.FontSize
        v1 = {
            textStyles = {textSize = FontSize, fontFace = fontFace},
            codeStyles = {lineHeight = 1.111, textSize = FontSize, fontFace = u115},
            headerStyles = {
                {textSize = FontSize * 3, fontFace = fontFace},
                {textSize = FontSize * 2.5, fontFace = fontFace},
                {textSize = FontSize * 2, fontFace = fontFace},
                {textSize = FontSize * 1.5, fontFace = fontFace},
                {textSize = FontSize * 1.5, fontFace = fontFace},
                {textSize = FontSize * 1.5, fontFace = fontFace},
            },
        }
    end

    local joinDeep = Dash.joinDeep
    local v3 = {
        isInline = false,
        textStyles = v1.textStyles,
        codeStyles = v1.codeStyles,
        headerStyles = v1.headerStyles,
        imageStyles = {size = u109},
        linkStyles = {
            linkColor = ("#%*"):format((a2.tokens.Color.Content.Link.Color3:ToHex())),
        },
    }
    local linkCallback = a2.linkCallback or u116
    v3.linkCallback = linkCallback
    v3.colorScheme = a2.colorScheme
    v3.processChildren = processChildren
    v3.recycledInlineLayout = a2.recycledInlineLayout
    local v4 = joinDeep(v3, v2)

    if FFlagMarkdownTables then
        v4.renderers = a2.userRenderers
    end

    table.freeze(v4)

    return (render(a1, v4))
end

return u117