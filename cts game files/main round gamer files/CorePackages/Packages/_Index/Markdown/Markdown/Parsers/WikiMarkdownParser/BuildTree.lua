-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.WikiMarkdownParser.BuildTree
-- Decompile time: 16.91 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

local Constants = require(script.Parent.Parent.Constants)
local LISTS = Constants.LISTS
local STYLED_TEXT = Constants.STYLED_TEXT
local DIVIDERS = Constants.DIVIDERS
local insert = table.insert
local NodeType = require(Markdown.Enums.NodeType)
local getNodeType = require(script.Parent.Parent.getNodeType)
local isNodeBlock = require(script.Parent.Parent.isNodeBlock)
local u34 = {}

function u34.buildTree(a1, a2)
    -- Line: 21
    -- upvalues: NodeType (val), getNodeType (val), insert (val), STYLED_TEXT (val), u34 (val), LISTS (val)
    -- upvalues: isNodeBlock (val), DIVIDERS (val)
    -- types: a1: table
    local InlineSpan, InlineSpan_2, children_3, children_5, children_8, offset, v1, v2, v3, v4, v5, v6, v7, v8, v9,
        v10, v11
    local u12
    local dispatch = 0

    while true do
        if dispatch < 31 then
            if dispatch < 15 then
                if dispatch < 7 then
                    if dispatch < 3 then
                        if dispatch < 1 then
                            v6 = {name = "ROOT", offset = 1, children = {}, type = NodeType.Root}
                            v7 = {v6}
                            v8 = 1
                            v1, v2 = a1, a2
                            dispatch = 1
                        elseif dispatch < 2 then
                            dispatch = if not (v8 <= #v1) then 62 else 2
                        else
                            u12 = v1[v8]
                            v9 = v7[#v7]
                            dispatch = if u12.name ~= "CODE_BLOCK" then 5 else 3
                        end
                    elseif not (dispatch < 5) then
                        dispatch = if dispatch < 6 then
                            if u12.name ~= "INLINE_CODE" then 8 else 6
                        else
                            if not u12.capture then 8 else 7
                    elseif dispatch < 4 then
                        dispatch = if not u12.capture then 5 else 4
                    else
                        insert(
                            v9.children,
                            {
                                name = "CODE_BLOCK",
                                text = string.gsub(u12.capture[2], "^%s*(.-)%s*$", "%1"),
                                children = {},
                                attributes = {language = u12.capture[1]},
                                offset = u12.offset,
                                type = getNodeType("CODE_BLOCK", v2),
                            }
                        )

                        dispatch = 61
                    end
                elseif dispatch < 11 then
                    if dispatch < 9 then
                        if dispatch < 8 then
                            insert(
                                v9.children,
                                {
                                    name = "STYLED_TEXT",
                                    attributes = {style = "INLINE_CODE"},
                                    children = {
                                        {
                                            name = "TEXT",
                                            text = u12.capture[1],
                                            children = {},
                                            offset = u12.offset,
                                            type = getNodeType("TEXT", v2),
                                        },
                                    },
                                    offset = u12.offset,
                                    type = getNodeType("STYLED_TEXT", v2),
                                }
                            )

                            dispatch = 61
                        else
                            dispatch = if not STYLED_TEXT[u12.name] then 11 else 9
                        end
                    elseif dispatch < 10 then
                        dispatch = if u34.closeNode(
                            v7,
                            ((function(u12)
                                return function(a1) -- Line: 70; upvalues: u12 (val)
                                    if a1.name == "STYLED_TEXT"
                                        and a1.attributes
                                        and a1.attributes.style then
                                        assert(a1.attributes.style == u12.name, (("Can't put %* at %* inside %* at %*"):format(u12.name, u12.offset, a1.attributes.style, a1.offset)))
                                        return true
                                    end

                                    return false
                                end
                            end)(u12))
                        ) then
                            61
                        else
                            10
                    else
                        insert(
                            v7,
                            {
                                name = "STYLED_TEXT",
                                attributes = {style = u12.name},
                                children = {},
                                offset = u12.offset,
                                type = getNodeType("STYLED_TEXT", v2),
                            }
                        )

                        dispatch = 61
                    end
                elseif dispatch < 13 then
                    dispatch = if dispatch < 12 then
                        if not LISTS[u12.name] then 14 else 12
                    else
                        if not u12.capture then 14 else 13
                elseif dispatch < 14 then
                    u34.closeNode(
                        v7,
                        function(a1) -- Line: 95; upvalues: isNodeBlock (upval)
                            return isNodeBlock(a1)
                        end
                    )

                    insert(
                        v7,
                        {
                            name = "LIST_ITEM",
                            children = {},
                            attributes = {depth = #u12.capture[1], prefix = u12.capture[2]},
                            offset = u12.offset,
                            type = getNodeType("LIST_ITEM", v2),
                        }
                    )

                    dispatch = 61
                else
                    dispatch = if not u12.isBlock then 22 else 15
                end
            elseif dispatch < 23 then
                if dispatch < 19 then
                    if dispatch < 17 then
                        if dispatch < 16 then
                            u34.closeNode(
                                v7,
                                function(a1) -- Line: 111; upvalues: isNodeBlock (upval)
                                    return isNodeBlock(a1)
                                end
                            )

                            v10 = {}
                            dispatch = if u12.name ~= "HEADING" then 18 else 16
                        else
                            dispatch = if not u12.capture then 18 else 17
                        end
                    elseif dispatch < 18 then
                        v10.depth = #u12.capture[1]
                        dispatch = 18
                    else
                        dispatch = if not DIVIDERS[u12.name] then 20 else 19
                    end
                elseif dispatch < 21 then
                    children_3 = if dispatch < 20 then v7[#v7].children else v7
                    dispatch = 21
                elseif dispatch < 22 then
                    insert(
                        children_3,
                        {
                            name = u12.name,
                            children = {},
                            attributes = v10,
                            offset = u12.offset,
                            type = getNodeType(u12.name, v2),
                        }
                    )

                    dispatch = 61
                else
                    dispatch = if u12.name ~= "ESCAPE" then 25 else 23
                end
            elseif dispatch < 27 then
                if not (dispatch < 25) then
                    dispatch = if dispatch < 26 then
                        if u12.name ~= "LINK" then 30 else 26
                    else
                        if not u12.capture then 30 else 27
                elseif dispatch < 24 then
                    dispatch = if not u12.capture then 25 else 24
                else
                    insert(
                        v9.children,
                        {
                            name = "TEXT",
                            text = u12.capture[1],
                            offset = u12.offset,
                            children = {},
                            type = getNodeType("TEXT", v2),
                        }
                    )

                    dispatch = 61
                end
            elseif dispatch < 29 then
                if dispatch < 28 then
                    v10 = string.find(u12.text, u12.capture[1], 1, true)
                    children_5 = v9.children
                    v3 = {
                        name = "LINK",
                        text = u12.capture[1],
                        url = u12.capture[2],
                        offset = u12.offset,
                    }
                    v4 = {}
                    v5 = {name = "TEXT", text = u12.capture[1]}
                    offset = v10
                    dispatch = if offset then 29 else 28
                else
                    offset = u12.offset
                    dispatch = 29
                end
            elseif dispatch < 30 then
                v5.offset = offset
                v5.children = {}
                v5.type = getNodeType("TEXT", v2)
                v4[1] = v5
                v3.children = v4
                v3.type = getNodeType("LINK", v2)

                insert(children_5, v3)

                dispatch = 61
            else
                dispatch = if u12.name ~= "IMAGE" then 33 else 31
            end
        elseif dispatch < 47 then
            if dispatch < 39 then
                if dispatch < 35 then
                    if not (dispatch < 33) then
                        dispatch = if dispatch < 34 then
                            if u12.name ~= "OPEN_CLOSE" then 45 else 34
                        else
                            if not u12.capture then 45 else 35
                    elseif dispatch < 32 then
                        dispatch = if not u12.capture then 33 else 32
                    else
                        insert(
                            v9.children,
                            {
                                name = u12.name,
                                text = u12.capture[1],
                                url = u12.capture[2],
                                offset = u12.offset,
                                children = {},
                                type = getNodeType("IMAGE", v2),
                            }
                        )

                        dispatch = 61
                    end
                elseif dispatch < 37 then
                    if dispatch < 36 then
                        v10 = u12.capture[1]
                        v11 = u12.capture[2]
                        dispatch = if not u12.capture then 38 else 36
                    else
                        dispatch = if v10 ~= "br" then 38 else 37
                    end
                elseif dispatch < 38 then
                    insert(
                        v9.children,
                        {
                            name = "BREAK",
                            children = {},
                            offset = u12.offset,
                            type = getNodeType("BREAK", v2),
                        }
                    )

                    dispatch = 61
                else
                    children_8 = v9.children
                    v4 = {name = "TAG", text = v10}
                    dispatch = if not v11 then 40 else 39
                end
            elseif dispatch < 43 then
                if dispatch < 41 then
                    v5 = if dispatch < 40 then u34.parseXmlAttributes(v11) else {}
                    dispatch = 41
                elseif dispatch < 42 then
                    v4.attributes = v5
                    v4.children = {}
                    v4.offset = u12.offset
                    dispatch = if not v2.inlineTags[v10] then 43 else 42
                else
                    InlineSpan = NodeType.InlineSpan
                    dispatch = 44
                end
            elseif not (dispatch < 45) then
                dispatch = if dispatch < 46 then
                    if u12.name ~= "OPEN" then 57 else 46
                else
                    if not u12.capture then 57 else 47
            elseif dispatch < 44 then
                InlineSpan = NodeType.Block
                dispatch = 44
            else
                v4.type = InlineSpan
                insert(children_8, v4)

                dispatch = 61
            end
        elseif dispatch < 55 then
            if dispatch < 51 then
                if dispatch < 49 then
                    if dispatch < 48 then
                        v10 = u12.capture[1]
                        v11 = u12.capture[2]
                        dispatch = if not u12.capture then 50 else 48
                    else
                        dispatch = if v10 ~= "br" then 50 else 49
                    end
                elseif dispatch < 50 then
                    insert(
                        v9.children,
                        {
                            name = "BREAK",
                            children = {},
                            offset = u12.offset,
                            type = getNodeType("BREAK", v2),
                        }
                    )

                    dispatch = 61
                else
                    v4 = {name = "TAG", text = v10}
                    dispatch = if not v11 then 52 else 51
                end
            elseif dispatch < 53 then
                v5 = if dispatch < 52 then u34.parseXmlAttributes(v11) else {}
                dispatch = 53
            elseif dispatch < 54 then
                v4.attributes = v5
                v4.children = {}
                v4.offset = u12.offset
                dispatch = if not v2.inlineTags[v10] then 55 else 54
            else
                InlineSpan_2 = NodeType.InlineSpan
                dispatch = 56
            end
        elseif dispatch < 59 then
            if not (dispatch < 57) then
                dispatch = if dispatch < 58 then
                    if u12.name ~= "CLOSE" then 60 else 58
                else
                    if not u12.capture then 60 else 59
            elseif dispatch < 56 then
                InlineSpan_2 = NodeType.Block
                dispatch = 56
            else
                v4.type = InlineSpan_2
                insert(v7, v4)

                dispatch = 61
            end
        elseif not (dispatch < 61) then
            if not (dispatch < 62) then
                u34.closeNode(
                    v7,
                    function(a1) -- Line: 234; upvalues: isNodeBlock (upval)
                        return isNodeBlock(a1)
                    end
                )

                u34.closeNode(
                    v7,
                    function(a1) -- Line: 238
                        return a1.name == "ROOT"
                    end
                )

                return v6
            end

            v8 = v8 + 1
            dispatch = 1
        else
            if dispatch < 60 then
                local u341 = u12.capture[1]
                assert(
                    u34.closeNode(
                        v7,
                        ((function(u12) -- upvalues: u341 (val)
                            return function(a1) -- Line: 209; upvalues: u341 (val), u12 (val)
                                if a1.name ~= "TAG" then
                                    return false
                                end

                                assert(a1.text == u341, (("Found <%*> at %* when trying to close </%*> at %*"):format(a1.text, a1.offset, u341, u12.offset)))

                                return true
                            end
                        end)(u12))
                    ),
                    (("No open tag exists trying to close </%*> at %*"):format(u341, u12.offset))
                )
            else
                insert(
                    v9.children,
                    {
                        name = u12.name,
                        text = u12.text,
                        children = {},
                        offset = u12.offset,
                        type = getNodeType(u12.name, v2),
                    }
                )
            end

            dispatch = 61
        end
    end
end

function u34.closeNode(a1, a2) -- Line: 245; upvalues: u34 (val), insert (val); types: a1: table
    local v1 = u34.findLastNodeIndex(a1, a2)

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

function u34.findLastNodeIndex(a1, a2) -- Line: 272; types: a1: table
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

function u34.parseXmlAttributes(a1) -- Line: 284; types: a1: string
    local v1 = {}

    for i, j in (a1:gmatch("%s*([A-Za-z0-9_-]+)=\"([^\"]+)\"%s*")) do
        v1[i] = j
    end

    return v1
end

return u34.buildTree