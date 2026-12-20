-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.TextStyle
-- Decompile time: 2.25 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local Dash = require(Parent.Dash)

require(Markdown.Types)
require(Parent.InlineLayout)

local InlineEngineTag = (require(Parent.MarkdownCore)).Enums.InlineEngineTag

return {
    getCodeTextStyles = function(a1) -- Line: 8; upvalues: Dash (val)
        return Dash.joinDeep(a1.textStyles, a1.codeStyles)
    end,
    getBaseTextElementEngineTags = function(a1) -- Line: 12; upvalues: InlineEngineTag (val)
        if not a1 then
            return nil
        end

        local v1 = {}

        if a1.bold then
            table.insert(
                v1,
                {name = InlineEngineTag.BOLD, attributes = {}}
            )
        end

        if a1.italic then
            table.insert(
                v1,
                {name = InlineEngineTag.ITALIC, attributes = {}}
            )
        end

        if a1.strike then
            table.insert(
                v1,
                {name = InlineEngineTag.STRIKE, attributes = {}}
            )
        end

        if a1.color then
            table.insert(
                v1,
                {name = InlineEngineTag.FONT, attributes = {color = a1.color}}
            )
        end

        if a1.underline then
            table.insert(
                v1,
                {name = InlineEngineTag.UNDERLINE, attributes = {}}
            )
        end

        return v1
    end,
    normalizeStyleFont = function(a1) -- Line: 55; upvalues: Dash (val)
        if not a1 then
            return a1
        end

        local v1 = Dash.omit(
            a1,
            {"font"}
        )

        if v1.fontFace == nil and a1.font ~= nil then
            local font_2 = if typeof(a1.font) ~= "Font" then
                Font.fromEnum(a1.font)
            else
                a1.font
            v1.fontFace = font_2
        end

        return v1
    end,
}