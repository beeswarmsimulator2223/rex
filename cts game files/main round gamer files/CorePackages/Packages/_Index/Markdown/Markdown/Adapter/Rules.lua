-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.Rules
-- Decompile time: 10.43 ms

local v1
local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(script.Parent.AdapterTypes)

local Children = require(script.Parent.Children)
local CommonMark = require(Parent.CommonMark)

require(script.Parent.Engine)

local ListMarkers = require(script.Parent.ListMarkers)
local TableAlignment = require(Markdown.Enums.TableAlignment)
local TableKind = require(script.Parent.Tables.TableKind)

require(Markdown.Types)

local Alignment = CommonMark.Ext.Gfm.Tables.TableCell.Alignment
local u47 = {}
u47[Alignment.LEFT] = TableAlignment.Left
u47[Alignment.CENTER] = TableAlignment.Center
u47[Alignment.RIGHT] = TableAlignment.Right

local function optionalAttributes(a1, a2) -- Line: 49; types: a1: string?, a2: string?
    if a1 == nil and a2 == nil then
        return nil
    end

    return {url = a1, title = a2}
end

local function appendListItems(a1, a2, a3)
    -- Line: 60
    -- upvalues: ListMarkers (val), Children (val)
    -- types: a1: table, a2: table
    local block, block_2, v1, v2, v3, v4
    local list = a1.list
    local out = a1.out
    local v5 = not list.tight

    if v5 and a1.splitParent == nil then
        a3:gap("LooseList", list)
    end

    local splitParent = if not v5 then nil else a1.splitParent
    local u22 = ListMarkers.bulletPrefix(list)
    local u26 = ListMarkers.startNumber(list)
    local u130 = nil

    local function appendItem()
        -- Line: 71
        -- upvalues: splitParent (val), u130 (ref), out (ref), a3 (val), u26 (ref), u22 (val), ListMarkers (upval)
        if splitParent ~= nil and u130 ~= nil then
            out = a3:append(splitParent, "LIST")
        end

        local v1 = if u26 ~= nil then ListMarkers.orderedPrefix(u26) else u22

        if u26 ~= nil then
            u26 = u26 + 1
        end

        local v2 = a3:append(
            out,
            "LIST_ITEM",
            {prefix = v1}
        )
        u130 = v2

        return v2
    end

    for i, j in a3:_units(list, true) do
        block = j.block

        if block == nil or block.kind ~= "ListItem" then
            v3 = u130 or appendItem()
            a3:_flattenUnits(
                {j},
                v3
            )
        else
            v1 = appendItem()
            v2 = a3:_units(block, false)
            block_2 = nil
            v4 = nil

            for k, n in v2, nil, v4 do
                if Children.isList(n) then
                    block_2 = n.block
                    break
                end
            end

            a3:_flattenUnits(
                v2,
                v1,
                {gap = "ListItemBlocks", except = block_2},
                block
            )

            if block_2 ~= nil then
                v4 = {list = block_2, out = a3:append(out, "LIST")}
                table.insert(v6, v4)
            end
        end
    end
end

return {
    list = function(a1) -- Line: 116; upvalues: appendListItems (val); types: a1: table?
        local u4 = true

        if a1 ~= nil then
            u4 = a1.splitLooseTopLevel ~= false
        end

        return function(a1, a2) -- Line: 118; upvalues: u4 (val), appendListItems (upval)
            local v1 = {}
            local v2 = {list = a1, out = a2:block("LIST")}
            v2.splitParent = if not u4 then nil else if a2.depth ~= 0 then nil else a2.parent
            v1[1] = v2

            while #v1 > 0 do
                appendListItems(table.remove(v1), v1, a2)
            end
        end
    end,
    quote = function(a1) -- Line: 134; types: a1: table?
        local v1 = not (a1 == nil) and a1.nested or "flatten"

        if v1 ~= "flatten" and v1 ~= "drop" then
            error((("Rules.quote's nested must be \"flatten\" or \"drop\", not %*"):format(v1)))
        end

        local u16 = if v1 ~= "drop" then nil else table.freeze({BlockQuote = true})

        return function(a1, a2) -- Line: 140; upvalues: u16 (val)
            a2:flatten(
                a1,
                a2:block("QUOTE"),
                {gap = "QuoteBlocks", drop = u16}
            )
        end
    end,
    codeBlock = function() -- Line: 147
        return function(a1, a2) -- Line: 148
            local v1
            local info = if a1.kind ~= "FencedCodeBlock" then nil else a1.info
            local v2 = nil

            if info ~= nil and info ~= "" then
                v1 = string.find(info, " ", 1, true)
                v2 = {language = if not v1 then info else string.sub(info, 1, v1 - 1)}
            end

            v1 = a2:block("CODE_BLOCK", v2)
            local v3 = a1.literal or ""

            if string.sub(v3, -1) == "\n" then
                v3 = string.sub(v3, 1, -2)
            end

            v1.text = v3
        end
    end,
    divider = function() -- Line: 165
        return function(a1, a2) -- Line: 166
            a2:block("DIVIDER")
        end
    end,
    tableBlock = function(a1) -- Line: 175; upvalues: TableKind (val), u47 (val); types: a1: number?
        return function(a1_2, a2) -- Line: 176; upvalues: TableKind (upval), a1 (val), u47 (upval)
            local alignment, v1, v2, v3, v4
            local v5 = a2:block("TABLE")
            local v6 = 0

            for i in a2:childrenOf(a1_2) do
                v4 = if i.kind ~= TableKind.TableHead then "TABLE_ROW" else "TABLE_HEADER"

                for j in v1:childrenOf(i) do
                    v6 = v6 + 1

                    if a1 ~= nil and a1 < v6 then
                        error(("Aborting parsing because maximum number of table rows reached (maxCells = %*)"):format(a1), 0)
                    end

                    v2 = v1:append(v5, v4)

                    for k in v1:childrenOf(j) do
                        alignment = k.alignment
                        v3 = v1:append(
                            v2,
                            "TABLE_CELL",
                            if alignment == nil then nil else {alignment = u47[alignment]}
                        )

                        v1:adaptInlinesOf(k, v3)
                    end
                end
            end
        end
    end,
    htmlBlock = function() -- Line: 204
        return function(a1, a2) -- Line: 205
            local v1 = a2:block("PARAGRAPH")
            local literal = a1.literal

            if literal ~= nil and literal ~= "" then
                a2:append(v1, "TEXT").text = literal
            end
        end
    end,
    code = function() -- Line: 215
        return function(a1, a2) -- Line: 216
            local v1 = a2:append(
                a2.parent,
                "STYLED_TEXT",
                {style = "INLINE_CODE"}
            )
            local literal = a1.literal

            if literal ~= nil and literal ~= "" then
                a2:append(v1, "TEXT").text = literal
            end
        end
    end,
    hardLineBreak = function() -- Line: 226
        return function(a1, a2) -- Line: 227
            a2:append(a2.parent, "BREAK")
        end
    end,
    link = function() -- Line: 233
        return function(a1, a2) -- Line: 234
            local parent = a2.parent
            local destination = a1.destination
            local title = a1.title

            a2:adaptInlinesOf(
                a1,
                (a2:append(
                    parent,
                    "LINK",
                    if destination ~= nil or title ~= nil then
                        {url = destination, title = title}
                    else
                        nil
                ))
            )
        end
    end,
    image = function() -- Line: 242
        return function(a1, a2) -- Line: 243
            local parent = a2.parent
            local destination = a1.destination
            local title = a1.title
            local v1 = a2:append(
                parent,
                "IMAGE",
                if destination ~= nil or title ~= nil then {url = destination, title = title} else nil
            )
            v1.text = a2:plainText(a1)
        end
    end,
}