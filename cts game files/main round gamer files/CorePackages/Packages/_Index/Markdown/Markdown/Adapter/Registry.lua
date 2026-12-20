-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.Registry
-- Decompile time: 4.32 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
require(script.Parent.AdapterTypes)
require(Parent.CommonMark)

local u16 = table.freeze({PARAGRAPH = true, HEADING = true, QUOTE = true})
local u19 = table.freeze({
    BOLD = true,
    BOLD_2 = true,
    ITALIC = true,
    ITALIC_2 = true,
    UNDERLINE = true,
    STRIKE = true,
    INLINE_CODE = true,
})
local u22 = table.freeze({form = "children"})
local u25 = table.freeze({form = "drop"})

local function policyRule(a1, a2) -- Line: 68; upvalues: u22 (val), u25 (val); types: a1: string, a2: string
    if a1 == "children" then
        return u22
    end

    if a1 == "drop" then
        return u25
    end

    error((("%* must be \"children\" or \"drop\", not %*"):format(a2, a1)))
end

local function commonRule(a1, a2) -- Line: 77; upvalues: u22 (val), u25 (val); types: a1: string
    if a2 == "children" then
        return u22
    end

    if a2 == "drop" then
        return u25
    end

    if type(a2) == "function" then
        return table.freeze({form = "handler", handler = a2})
    end

    if type(a2) ~= "table" then
        error((("The rule for %* must be \"children\", \"drop\", a function or a table"):format(a1)))
    end

    return nil
end

local function inlineRule(a1, a2) -- Line: 90; upvalues: commonRule (val), u19 (val); types: a1: string
    local v1 = commonRule(a1, a2)

    if v1 ~= nil then
        return v1
    end

    if a2.style ~= nil then
        if not u19[a2.style] then
            error((("The rule for %* has an unknown style %*"):format(a1, a2.style)))
        end

        return table.freeze({form = "style", style = a2.style})
    end

    if type(a2.text) == "function" then
        return table.freeze({form = "text", text = a2.text})
    end

    error((("The inline rule for %* needs a style or a text function"):format(a1)))
end

local function blockRule(a1, a2) -- Line: 106; upvalues: commonRule (val), u16 (val); types: a1: string
    local v1 = commonRule(a1, a2)

    if v1 ~= nil then
        return v1
    end

    if not u16[a2.as] then
        error((("The block rule for %* needs `as` a renderer block name that holds its children (PARAGRAPH, HEADING or QUOTE), not %*"):format(a1, a2.as)))
    elseif a2.attributes ~= nil and type(a2.attributes) ~= "function" then
        error((("The block rule for %* has attributes that aren't a function"):format(a1)))
    end

    return table.freeze({form = "as", as = a2.as, attributes = a2.attributes})
end

local u30 = {}
u30.__index = u30

function u30.new() -- Line: 134; upvalues: u22 (val), u30 (val)
    return (setmetatable(
        {
            _registry = {
                blockInText = "flatten",
                inline = {},
                block = {},
                unknownInline = u22,
                unknownBlock = u22,
                passes = {mergeText = true, dropEmpty = true},
            },
        },
        u30
    ))
end

function u30.inline(a1, a2, a3) -- Line: 146; upvalues: inlineRule (val); types: a2: string
    a1._registry.inline[a2] = (inlineRule(a2, a3))
end

function u30.block(a1, a2, a3) -- Line: 150; upvalues: blockRule (val); types: a2: string
    a1._registry.block[a2] = (blockRule(a2, a3))
end

function u30.fallback(a1, a2) -- Line: 154; upvalues: u22 (val), u25 (val)
    local v1
    local _registry = a1._registry

    if a2.unknownInline ~= nil then
        local unknownInline = a2.unknownInline

        if unknownInline == "children" then
            v1 = u22
        elseif unknownInline ~= "drop" then
            error((("unknownInline must be \"children\" or \"drop\", not %*"):format(unknownInline)))

            v1 = nil
        else
            v1 = u25
        end

        _registry.unknownInline = v1
    end

    if a2.unknownBlock ~= nil then
        local unknownBlock = a2.unknownBlock

        if unknownBlock == "children" then
            v1 = u22
        elseif unknownBlock ~= "drop" then
            error((("unknownBlock must be \"children\" or \"drop\", not %*"):format(unknownBlock)))

            v1 = nil
        else
            v1 = u25
        end

        _registry.unknownBlock = v1
    end

    local blockInText = a2.blockInText

    if blockInText ~= nil then
        if blockInText ~= "flatten" and blockInText ~= "drop" then
            error((("blockInText must be \"flatten\" or \"drop\", not %*"):format(blockInText)))
        end

        _registry.blockInText = blockInText
    end
end

function u30.pass(a1, a2, a3) -- Line: 171; types: a3: boolean
    local passes = a1._registry.passes

    if a2 == "mergeText" then
        passes.mergeText = a3
        return
    end

    if a2 == "dropEmpty" then
        passes.dropEmpty = a3
        return
    end

    error((("Unknown adapter pass %*"):format(a2)))
end

return {
    build = function(a1, a2) -- Line: 185; upvalues: u30 (val); types: a1: function, a2: table
        local extendAdapter
        local v1 = u30.new()

        a1(v1)

        for i, j in a2 do
            extendAdapter = j.extendAdapter

            if extendAdapter ~= nil then
                extendAdapter(v1)
            end
        end

        local _registry = v1._registry
        table.freeze(_registry.inline)
        table.freeze(_registry.block)
        table.freeze(_registry.passes)

        return table.freeze(_registry)
    end,
}