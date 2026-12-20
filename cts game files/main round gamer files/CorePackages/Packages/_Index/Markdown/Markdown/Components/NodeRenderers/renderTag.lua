-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.NodeRenderers.renderTag
-- Decompile time: 5.90 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Types)

local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dash = require(Parent.Dash)
local Flags = require(Parent.MarkdownCore).Flags
local ImageElement = require(Parent.InlineLayout).Components.InlineLayoutElements.ImageElement
local joinTags = require(Markdown.Utils.joinTags)
local mergeContexts = require(Markdown.Utils.mergeContexts)
local NodeType = require(Markdown.Enums.NodeType)

local function bold() -- Line: 15
    return {bold = true}
end

local function italic() -- Line: 21
    return {italic = true}
end

local function strike() -- Line: 27
    return {strike = true}
end

local function code(a1) -- Line: 33; upvalues: Dash (val)
    return Dash.joinDeep(
        a1.codeStyles,
        {selectable = true}
    )
end

local u44 = {
    b = bold,
    strong = bold,
    i = italic,
    em = italic,
    s = strike,
    del = strike,
    strike = strike,
    code = code,
    kbd = code,
}
local recycledElements = require(script.Parent.recycledElements)

return function(a1, a2)
    -- Line: 52
    -- upvalues: recycledElements (val), ImageElement (val), React (val), joinTags (val), Foundation (val)
    -- upvalues: mergeContexts (val), Flags (val), Dash (val), NodeType (val), u44 (val)
    if a1.text ~= "img" then
        if a1.text == "Button" then
            if a1.attributes and a1.attributes.text and a1.attributes.url then
                return React.createElement(
                    Foundation.Button,
                    {
                        tag = "auto-xy",
                        key = tostring(a1.index),
                        LayoutOrder = a1.index,
                        text = a1.attributes.text,
                        icon = a1.attributes.icon,
                        onActivated = function() -- Line: 115; upvalues: a2 (val), a1 (val)
                            a2.linkCallback(a1.attributes.url)
                        end,
                    }
                )
            end

            warn("Button tag misses required text and url attributes")

            return nil
        end

        if a1.text == "font" then
            return a2.processChildren(
                a1,
                mergeContexts(
                    a2,
                    {
                        textStyles = {
                            color = if not a1.attributes then
                                nil
                            else
                                if not a1.attributes.color then nil else a1.attributes.color,
                        },
                    }
                )
            )
        end

        if Flags.FFlagMarkdownTagFallbacks then
            local attributes_2 = a1.attributes and a1.attributes.href

            if a1.text == "a" and attributes_2 and a2.renderers and a2.renderers.LINK then
                return a2.renderers.LINK(
                    Dash.join(
                        a1,
                        {
                            attributes = Dash.join(
                                a1.attributes,
                                {url = attributes_2}
                            ),
                        }
                    ),
                    a2
                )
            end

            if a1.type ~= NodeType.InlineSpan then
                return React.createElement(
                    Foundation.View,
                    {
                        tag = "size-full-0 auto-y col",
                        key = tostring(a1.index),
                        LayoutOrder = a1.index,
                    },
                    (a2.processChildren(a1, a2))
                )
            end

            local v1 = u44[a1.text]

            return a2.processChildren(
                a1,
                mergeContexts(
                    a2,
                    {textStyles = if not v1 then {} else v1(a2)}
                )
            )
        end

        return nil
    end

    local size = a2.imageStyles.size
    local width = if not a1.attributes then
        size.Width.Offset
    else
        if not a1.attributes.width then
            size.Width.Offset
        else
            a1.attributes.width
    local height = if not a1.attributes then
        size.Height.Offset
    else
        if not a1.attributes.height then
            size.Height.Offset
        else
            a1.attributes.height

    if a2.isInline and a2.recycledInlineLayout then
        return recycledElements.image(a2.recycledInlineLayout, if not a1.attributes or not a1.attributes.src then "" else tostring(a1.attributes.src), tonumber(width) or size.Width.Offset, tonumber(height) or size.Height.Offset, a2.imageStyles)
    end

    if a2.isInline then
        local new = ImageElement.new
        local v2 = {LayoutOrder = a1.index}
        v2.Image = if not a1.attributes then
            ""
        else
            if not a1.attributes.src then "" else a1.attributes.src
        v2.Size = UDim2.fromOffset(width, height)
        v2.backgroundStyle = {
            Transparency = a2.imageStyles.backgroundTransparency,
            Color3 = a2.imageStyles.backgroundColor3,
        }
        v2.imageStyle = {Transparency = a2.imageStyles.transparency}
        v2.ScaleType = a2.imageStyles.scaleType
        v2.ResampleMode = a2.imageStyles.resampleMode
        v2.tag = a2.imageStyles.tags

        return new(v2)
    end

    local createElement = React.createElement
    local v3 = {key = tostring(a1.index), LayoutOrder = a1.index}
    v3.Image = if not a1.attributes then
        ""
    else
        if not a1.attributes.src then "" else a1.attributes.src
    v3.Size = UDim2.fromOffset(width, height)
    v3.BackgroundColor3 = a2.imageStyles.backgroundColor3
    v3.BackgroundTransparency = a2.imageStyles.backgroundTransparency
    v3.ImageTransparency = a2.imageStyles.transparency
    v3.ScaleType = a2.imageStyles.scaleType
    v3.ResampleMode = a2.imageStyles.resampleMode
    v3[React.Tag] = (joinTags("X-PadS X-Middle", a2.imageStyles.tags))

    return createElement("ImageLabel", v3)
end