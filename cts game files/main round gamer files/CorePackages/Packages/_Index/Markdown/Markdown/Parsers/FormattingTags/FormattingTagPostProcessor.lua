-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.FormattingTags.FormattingTagPostProcessor
-- Decompile time: 6.58 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
require(Parent.CommonMark)

local FormattingTag = require(script.Parent.FormattingTag)
local TAGS = FormattingTag.TAGS
local u15 = {}
u15.__index = u15

function u15.new(a1) -- Line: 44; upvalues: u15 (val); types: a1: number?
    return (setmetatable(
        {_maxNesting = a1},
        u15
    ))
end

local function tagOf(a1) -- Line: 48; upvalues: TAGS (val)
    if a1.kind ~= "FormattingTagText" and a1.kind ~= "HtmlInline" then
        return nil
    end

    return TAGS[a1.literal]
end

local function containersTopDown(a1) -- Line: 56
    local v1, v2, v3
    local v4 = {}
    local v5 = {[a1] = 0}
    local v6 = {a1}

    while #v6 > 0 do
        v1 = table.remove(v6)

        if v1:getFirstChild() ~= nil then
            table.insert(v4, v1)

            v2 = v1:getFirstChild()

            while v2 do
                v3 = v5[v1]
                v5[v2] = v3 + (if not v2.isBlock then 1 else 0)

                table.insert(v6, v2)

                v2 = v2:getNext()
            end
        end
    end

    return v4, v5
end

local function wrap(a1, a2, a3, a4, a5) -- Line: 77; upvalues: FormattingTag (val); types: a4: table, a5: number?
    local v1
    local v2 = 0
    local v3 = a1:getNext()

    while v3 ~= a2 do
        v2 = math.max(v2, a4[v3] or 0)
        v3 = v3:getNext()
    end

    if a5 ~= nil and a5 <= v2 then
        return false
    end

    local v4 = FormattingTag.new(a3)
    a1:insertBefore(v4)

    v3 = a1:getNext()

    while v3 ~= a2 do
        v1 = v3:getNext()
        v4:appendChild(v3)

        v3 = v1
    end

    a1:unlink()
    a2:unlink()

    a4[v4] = v2 + 1

    return true
end

local function pairChildren(a1, a2, a3)
    -- Line: 102
    -- upvalues: TAGS (val), wrap (val)
    -- types: a2: table, a3: number?
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = {}
    local v8 = {b = {}, i = {}, u = {}, s = {}}
    local v9 = a1:getFirstChild()
    local v10, v11 = a2, a3

    while v9 ~= nil do
        v3 = v9:getNext()
        v4 = if v9.kind == "FormattingTagText" then
            TAGS[v9.literal]
        else
            if v9.kind ~= "HtmlInline" then nil else TAGS[v9.literal]

        if v4 ~= nil then
            v5 = v8[v4.name]

            if v4.closing then
                v1 = v5[#v5]

                if v1 ~= nil then
                    v2 = v6[v1]

                    for i = #v6, v1, -1 do
                        table.remove(v8[v7[i]])

                        v6[i] = nil
                        v7[i] = nil
                    end

                    if not wrap(v2, v9, v4.name, v10, v11) then
                        for j = #v6, 1, -1 do
                            table.remove(v8[v7[j]])

                            v6[j] = nil
                            v7[j] = nil
                        end
                    end
                end
            else
                table.insert(v6, v9)
                table.insert(v7, v4.name)
                table.insert(v5, #v6)
            end
        end

        v9 = v3
    end
end

function u15.process(a1, a2) -- Line: 142; upvalues: containersTopDown (val), pairChildren (val)
    local v1, v2, v3
    local v4 = {}
    local v5, v6 = containersTopDown(a2)
    local _maxNesting = a1._maxNesting

    for i = #v5, 1, -1 do
        v3 = v5[i]
        pairChildren(v3, v4, if _maxNesting == nil then nil else _maxNesting - v6[v3])

        if not v3.isBlock then
            v1 = 0
            v2 = v3:getFirstChild()

            while v2 ~= nil do
                v1 = math.max(v1, v4[v2] or 0)
                v2 = v2:getNext()
            end

            v4[v3] = v1 + 1
        end
    end

    return a2
end

return u15