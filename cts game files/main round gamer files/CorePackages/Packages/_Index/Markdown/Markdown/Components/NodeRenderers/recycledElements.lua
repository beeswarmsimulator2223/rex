-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.NodeRenderers.recycledElements
-- Decompile time: 3.79 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local MarkdownCore = require(Parent.MarkdownCore)

require(Markdown.Types)

local processSoftBreaks = require(Markdown.Utils.processSoftBreaks)
local InlineEngineTag = MarkdownCore.Enums.InlineEngineTag
local u20 = Font.fromEnum(Enum.Font.BuilderSans)
local v1 = table.freeze({name = InlineEngineTag.STRIKE})
local v2 = table.freeze({name = InlineEngineTag.UNDERLINE})
local u32 = table.freeze({v1})
local u36 = table.freeze({v2})
local u41 = table.freeze({v1, v2})

local function engineTags(a1) -- Line: 22; upvalues: u41 (val), u32 (val), u36 (val)
    if a1.strike and a1.underline then
        return u41
    end

    if a1.strike then
        return u32
    end

    if a1.underline then
        return u36
    end

    return nil
end

local function styledFont(a1, a2) -- Line: 35; upvalues: u20 (val); types: a1: userdata?
    local v1 = a1 or u20
    return Font.new(v1.Family, if not a2.bold then v1.Weight else Enum.FontWeight.Bold, if not a2.italic then v1.Style else Enum.FontStyle.Italic)
end

local u46 = false

return {
    text = function(a1, a2, a3, a4, a5)
        -- Line: 44
        -- upvalues: processSoftBreaks (val), u20 (val), u41 (val), u32 (val), u36 (val)
        -- types: a4: userdata?, a5: userdata?
        local v1 = {Text = processSoftBreaks(a2.text)}
        local v2 = {}
        local v3 = a4 or u20
        v2.Font = Font.new(v3.Family, if not a3.bold then v3.Weight else Enum.FontWeight.Bold, if not a3.italic then v3.Style else Enum.FontStyle.Italic)
        v2.FontSize = a3.textSize
        v1.fontStyle = v2
        v1.textStyle = {Color3 = a5, Transparency = a3.transparency}

        if a3.selectable then
            return a1.SelectableText(v1)
        end

        v1.EngineTags = if not a3.strike then
            if not a3.strike then if not a3.underline then nil else u36 else u32
        else
            if not a3.underline then
                if not a3.strike then if not a3.underline then nil else u36 else u32
            else
                u41

        return a1.Text(v1)
    end,
    link = function(a1, a2, a3) -- Line: 63; types: a2: table, a3: function
        local v1 = {}

        for i, j in a2 do
            if a1.isElement(j) and j ~= a1.HardBreak then
                table.insert(v1, j)
            end
        end

        return a1.Link(
            {onActivated = a3},
            v1
        )
    end,
    image = function(a1, a2, a3, a4, a5)
        -- Line: 81
        -- upvalues: u46 (ref)
        -- types: a2: string?, a3: number, a4: number, a5: table
        if a5.tags ~= nil and not u46 then
            u46 = true
            warn("MarkdownViewer: imageStyles.tags isn't supported with RecycledInlineLayout and is ignored")
        end

        return a1.Image({
            Image = a2,
            Width = a3,
            Height = a4,
            ImageTransparency = a5.transparency,
            BackgroundColor3 = a5.backgroundColor3,
            BackgroundTransparency = a5.backgroundTransparency,
            ScaleType = a5.scaleType,
            ResampleMode = a5.resampleMode,
        })
    end,
}