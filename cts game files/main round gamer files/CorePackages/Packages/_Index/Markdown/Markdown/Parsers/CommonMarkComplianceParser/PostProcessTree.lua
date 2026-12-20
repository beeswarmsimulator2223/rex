-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.CommonMarkComplianceParser.PostProcessTree
-- Decompile time: 31.69 ms

local makeContentInline
local Markdown = script:FindFirstAncestor("Markdown")

require(Markdown.Types)

local Flags = require(Markdown.Parent.MarkdownCore).Flags
local NodeType = require(Markdown.Enums.NodeType)
local TableAlignment = require(Markdown.Enums.TableAlignment)
local insert = table.insert
local Constants = require(script.Parent.Parent.Constants)
local CONTAINERS = Constants.CONTAINERS
local INLINE_TEXT = Constants.INLINE_TEXT
local PLAIN_TEXT = Constants.PLAIN_TEXT
local STYLED_TEXT = Constants.STYLED_TEXT
local getNodeType = require(script.Parent.Parent.getNodeType)
local isNodeBlock = require(script.Parent.Parent.isNodeBlock)
local u44 = {}

local function trimLeadingWhitespace(a1, a2) -- Line: 29; upvalues: insert (val); types: a1: table, a2: boolean
    local v1
    local v2 = {}
    local v3 = a2
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if not v3 or j.name ~= "TEXT" or not j.text then
            v1 = false

            if j.name == "BREAK" then
                v1 = false

                if j.text ~= nil then
                    v1 = string.sub(j.text, -1) == "\n"
                end
            end

            v3 = v1
            insert(v2, j)
        else
            j.text = j.text:gsub("^[ \t]+", "")

            if #j.text ~= 0 then
                v1 = false

                if j.name == "BREAK" then
                    v1 = false

                    if j.text ~= nil then
                        v1 = string.sub(j.text, -1) == "\n"
                    end
                end

                v3 = v1
                insert(v2, j)
            end
        end
    end

    return v2
end

function makeContentInline(a1, a2) -- Line: 45; upvalues: NodeType (val), getNodeType (val), makeContentInline (val)
    if a1.name == "TAG" then
        a1.type = NodeType.InlineSpan
    elseif a1.name == "DIVIDER" then
        a1.name = "BREAK"
        a1.type = getNodeType("BREAK", a2)
    end

    for i, j in a1.children do
        makeContentInline(j, a2)
    end
end

function u44.postProcessTree(a1, a2)
    -- Line: 59
    -- upvalues: Flags (val), NodeType (val), CONTAINERS (val), makeContentInline (val), INLINE_TEXT (val), u44 (val)
    -- upvalues: insert (val), PLAIN_TEXT (val), isNodeBlock (val), trimLeadingWhitespace (val)
    local text, v1, v2, v3
    local v4 = {}
    local v5 = 1
    local children = a1.children
    local FFlagMarkdownTagFallbacks = false

    if a1.name == "TAG" then
        FFlagMarkdownTagFallbacks = a2.inlineTags[a1.text]
            or Flags.FFlagMarkdownTagFallbacks and a1.type == NodeType.InlineSpan
    end

    local v6 = CONTAINERS[a1.name] and not FFlagMarkdownTagFallbacks
    local FFlagMarkdownTagFallbacks_2 = Flags.FFlagMarkdownTagFallbacks

    if FFlagMarkdownTagFallbacks_2 then
        FFlagMarkdownTagFallbacks_2 = true

        if a1.type ~= NodeType.TextBlock then
            FFlagMarkdownTagFallbacks_2 = a1.type == NodeType.InlineSpan
        end
    end

    local v7, v8 = a2, a1

    while v5 <= #children do
        v3 = children[v5]

        if FFlagMarkdownTagFallbacks_2 and v3.name == "TAG" then
            makeContentInline(v3, v7)
        end

        text = false

        if v3.name == "TAG" then
            text = v3.text and v7.inlineTags[v3.text]
        end

        if not INLINE_TEXT[v3.name] and not text then
            if PLAIN_TEXT[v3.name] then
                v1, v2 = u44.mergeTextNodes(children, v5, nil, v7)
                assert(v1 > 0, "Did not find a text node when expected")

                if v2.text and #v2.text > 0 then
                    insert(v4, v2)
                end

                v5 = v5 + v1
            elseif v3.name == "LIST_ITEM" then
                v1, v2 = u44.buildList(children, v5, v7)
                insert(v4, v2)
                assert(v1 > 0, "Did not find a list node when expected")

                v5 = v5 + v1
            elseif v3.name == "TABLE_ROW" then
                v1, v2 = u44.buildTable(children, v5, v7)
                insert(v4, v2)
                assert(v1 > 0, "Did not find a table row node when expected")

                v5 = v5 + v1
            elseif v3.name == "QUOTE" then
                v1, v2 = u44.buildQuote(children, v5, v7)
                insert(v4, v2)
                assert(v1 > 0, "Did not find a quote node when expected")

                v5 = v5 + v1
            else
                if v3.name ~= "LINE_BREAK" then
                    v3.children = u44.postProcessTree(v3, v7)
                    insert(v4, v3)
                end

                v5 = v5 + 1
            end
        elseif v6 then
            v1, v2 = u44.buildParagraph(children, v5, v7)
            assert(v1 > 0, "Did not find an inline node when expected")

            if #v2.children > 0 then
                insert(v4, v2)
            end

            v5 = v5 + v1
        elseif PLAIN_TEXT[v3.name] then
            v1, v2 = u44.mergeTextNodes(children, v5, nil, v7)
            assert(v1 > 0, "Did not find a text node when expected")

            if v2.text and #v2.text > 0 then
                insert(v4, v2)
            end

            v5 = v5 + v1
        elseif v3.name == "LIST_ITEM" then
            v1, v2 = u44.buildList(children, v5, v7)
            insert(v4, v2)
            assert(v1 > 0, "Did not find a list node when expected")

            v5 = v5 + v1
        elseif v3.name == "TABLE_ROW" then
            v1, v2 = u44.buildTable(children, v5, v7)
            insert(v4, v2)
            assert(v1 > 0, "Did not find a table row node when expected")

            v5 = v5 + v1
        elseif v3.name == "QUOTE" then
            v1, v2 = u44.buildQuote(children, v5, v7)
            insert(v4, v2)
            assert(v1 > 0, "Did not find a quote node when expected")

            v5 = v5 + v1
        else
            if v3.name ~= "LINE_BREAK" then
                v3.children = u44.postProcessTree(v3, v7)
                insert(v4, v3)
            end

            v5 = v5 + 1
        end
    end

    if isNodeBlock(v8) then
        v4 = trimLeadingWhitespace(v4, false)
        v3 = v4[1]

        if v3 and v3.text then
            v3.text = v3.text:gsub("^%s+", "")
        end

        local v9 = v4[#v4]

        if v9 and v9.text then
            v9.text = v9.text:gsub("%s+$", "")
        end
    end

    return v4
end

function u44.buildParagraph(a1, a2, a3, a4)
    -- Line: 143
    -- upvalues: INLINE_TEXT (val), PLAIN_TEXT (val), u44 (val), insert (val), trimLeadingWhitespace (val), Flags (val)
    -- upvalues: makeContentInline (val), getNodeType (val)
    -- types: a1: table, a2: number, a4: boolean?
    local text, v1, v2, v3, v4
    local v5 = {}
    local v6 = 0
    local v7 = a2
    local v8, v9, v10, v11 = a1, a3, a4, a2

    while v7 <= #v8 do
        v3 = v8[v7]
        text = false

        if v3.name == "TAG" then
            text = v3.text and v9.inlineTags[v3.text]
        end

        v4 = INLINE_TEXT[v3.name] or text

        if PLAIN_TEXT[v3.name] then
            v1, v2 = u44.mergeTextNodes(v8, v7, v10, v9)

            if v2.text and #v2.text > 0 then
                insert(v5, v2)
            end

            assert(v1 > 0, "Did not find a rich text node when expected")

            v6 = v6 + v1
            v7 = v7 + v1
        else
            if v3.name ~= "STYLED_TEXT" then
                if not v4 then
                    break
                end

                if Flags.FFlagMarkdownTagFallbacks and v3.name == "TAG" then
                    makeContentInline(v3, v9)
                end
            else
                _, v2 = u44.buildParagraph(v3.children, 1, v9, true)

                if not v3.attributes or v3.attributes.style ~= "INLINE_CODE" then
                    v3.children = trimLeadingWhitespace(v2.children, false)
                else
                    v3.children = u44.applyCodeSpanRules(v2.children)
                end
            end

            insert(v5, v3)

            v6 = v6 + 1
            v7 = v7 + 1
        end
    end

    if not v10 then
        v3 = v8[v11 - 1]
        v5 = trimLeadingWhitespace(v5, not (v3 and v3.name == "TAG"))
    end

    return v6,
        {
            name = "PARAGRAPH",
            children = v5,
            offset = v8[v11].offset,
            type = getNodeType("PARAGRAPH", v9),
        }
end

function u44.outputRichText(a1, a2) -- Line: 206; upvalues: STYLED_TEXT (val), u44 (val)
    local v1 = if not a1.attributes then nil else STYLED_TEXT[a1.attributes.style]

    if v1 then
        local v2, v3 = u44.mergeTextNodes(a1.children, 1, nil, a2)
        assert(v2 == #a1.children, (("Found non-inline content inside inline element at %*"):format(a1.offset)))

        return (("<%*>%*</%*>"):format(v1, v3.text, v1))
    end

    if a1.text then
        return a1.text
    end

    assert(false, (("No text for node at %*"):format(a1.offset)))
end

function u44.buildList(a1, a2, a3)
    -- Line: 220
    -- upvalues: u44 (val), insert (val), getNodeType (val)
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

            v3, v1 = u44.buildList(v7, v6, v8)
            insert(v5, v1)
            assert(v3 > 0, "Did not find a list node when expected")

            v6 = v6 + v3
            v4 = v4 + v3
        else
            v2.children = u44.postProcessTree(v2, v8)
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

local function isEmptyQuoteLine(a1) -- Line: 260; types: a1: table
    for i, j in a1 do
        if j.name ~= "TEXT" then
            return false
        end

        if j.text and #j.text > 0 then
            return false
        end
    end

    return true
end

function u44.buildQuote(a1, a2, a3)
    -- Line: 272
    -- upvalues: u44 (val), insert (val), isEmptyQuoteLine (val), getNodeType (val)
    -- types: a1: table, a2: number
    local v1, v2, v3, v4, v5, v6
    local v7 = 0
    local v8 = {}
    local v9 = a2

    while v9 <= #a1 do
        if a1[v9].name ~= "QUOTE" then
            break
        end

        v6 = a1[v9]
        insert(
            v8,
            {node = v6, children = u44.postProcessTree(v6, a3)}
        )

        v7 = v7 + 1
        v9 = v9 + 1
    end

    v6 = 1
    local v10 = #v8

    while v6 <= v10 do
        if not isEmptyQuoteLine(v8[v6].children) then
            break
        end

        v6 = v6 + 1
    end

    while v6 <= v10 do
        if not isEmptyQuoteLine(v8[v10].children) then
            break
        end

        v10 = v10 - 1
    end

    local v11 = {}

    for i = v6, v10 do
        v3 = v8[i]

        if v6 < i then
            insert(
                v11,
                {
                    name = "BREAK",
                    children = {},
                    offset = v3.node.offset,
                    type = getNodeType("BREAK", a3),
                }
            )
        end

        v4 = nil
        v5 = nil

        for j, k in v3.children, v4, v5 do
            if k.name ~= "TEXT" or k.text ~= "" then
                insert(v11, k)
            end
        end
    end

    local v12 = v1[v2]
    v12.children = v11

    return v7, v12
end

local function buildTableCellsLegacy(a1, a2) -- Line: 318; upvalues: getNodeType (val), u44 (val), insert (val)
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
            v1.children = u44.postProcessTree(v1, v9)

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

local function buildTableLegacy(a1, a2, a3)
    -- Line: 350
    -- upvalues: buildTableCellsLegacy (val), insert (val), getNodeType (val)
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

        v3 = buildTableCellsLegacy(v2, a3)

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

local function getDelimiterAlignment(a1) -- Line: 379; upvalues: TableAlignment (val)
    local v1 = ""

    for i, j in a1.children do
        v1 = v1 .. (j.text or "")
    end

    local v2 = string.match(v1, "^%s*(.-)%s*$") or ""
    local v3 = string.sub(v2, 1, 1) == ":"
    local v4 = string.sub(v2, -1) == ":"

    if v3 and v4 then
        return TableAlignment.Center
    end

    if v4 then
        return TableAlignment.Right
    end

    if v3 then
        return TableAlignment.Left
    end

    return nil
end

function u44.buildTable(a1, a2, a3)
    -- Line: 400
    -- upvalues: Flags (val), buildTableLegacy (val), u44 (val), getDelimiterAlignment (val), insert (val)
    -- upvalues: getNodeType (val)
    -- types: a1: table, a2: number
    local v1, v2, v3, v4

    if not Flags.FFlagMarkdownTables then
        return buildTableLegacy(a1, a2, a3)
    end

    local v5 = 0
    local v6 = {}
    local v7 = {}
    local v8 = #a1

    for i = a2, v8 do
        v4 = a1[i]

        if v4.name ~= "TABLE_ROW" then
            break
        end

        v1, v2 = u44.buildTableCells(v4, a3)
        v3 = v5 == 1

        if not v2 or not v3 then
            v4.children = v1
            insert(v6, v4)
        else
            v6[1].name = "TABLE_HEADER"

            for j, k in v1 do
                v7[j] = (getDelimiterAlignment(k))
            end
        end

        v5 = v5 + 1
    end

    if v6[1] then
        local v9, v10
        v8 = #v6[1].children
        local v11 = nil
        v4 = nil

        for n, m in v6, v11, v4 do
            for i5 = #m.children + 1, v8 do
                insert(
                    m.children,
                    u44.buildTableCell(
                        {},
                        m,
                        a3
                    )
                )
            end

            v9 = v8 + 1
            v3 = #m.children

            for i6 = v9, v3 do
                table.remove(m.children)
            end

            for i7, i8 in m.children do
                v10 = v7[i7]

                if v10 then
                    i8.attributes = {alignment = v10}
                end
            end
        end
    end

    return v5,
        {
            name = "TABLE",
            children = v6,
            offset = a1[a2].offset,
            type = getNodeType("TABLE", a3),
        }
end

local function isDividerCell(a1) -- Line: 459
    local v1 = ""

    for i, j in a1.children do
        if j.name ~= "TEXT" then
            return false
        end

        v1 = v1 .. (j.text or "")
    end

    return v1:match("^%s*:?%-+:?%s*$") ~= nil
end

local function hasContent(a1) -- Line: 471; types: a1: table
    for i, j in a1 do
        if j.name ~= "TEXT" then
            return true
        end

        if j.text and j.text:find("%S") then
            return true
        end
    end

    return false
end

function u44.buildTableCell(a1, a2, a3) -- Line: 481; upvalues: getNodeType (val), u44 (val); types: a1: table
    local v1 = {name = "TABLE_CELL", children = a1}
    local offset = if not a1[1] then a2.offset else a1[1].offset
    v1.offset = offset
    v1.type = getNodeType("TABLE_CELL", a3)
    v1.children = u44.postProcessTree(v1, a3)

    return v1
end

function u44.buildTableCells(a1, a2)
    -- Line: 494
    -- upvalues: u44 (val), insert (val), isDividerCell (val), hasContent (val)
    local v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = true
    local v6 = #a1.children

    for i = 1, v6 do
        v1 = a1.children[i]

        if v1.name ~= "TABLE_DIVIDER" then
            insert(v4, v1)
        else
            v2 = u44.buildTableCell(v4, a1, a2)
            insert(v3, v2)

            v5 = v5 and isDividerCell(v2)
            v4 = {}
        end
    end

    if hasContent(v4) then
        v6 = u44.buildTableCell(v4, a1, a2)
        insert(v3, v6)

        v5 = v5 and isDividerCell(v6)
    end

    return v3, v5 and #v3 > 0
end

function u44.mergeTextNodes(a1, a2, a3, a4)
    -- Line: 521
    -- upvalues: PLAIN_TEXT (val), getNodeType (val)
    -- types: a1: table, a2: number, a3: boolean?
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

    if not a3 then
        v2 = v2:gsub("^\n*(.-)\n*$", "%1")
    end

    return v3,
        {
            name = "TEXT",
            text = v2,
            children = {},
            offset = a1[a2].offset,
            type = getNodeType("TEXT", a4),
        }
end

function u44.applyCodeSpanRules(a1) -- Line: 552; types: a1: table
    local v1 = nil
    local v2 = nil
    local v3 = false
    local v4 = a1
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in v4, v5, v6 do
        if j.text and #j.text > 0 then
            if v1 == nil then
                v1 = j
            end

            v2 = j

            if j.text:find("[^\n ]") then
                v3 = true
            end
        end
    end

    if v1 ~= nil and v2 ~= nil then
        v4 = (v1.text or ""):gsub("\n", " ")
        v5 = (v2.text or ""):gsub("\n", " ")

        if v4:sub(1, 1) == " " and v5:sub(-1, -1) == " " and v3 then
            if v1 ~= v2 then
                v4 = v4:sub(2)
                v5 = v5:sub(1, -2)
            else
                v4 = v4:sub(2, -2)
                v5 = v4
            end
        end

        v1.text = v4
        v2.text = v5

        return v7
    end

    return v7
end

return u44.postProcessTree