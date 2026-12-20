-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.CommonMarkComplianceParser.BuildTree
-- Decompile time: 33.28 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

local Constants = require(script.Parent.Parent.Constants)
local LISTS = Constants.LISTS
local STYLED_TEXT = Constants.STYLED_TEXT
local DIVIDERS = Constants.DIVIDERS
local NodeType = require(Markdown.Enums.NodeType)
local getNodeType = require(script.Parent.Parent.getNodeType)
local isNodeBlock = require(script.Parent.Parent.isNodeBlock)
local Flags = (require(Markdown.Parent.MarkdownCore)).Flags
local insert = table.insert
local u39 = {
    area = true,
    base = true,
    br = true,
    col = true,
    embed = true,
    hr = true,
    img = true,
    input = true,
    link = true,
    meta = true,
    source = true,
    track = true,
    wbr = true,
}
local u40 = {Button = true}
local u41 = {}

local function createTextNode(a1, a2) -- Line: 45; upvalues: getNodeType (val)
    return {
        name = "TEXT",
        text = a1.text,
        children = {},
        offset = a1.offset,
        type = getNodeType("TEXT", a2),
    }
end

local function createHorizontalRuleNode(a1, a2, a3) -- Line: 56; upvalues: NodeType (val), getNodeType (val)
    local v1
    local v2 = true

    if a2.type ~= NodeType.Root then
        v2 = false

        if a2.type == NodeType.Block then
            v2 = a2.name ~= "TABLE_ROW"
        end
    end

    return {
        name = if not v2 then "BREAK" else "DIVIDER",
        children = {},
        offset = a1.offset,
        type = getNodeType(v1, a3),
    }
end

local function isLineStartAfter(a1, a2) -- Line: 69; types: a2: boolean
    if a1.isBlock then
        return true
    end

    if a1.name ~= "TEXT" then
        return false
    end

    local v1 = string.match(a1.text, "\n([^\n]*)$")

    if v1 then
        return string.find(v1, "^[ \t]*$") ~= nil
    end

    return a2 and string.find(a1.text, "^[ \t]*$") ~= nil
end

local function isWellFormedOpenTag(a1) -- Line: 85; types: a1: string
    local v1
    local v2 = string.match(a1, "^<%a[%w%-]*(.-)>$")

    while v2 do
        if not string.find(v2, "%S") then
            break
        end

        v1 = string.match(v2, "^%s+[%a_:][%w_%.:%-]*(.*)$")

        if not v1 then
            return false
        end

        v2 = string.match(v1, "^%s*=%s*\"[^\"]*\"(.*)$")
            or string.match(v1, "^%s*=%s*'[^']*'(.*)$")
                or string.match(v1, "^%s*=%s*[^%s\"'=<>`]+(.*)$") or v1
    end

    return v2 ~= nil
end

local function mayCloseLaterInStream(a1, a2, a3)
    -- Line: 104
    -- upvalues: u40 (val), isWellFormedOpenTag (val)
    -- types: a2: boolean
    local v1 = a1.capture[1]
    return not u40[v1]
        and (if a3.inlineTags[v1] == true then
            isWellFormedOpenTag(a1.text)
        else
            a2 and isWellFormedOpenTag(a1.text))
end

local function findUnpairedTags(a1, a2)
    -- Line: 113
    -- upvalues: isLineStartAfter (val), u39 (val), insert (val), u40 (val), isWellFormedOpenTag (val)
    -- types: a1: table
    local startsLine, token, v1, v2, v3, v4, v5, v6
    local u232 = {}
    local u211 = {}
    local v7 = true
    local v8 = false
    local v9 = 1

    local function closeOpenTagsFrom(a1) -- Line: 120; upvalues: u211 (val), u232 (val); types: a1: number
        for i = #u211, a1, -1 do
            u232[u211[i].token] = true
            u211[i] = nil
        end
    end

    local v10 = nil
    local v11 = nil
    local v12 = a2

    for i, j in a1, v10, v11 do
        v1 = v7
        v7 = isLineStartAfter(j, v7)

        if j.isBlock then
            if v8 then
                for n = #u211, v9, -1 do
                    u232[u211[n].token] = true
                    u211[n] = nil
                end
            end

            for m, i5 in u211 do
                if v12.inlineTags[i5.tag] then
                    v6 = m

                    for i6 = #u211, v6, -1 do
                        u232[u211[i6].token] = true
                        u211[i6] = nil
                    end

                    break
                end
            end

            v9 = if not (j.name == "TABLE_ROW") then 1 else #u211 + 1
        elseif v8 and j.name == "TABLE_DIVIDER" then
            for k = #u211, v9, -1 do
                u232[u211[k].token] = true
                u211[k] = nil
            end
        end

        if j.capture then
            v2 = j.capture[1]

            if j.name ~= "OPEN" then
                if j.name == "CLOSE" then
                    v3 = nil

                    for i7 = #u211, v9, -1 do
                        if u211[i7].tag == v2 then
                            v3 = i7
                            break
                        end
                    end

                    if not v3 then
                        u232[j] = true
                    else
                        v5 = v3 + 1

                        for i8 = #u211, v5, -1 do
                            u232[u211[i8].token] = true
                            u211[i8] = nil
                        end

                        u211[v3] = nil
                    end
                end
            elseif not u39[v2] then
                insert(
                    u211,
                    {token = j, tag = v2, startsLine = v1}
                )
            elseif j.name == "CLOSE" then
                v3 = nil

                for i9 = #u211, v9, -1 do
                    if u211[i9].tag == v2 then
                        v3 = i9
                        break
                    end
                end

                if not v3 then
                    u232[j] = true
                else
                    v5 = v3 + 1

                    for i10 = #u211, v5, -1 do
                        u232[u211[i10].token] = true
                        u211[i10] = nil
                    end

                    u211[v3] = nil
                end
            end
        end
    end

    v10 = nil
    v11 = nil

    for i11, i12 in u211, v10, v11 do
        if not v12.isStreaming then
            u232[i12.token] = true
        else
            token = i12.token
            startsLine = i12.startsLine
            v4 = token.capture[1]

            if u40[v4]
                or not (if v12.inlineTags[v4] == true then
                    isWellFormedOpenTag(token.text)
                else
                    startsLine and isWellFormedOpenTag(token.text)) then
                u232[i12.token] = true
            end
        end
    end

    return u232
end

function u41.buildTree(a1, a2)
    -- Line: 188
    -- upvalues: Flags (val), findUnpairedTags (val), NodeType (val), getNodeType (val), insert (val), u41 (val)
    -- upvalues: u40 (val), STYLED_TEXT (val), createTextNode (val), LISTS (val), isNodeBlock (val), DIVIDERS (val)
    -- upvalues: createHorizontalRuleNode (val), u39 (val)
    -- types: a1: table
    local InlineSpan, InlineSpan_2, InlineSpan_3, children_2, children_3, children_7, children_9, v1, v2, v3, v4, v5,
        v6, v7, v8, v9, v10, v11, v12, v13
    local u19
    local dispatch = 0

    while true do
        if dispatch < 54 then
            if dispatch < 27 then
                if dispatch < 13 then
                    if dispatch < 6 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                dispatch = if not Flags.FFlagMarkdownTagFallbacks then 2 else 1
                            else
                                v7 = if dispatch < 2 then findUnpairedTags(a1, a2) else {}
                                dispatch = 3
                            end
                        elseif dispatch < 4 then
                            v8 = {name = "ROOT", offset = 1, children = {}, type = NodeType.Root}
                            v9 = {v8}
                            v10 = 1
                            v1, v2 = a1, a2
                            dispatch = 4
                        elseif dispatch < 5 then
                            dispatch = if not (v10 <= #v1) then 107 else 5
                        else
                            u19 = v1[v10]
                            v11 = v9[#v9]
                            dispatch = if u19.name ~= "CODE_BLOCK" then 8 else 6
                        end
                    elseif dispatch < 9 then
                        if dispatch < 7 then
                            dispatch = if not u19.capture then 8 else 7
                        elseif dispatch < 8 then
                            insert(
                                v11.children,
                                {
                                    name = "CODE_BLOCK",
                                    text = string.gsub(u19.capture[2], "^%s*(.-)%s*$", "%1"),
                                    children = {},
                                    attributes = {language = u19.capture[1]},
                                    offset = u19.offset,
                                    type = getNodeType("CODE_BLOCK", v2),
                                }
                            )

                            dispatch = 105
                        else
                            dispatch = if u19.name ~= "EMPHASIS_START" then 10 else 9
                        end
                    elseif dispatch < 11 then
                        if dispatch < 10 then
                            insert(
                                v9,
                                {
                                    name = "STYLED_TEXT",
                                    attributes = {style = u19.text},
                                    children = {},
                                    offset = u19.offset,
                                    type = getNodeType("STYLED_TEXT", v2),
                                }
                            )

                            dispatch = 105
                        else
                            dispatch = if u19.name ~= "EMPHASIS_END" then 12 else 11
                        end
                    elseif dispatch < 12 then
                        u41.closeNode(
                            v9,
                            function(a1) -- Line: 233
                                return a1.name == "STYLED_TEXT"
                            end
                        )

                        dispatch = 105
                    else
                        dispatch = if not Flags.FFlagMarkdownTagFallbacks then 21 else 13
                    end
                elseif dispatch < 20 then
                    if dispatch < 16 then
                        dispatch = if dispatch < 14 then
                            if not v7[u19] then 21 else 14
                        else
                            if dispatch < 15 then
                                if u19.name ~= "OPEN" then 21 else 15
                            else
                                if not u19.capture then 21 else 16
                    elseif dispatch < 18 then
                        if dispatch < 17 then
                            dispatch = if not u40[u19.capture[1]] then 21 else 17
                        else
                            v12 = u19.capture[2]
                            children_2 = v11.children
                            v4 = {name = "TAG", text = u19.capture[1]}
                            dispatch = if not v12 then 19 else 18
                        end
                    else
                        v5 = if dispatch < 19 then u41.parseXmlAttributes(v12) else {}
                        dispatch = 20
                    end
                elseif dispatch < 23 then
                    if dispatch < 21 then
                        v4.attributes = v5
                        v4.children = {}
                        v4.offset = u19.offset
                        v4.type = NodeType.Block

                        insert(children_2, v4)

                        dispatch = 105
                    else
                        dispatch = if dispatch < 22 then
                            if STYLED_TEXT[u19.name] then 24 else 22
                        else
                            if not Flags.FFlagMarkdownTagFallbacks then 25 else 23
                    end
                elseif not (dispatch < 25) then
                    dispatch = if dispatch < 26 then
                        if not LISTS[u19.name] then 28 else 26
                    else
                        if not u19.capture then 28 else 27
                elseif dispatch < 24 then
                    dispatch = if not v7[u19] then 25 else 24
                else
                    insert(v11.children, (createTextNode(u19, v2)))

                    dispatch = 105
                end
            elseif dispatch < 40 then
                if dispatch < 33 then
                    if dispatch < 30 then
                        if dispatch < 28 then
                            u41.closeNode(
                                v9,
                                function(a1) -- Line: 258; upvalues: isNodeBlock (upval)
                                    return isNodeBlock(a1)
                                end
                            )

                            insert(
                                v9,
                                {
                                    name = "LIST_ITEM",
                                    children = {},
                                    attributes = {
                                        depth = #u19.capture[1],
                                        prefix = u19.capture[2],
                                    },
                                    offset = u19.offset,
                                    type = getNodeType("LIST_ITEM", v2),
                                }
                            )

                            dispatch = 105
                        else
                            dispatch = if dispatch < 29 then
                                if u19.name ~= "HEADING" then 32 else 29
                            else
                                if u19.isBlock then 32 else 30
                        end
                    elseif dispatch < 31 then
                        dispatch = if u41.closeNode(
                            v9,
                            function(a1) -- Line: 274
                                return a1.name == "HEADING"
                            end
                        ) then
                            105
                        else
                            31
                    elseif dispatch < 32 then
                        insert(v11.children, (createTextNode(u19, v2)))

                        dispatch = 105
                    else
                        dispatch = if not u19.isBlock then 40 else 33
                    end
                elseif dispatch < 36 then
                    if dispatch < 34 then
                        u41.closeNode(
                            v9,
                            function(a1) -- Line: 283; upvalues: isNodeBlock (upval)
                                return isNodeBlock(a1)
                            end
                        )

                        dispatch = if not DIVIDERS[u19.name] then 35 else 34
                    else
                        children_3 = if dispatch < 35 then v9[#v9].children else v9
                        dispatch = 36
                    end
                elseif dispatch < 38 then
                    if dispatch < 37 then
                        v13 = {}
                        v3 = {}
                        dispatch = if u19.name ~= "HEADING" then 39 else 37
                    else
                        dispatch = if not u19.capture then 39 else 38
                    end
                elseif dispatch < 39 then
                    v13.depth = #u19.capture[1]
                    dispatch = 39
                else
                    insert(
                        children_3,
                        {
                            name = u19.name,
                            children = v3,
                            attributes = v13,
                            offset = u19.offset,
                            type = getNodeType(u19.name, v2),
                        }
                    )

                    dispatch = 105
                end
            elseif dispatch < 47 then
                if dispatch < 43 then
                    if dispatch < 41 then
                        dispatch = if u19.name ~= "ESCAPE" then 43 else 41
                    elseif dispatch < 42 then
                        dispatch = if not u19.capture then 43 else 42
                    else
                        insert(
                            v11.children,
                            {
                                name = "TEXT",
                                text = u19.capture[1],
                                offset = u19.offset,
                                children = {},
                                type = getNodeType("TEXT", v2),
                            }
                        )

                        dispatch = 105
                    end
                elseif dispatch < 45 then
                    dispatch = if dispatch < 44 then
                        if u19.name ~= "LINK_START" then 46 else 44
                    else
                        if not u19.capture then 46 else 45
                elseif dispatch < 46 then
                    insert(
                        v9,
                        {
                            name = "LINK",
                            text = u19.capture[1],
                            attributes = {url = u19.capture[2], title = u19.capture[3]},
                            children = {},
                            offset = u19.offset,
                            type = getNodeType("LINK", v2),
                        }
                    )

                    dispatch = 105
                else
                    dispatch = if u19.name ~= "LINK_END" then 48 else 47
                end
            elseif dispatch < 50 then
                if dispatch < 48 then
                    u41.closeNode(
                        v9,
                        function(a1) -- Line: 326
                            return a1.name == "LINK"
                        end
                    )

                    dispatch = 105
                else
                    dispatch = if dispatch < 49 then
                        if u19.name ~= "IMAGE" then 51 else 49
                    else
                        if not u19.capture then 51 else 50
                end
            elseif dispatch < 52 then
                if dispatch < 51 then
                    insert(
                        v11.children,
                        {
                            name = u19.name,
                            text = u19.capture[1],
                            attributes = {url = u19.capture[2], title = u19.capture[3]},
                            offset = u19.offset,
                            children = {},
                            type = getNodeType("IMAGE", v2),
                        }
                    )

                    dispatch = 105
                else
                    dispatch = if u19.name ~= "OPEN_CLOSE" then 66 else 52
                end
            elseif dispatch < 53 then
                dispatch = if not u19.capture then 66 else 53
            else
                v12 = u19.capture[1]
                v13 = u19.capture[2]
                dispatch = if not u19.capture then 56 else 54
            end
        elseif dispatch < 81 then
            if dispatch < 67 then
                if dispatch < 60 then
                    if dispatch < 57 then
                        if dispatch < 55 then
                            dispatch = if v12 ~= "br" then 56 else 55
                        elseif dispatch < 56 then
                            insert(
                                v11.children,
                                {
                                    name = "BREAK",
                                    children = {},
                                    offset = u19.offset,
                                    type = getNodeType("BREAK", v2),
                                }
                            )

                            dispatch = 105
                        else
                            dispatch = if not Flags.FFlagMarkdownTagFallbacks then 59 else 57
                        end
                    elseif dispatch < 58 then
                        dispatch = if v12 ~= "hr" then 59 else 58
                    elseif dispatch < 59 then
                        insert(v11.children, (createHorizontalRuleNode(u19, v11, v2)))

                        dispatch = 105
                    else
                        children_7 = v11.children
                        v5 = {name = "TAG", text = v12}
                        dispatch = if not v13 then 61 else 60
                    end
                elseif dispatch < 63 then
                    if dispatch < 61 then
                        v6 = u41.parseXmlAttributes(v13)
                        dispatch = 62
                    elseif dispatch < 62 then
                        v6 = {}
                        dispatch = 62
                    else
                        v5.attributes = v6
                        v5.children = {}
                        v5.offset = u19.offset
                        dispatch = if not v2.inlineTags[v12] then 64 else 63
                    end
                elseif dispatch < 65 then
                    InlineSpan = if dispatch < 64 then NodeType.InlineSpan else NodeType.Block
                    dispatch = 65
                elseif dispatch < 66 then
                    v5.type = InlineSpan
                    insert(children_7, v5)

                    dispatch = 105
                else
                    dispatch = if u19.name ~= "OPEN" then 90 else 67
                end
            elseif dispatch < 74 then
                if dispatch < 70 then
                    if dispatch < 68 then
                        dispatch = if not u19.capture then 90 else 68
                    elseif dispatch < 69 then
                        v12 = u19.capture[1]
                        v13 = u19.capture[2]
                        dispatch = if not u19.capture then 71 else 69
                    else
                        dispatch = if v12 ~= "br" then 71 else 70
                    end
                elseif dispatch < 72 then
                    if dispatch < 71 then
                        insert(
                            v11.children,
                            {
                                name = "BREAK",
                                children = {},
                                offset = u19.offset,
                                type = getNodeType("BREAK", v2),
                            }
                        )

                        dispatch = 105
                    else
                        dispatch = if not Flags.FFlagMarkdownTagFallbacks then 74 else 72
                    end
                elseif dispatch < 73 then
                    dispatch = if v12 ~= "hr" then 74 else 73
                else
                    insert(v11.children, (createHorizontalRuleNode(u19, v11, v2)))

                    dispatch = 105
                end
            elseif dispatch < 77 then
                if dispatch < 75 then
                    dispatch = if not Flags.FFlagMarkdownTagFallbacks then 83 else 75
                elseif dispatch < 76 then
                    dispatch = if not u39[v12] then 83 else 76
                else
                    children_9 = v11.children
                    v5 = {name = "TAG", text = v12}
                    dispatch = if not v13 then 78 else 77
                end
            elseif dispatch < 79 then
                v6 = if dispatch < 78 then u41.parseXmlAttributes(v13) else {}
                dispatch = 79
            elseif dispatch < 80 then
                v5.attributes = v6
                v5.children = {}
                v5.offset = u19.offset
                dispatch = if not v2.inlineTags[v12] then 81 else 80
            else
                InlineSpan_2 = NodeType.InlineSpan
                dispatch = 82
            end
        elseif dispatch < 94 then
            if dispatch < 87 then
                if dispatch < 84 then
                    if dispatch < 82 then
                        InlineSpan_2 = NodeType.Block
                        dispatch = 82
                    elseif dispatch < 83 then
                        v5.type = InlineSpan_2
                        insert(children_9, v5)

                        dispatch = 105
                    else
                        v5 = {name = "TAG", text = v12}
                        dispatch = if not v13 then 85 else 84
                    end
                elseif dispatch < 85 then
                    v6 = u41.parseXmlAttributes(v13)
                    dispatch = 86
                elseif dispatch < 86 then
                    v6 = {}
                    dispatch = 86
                else
                    v5.attributes = v6
                    v5.children = {}
                    v5.offset = u19.offset
                    dispatch = if not v2.inlineTags[v12] then 88 else 87
                end
            elseif dispatch < 90 then
                if dispatch < 88 then
                    InlineSpan_3 = NodeType.InlineSpan
                    dispatch = 89
                elseif dispatch < 89 then
                    InlineSpan_3 = NodeType.Block
                    dispatch = 89
                else
                    v5.type = InlineSpan_3
                    insert(v9, v5)

                    dispatch = 105
                end
            elseif dispatch < 92 then
                dispatch = if dispatch < 91 then
                    if not Flags.FFlagMarkdownTagFallbacks then 95 else 91
                else
                    if u19.name ~= "CLOSE" then 95 else 92
            elseif dispatch < 93 then
                dispatch = if not u19.capture then 95 else 93
            else
                local u444 = u19.capture[1]
                dispatch = if u41.closeNode(
                    v9,
                    function(a1) -- Line: 398; upvalues: u444 (val)
                        local v1 = false

                        if a1.name == "TAG" then
                            v1 = a1.text == u444
                        end

                        return v1
                    end
                ) then
                    105
                else
                    94
            end
        elseif dispatch < 101 then
            if dispatch < 97 then
                if dispatch < 95 then
                    insert(v11.children, (createTextNode(u19, v2)))

                    dispatch = 105
                else
                    dispatch = if dispatch < 96 then
                        if u19.name ~= "CLOSE" then 98 else 96
                    else
                        if not u19.capture then 98 else 97
                end
            elseif dispatch < 99 then
                if dispatch < 98 then
                    local u464 = u19.capture[1]
                    assert(
                        u41.closeNode(
                            v9,
                            ((function(u19) -- upvalues: u464 (val)
                                return function(a1) -- Line: 407; upvalues: u464 (val), u19 (val)
                                    if a1.name ~= "TAG" then
                                        return false
                                    end

                                    assert(a1.text == u464, (("Found <%*> at %* when trying to close </%*> at %*"):format(a1.text, a1.offset, u464, u19.offset)))

                                    return true
                                end
                            end)(u19))
                        ),
                        (("No open tag exists trying to close </%*> at %*"):format(u464, u19.offset))
                    )

                    dispatch = 105
                else
                    dispatch = if v11.name ~= "HEADING" then 104 else 99
                end
            elseif dispatch < 100 then
                v12 = string.find(u19.text, "\n", 1, true)
                dispatch = if v12 then 101 else 100
            else
                insert(
                    v11.children,
                    {
                        name = u19.name,
                        text = u19.text,
                        children = {},
                        offset = u19.offset,
                        type = getNodeType(u19.name, v2),
                    }
                )

                v10 = v10 + 1
                dispatch = 106
            end
        elseif dispatch < 104 then
            if dispatch < 102 then
                v13 = string.sub(u19.text, 1, v12 - 1)
                v3 = string.sub(u19.text, v12 + 1)
                dispatch = if string.find(v3, "%S") ~= nil then 103 else 102
            elseif dispatch < 103 then
                insert(
                    v11.children,
                    {
                        name = u19.name,
                        text = u19.text,
                        children = {},
                        offset = u19.offset,
                        type = getNodeType(u19.name, v2),
                    }
                )

                v10 = v10 + 1
                dispatch = 106
            else
                insert(
                    v11.children,
                    {
                        name = u19.name,
                        text = v13,
                        children = {},
                        offset = u19.offset,
                        type = getNodeType(u19.name, v2),
                    }
                )

                u41.closeNode(
                    v9,
                    function(a1) -- Line: 458
                        return a1.name == "HEADING"
                    end
                )

                insert(
                    v9,
                    {
                        name = "PARAGRAPH",
                        children = {
                            {
                                name = "TEXT",
                                text = v3,
                                children = {},
                                offset = u19.offset + v12 + 1,
                                type = getNodeType("TEXT", v2),
                            },
                        },
                        offset = u19.offset,
                        type = getNodeType("PARAGRAPH", v2),
                    }
                )

                dispatch = 105
            end
        elseif not (dispatch < 106) then
            if not (dispatch < 107) then
                u41.closeNode(
                    v9,
                    function(a1) -- Line: 488; upvalues: isNodeBlock (upval)
                        return isNodeBlock(a1)
                    end
                )

                u41.closeNode(
                    v9,
                    function(a1) -- Line: 492
                        return a1.name == "ROOT"
                    end
                )

                return v8
            end

            dispatch = 4
        elseif dispatch < 105 then
            insert(
                v11.children,
                {
                    name = u19.name,
                    text = u19.text,
                    children = {},
                    offset = u19.offset,
                    type = getNodeType(u19.name, v2),
                }
            )

            dispatch = 105
        else
            v10 = v10 + 1
            dispatch = 106
        end
    end
end

function u41.closeNode(a1, a2) -- Line: 499; upvalues: u41 (val), insert (val); types: a1: table
    local v1 = u41.findLastNodeIndex(a1, a2)

    if not v1 then
        return nil
    end

    local v2 = a1[v1]
    local v3 = v1 + 1
    local v4 = #a1

    for i = v3, v4 do
        insert(v2.children, a1[i])
    end

    v3 = v1 + 1
    v4 = #a1

    for j = v3, v4 do
        table.remove(a1)
    end

    v4 = a1[v1 - 1]

    if v4 then
        table.remove(a1)
        insert(v4.children, v2)
    end

    return v2
end

function u41.findLastNodeIndex(a1, a2) -- Line: 526; types: a1: table
    local v1
    local v2, v3 = a1, a2

    for i = #a1, 1, -1 do
        v1 = v2[i]

        if if typeof(v3) ~= "string" then v3(v1) else v1.name == v3 then
            return i
        end
    end

    return nil
end

function u41.parseXmlAttributes(a1) -- Line: 538; types: a1: string
    local v1 = {}

    for i, j in (a1:gmatch("%s*([A-Za-z0-9_-]+)=\"([^\"]+)\"%s*")) do
        v1[i] = j
    end

    return v1
end

return u41.buildTree