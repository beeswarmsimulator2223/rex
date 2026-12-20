-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.WikiMarkdownParser.PostProcessTree
-- Decompile time: 13.48 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

local insert = table.insert
local Constants = require(script.Parent.Parent.Constants)
local CONTAINERS = Constants.CONTAINERS
local INLINE_TEXT = Constants.INLINE_TEXT
local PLAIN_TEXT = Constants.PLAIN_TEXT
local STYLED_TEXT = Constants.STYLED_TEXT
local getNodeType = require(script.Parent.Parent.getNodeType)
local isNodeBlock = require(script.Parent.Parent.isNodeBlock)
local u31 = {}

function u31.postProcessTree(a1, a2)
    -- Line: 23
    -- upvalues: CONTAINERS (val), INLINE_TEXT (val), u31 (val), insert (val), PLAIN_TEXT (val), isNodeBlock (val)
    local text, v1, v2, v3
    local v4 = {}
    local v5 = 1
    local children = a1.children
    local v6 = false

    if a1.name == "TAG" then
        v6 = a2.inlineTags[a1.text]
    end

    local v7 = CONTAINERS[a1.name] and not v6
    local v8, v9 = a2, a1

    while v5 <= #children do
        v3 = children[v5]
        text = false

        if v3.name == "TAG" then
            text = v3.text and v8.inlineTags[v3.text]
        end

        if not INLINE_TEXT[v3.name] and not text then
            if PLAIN_TEXT[v3.name] then
                v1, v2 = u31.mergeTextNodes(children, v5, v8)
                assert(v1 > 0, "Did not find a text node when expected")

                if v2.text and #v2.text > 0 then
                    insert(v4, v2)
                end

                v5 = v5 + v1
            elseif v3.name == "LIST_ITEM" then
                v1, v2 = u31.buildList(children, v5, v8)
                insert(v4, v2)
                assert(v1 > 0, "Did not find a list node when expected")

                v5 = v5 + v1
            elseif v3.name == "TABLE_ROW" then
                v1, v2 = u31.buildTable(children, v5, v8)
                insert(v4, v2)
                assert(v1 > 0, "Did not find a table row node when expected")

                v5 = v5 + v1
            else
                if v3.name ~= "LINE_BREAK" then
                    v3.children = u31.postProcessTree(v3, v8)
                    insert(v4, v3)
                end

                v5 = v5 + 1
            end
        elseif v7 then
            v1, v2 = u31.buildParagraph(children, v5, v8)
            assert(v1 > 0, "Did not find an inline node when expected")

            if #v2.children > 0 then
                insert(v4, v2)
            end

            v5 = v5 + v1
        elseif PLAIN_TEXT[v3.name] then
            v1, v2 = u31.mergeTextNodes(children, v5, v8)
            assert(v1 > 0, "Did not find a text node when expected")

            if v2.text and #v2.text > 0 then
                insert(v4, v2)
            end

            v5 = v5 + v1
        elseif v3.name == "LIST_ITEM" then
            v1, v2 = u31.buildList(children, v5, v8)
            insert(v4, v2)
            assert(v1 > 0, "Did not find a list node when expected")

            v5 = v5 + v1
        elseif v3.name == "TABLE_ROW" then
            v1, v2 = u31.buildTable(children, v5, v8)
            insert(v4, v2)
            assert(v1 > 0, "Did not find a table row node when expected")

            v5 = v5 + v1
        else
            if v3.name ~= "LINE_BREAK" then
                v3.children = u31.postProcessTree(v3, v8)
                insert(v4, v3)
            end

            v5 = v5 + 1
        end
    end

    if isNodeBlock(v9) then
        v3 = v4[1]

        if v3 and v3.text then
            v3.text = v3.text:gsub("^%s+", "")
        end

        local v10 = v4[#v4]

        if v10 and v10.text then
            v10.text = v10.text:gsub("%s+$", "")
        end
    end

    return v4
end

function u31.buildParagraph(a1, a2, a3)
    -- Line: 87
    -- upvalues: INLINE_TEXT (val), PLAIN_TEXT (val), u31 (val), insert (val), getNodeType (val)
    -- types: a1: table, a2: number
    local text, v1, v2, v3, v4
    local v5 = {}
    local v6 = 0
    local v7 = a2
    local v8, v9, v10 = a1, a3, a2

    while v7 <= #v8 do
        v2 = v8[v7]
        text = false

        if v2.name == "TAG" then
            text = v2.text and v9.inlineTags[v2.text]
        end

        v3 = INLINE_TEXT[v2.name] or text

        if not PLAIN_TEXT[v2.name] then
            if not v3 then
                break
            end

            insert(v5, v2)

            v6 = v6 + 1
            v7 = v7 + 1
        else
            v4, v1 = u31.mergeTextNodes(v8, v7, v9)

            if v1.text and #v1.text > 0 then
                insert(v5, v1)
            end

            assert(v4 > 0, "Did not find a rich text node when expected")

            v6 = v6 + v4
            v7 = v7 + v4
        end
    end

    return v6,
        {
            name = "PARAGRAPH",
            children = v5,
            offset = v8[v10].offset,
            type = getNodeType("PARAGRAPH", v9),
        }
end

function u31.outputRichText(a1, a2) -- Line: 123; upvalues: STYLED_TEXT (val), u31 (val)
    local v1 = if not a1.attributes then nil else STYLED_TEXT[a1.attributes.style]

    if v1 then
        local v2, v3 = u31.mergeTextNodes(a1.children, 1, a2)
        assert(v2 == #a1.children, (("Found non-inline content inside inline element at %*"):format(a1.offset)))

        return (("<%*>%*</%*>"):format(v1, v3.text, v1))
    end

    if a1.text then
        return a1.text
    end

    assert(false, (("No text for node at %*"):format(a1.offset)))
end

function u31.buildList(a1, a2, a3)
    -- Line: 137
    -- upvalues: u31 (val), insert (val), getNodeType (val)
    -- types: a1: table, a2: number
    local v1, v2, v3
    local v4 = 0
    local depth = a1[a2].attributes.depth
    local v5 = {}
    local v6 = a2
    local v7, v8, v9 = a1, a3, a2

    while v6 <= #v7 do
        v2 = v7[v6]

        if v2.name ~= "LIST_ITEM" then
            break
        end

        if v2.attributes.depth ~= depth then
            if not (depth < v2.attributes.depth) then
                break
            end

            v3, v1 = u31.buildList(v7, v6, v8)
            insert(v5, v1)
            assert(v3 > 0, "Did not find a list node when expected")

            v6 = v6 + v3
            v4 = v4 + v3
        else
            v2.children = u31.postProcessTree(v2, v8)
            insert(v5, v2)

            v4 = v4 + 1
            v6 = v6 + 1
        end
    end

    return v4,
        {
            name = "LIST",
            attributes = {depth = depth},
            children = v5,
            offset = v7[v9].offset,
            type = getNodeType("LIST", v8),
        }
end

function u31.buildTable(a1, a2, a3)
    -- Line: 177
    -- upvalues: u31 (val), insert (val), getNodeType (val)
    -- types: a1: table, a2: number
    local v1, v2, v3
    local v4 = 0
    local v5 = {}
    local v6 = #a1

    for i = a2, v6 do
        v2 = a1[i]

        if v2.name ~= "TABLE_ROW" then
            break
        end

        v3 = u31.buildTableCells(v2, a3)

        if v3 then
            v2.children = v3
            insert(v5, v2)
        elseif #v5 > 0 then
            v1 = v5[#v5]
            v1.name = "TABLE_HEADER"
        end

        v4 = v4 + 1
    end

    return v4,
        {
            name = "TABLE",
            children = v5,
            offset = a1[a2].offset,
            type = getNodeType("TABLE", a3),
        }
end

function u31.buildTableCells(a1, a2) -- Line: 207; upvalues: getNodeType (val), u31 (val), insert (val)
    local offset, text, v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = true
    local v6 = a1.children[1]
    local v7 = #a1.children
    local v8, v9 = a1, a2

    for i = 1, v7 do
        v2 = v8.children[i]

        if v2.name ~= "TABLE_DIVIDER" then
            insert(v4, v2)
        else
            v1 = {name = "TABLE_CELL", children = v4}
            offset = if not v4[1] then v8.offset else v4[1].offset
            v1.offset = offset
            v1.type = getNodeType("TABLE_CELL", v9)
            v1.children = u31.postProcessTree(v1, v9)

            insert(v3, v1)

            text = v6.text and v6.text:match("^[ \t-=]+$") ~= nil
            v5 = v5 and text or false
            v4 = {}
        end
    end

    if v5 then
        return nil
    end

    return v3
end

function u31.mergeTextNodes(a1, a2, a3)
    -- Line: 240
    -- upvalues: PLAIN_TEXT (val), getNodeType (val)
    -- types: a1: table, a2: number
    local v1
    local v2 = ""
    local v3 = 0
    local v4 = #a1

    for i = a2, v4 do
        v1 = a1[i]

        if not PLAIN_TEXT[v1.name] then
            break
        end

        v2 = v2 .. v1.text
        v3 = v3 + 1
    end

    v2 = v2:gsub("^\n*(.-)\n*$", "%1")

    return v3,
        {
            name = "TEXT",
            text = v2,
            children = {},
            offset = a1[a2].offset,
            type = getNodeType("TEXT", a3),
        }
end

return u31.postProcessTree