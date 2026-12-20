-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.FlattenBlocks
-- Decompile time: 25.90 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local Children = require(script.Parent.Children)

require(Parent.CommonMark)

local ListMarkers = require(script.Parent.ListMarkers)
local PlainText = require(script.Parent.PlainText)

require(script.Parent.Registry)

local RendererNodes = require(script.Parent.RendererNodes)
local TableKind = require(script.Parent.Tables.TableKind)

require(Markdown.Types)

local u45 = table.freeze({})

local function codeLines(a1) -- Line: 60; types: a1: string?
    local v1 = a1 or ""

    if string.sub(v1, -1) == "\n" then
        v1 = string.sub(v1, 1, -2)
    end

    return string.split(v1, "\n")
end

local function tableRows(a1, a2) -- Line: 70; upvalues: PlainText (val)
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = a2:getFirstChild()

    while v7 ~= nil do
        v1 = v7:getFirstChild()

        while v1 ~= nil do
            v2 = {}
            v3 = false
            v4 = v1:getFirstChild()

            while v4 ~= nil do
                v5 = string.gsub(PlainText(a1, v4), "\n", " ")
                v3 = v3 or v5 ~= ""

                table.insert(v2, (string.gsub(v5, "|", "\\|")))

                v4 = v4:getNext()
            end

            if v3 then
                table.insert(v6, (table.concat(v2, " | ")))
            end

            v1 = v1:getNext()
        end

        v7 = v7:getNext()
    end

    return v6
end

local function pushInOrder(a1, a2) -- Line: 96; types: a1: table, a2: table
    for i = #a2, 1, -1 do
        table.insert(a1, a2[i])
    end
end

local function beginLine(a1, a2) -- Line: 117; upvalues: RendererNodes (val); types: a1: table, a2: table
    local _out = a1._out
    local v1 = {
        contentStart = 0,
        entry = a2,
        mark = #_out.children,
        startedBefore = a1._startedLine,
    }

    if a1._startedLine then
        RendererNodes.append(_out, "BREAK")

        if a2.separator == "paragraph" then
            RendererNodes.append(_out, "BREAK")
        end
    end

    a1._startedLine = true

    if a2.prefix ~= nil then
        RendererNodes.appendText(_out, a2.prefix)
    end

    local mark = if a2.prefix == nil then #_out.children else v1.mark
    v1.contentStart = mark

    return v1
end

local function endLine(a1, a2) -- Line: 134; types: a1: table, a2: table
    local children = a1._out.children

    if a2.contentStart < #children then
        a1._drew[a2.entry.top] = true
        return
    end

    local v1 = #children
    local v2 = a2.mark + 1

    for i = v1, v2, -1 do
        children[i] = nil
    end

    a1._startedLine = a2.startedBefore
end

return {
    start = function(a1, a2, a3, a4) -- Line: 149; upvalues: u45 (val); types: a1: table, a4: table?
        local v1 = {}
        local v2 = {}

        for i, j in a1 do
            table.insert(
                v2,
                {separator = "paragraph", level = 0, unit = j, top = i}
            )
        end

        for k = #v2, 1, -1 do
            table.insert(v1, v2[k])
        end

        return {
            _units = a1,
            _out = a2,
            _registry = a3,
            _drop = a4 or u45,
            _stack = v1,
            _startedLine = #a2.children > 0,
            _drew = {},
        }
    end,
    resume = function(a1)
        -- Line: 176
        -- upvalues: beginLine (val), RendererNodes (val), TableKind (val), tableRows (val), ListMarkers (val)
        -- upvalues: Children (val)
        -- types: a1: table
        local block, children_2, children_3, children_4, children_5, children_6, children_7, children_8, inlines,
            kind, level, literal, separator_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
        local _openLine = a1._openLine

        if _openLine ~= nil then
            a1._openLine = nil
            local children = a1._out.children
            local v14 = #children

            if not (_openLine.contentStart < v14) then
                local v15 = #children
                v14 = _openLine.mark + 1

                for i = v15, v14, -1 do
                    children[i] = nil
                end

                a1._startedLine = _openLine.startedBefore
            else
                a1._drew[_openLine.entry.top] = true
            end
        end

        local _out = a1._out
        local _stack = a1._stack

        while #_stack > 0 do
            v10 = table.remove(_stack)
            block = v10.unit.block
            kind = if block ~= nil then block.kind else nil

            if block == nil then
                a1._openLine = beginLine(a1, v10)
                inlines = v10.unit.inlines or {}

                return inlines, nil
            end

            if not a1._drop[block.kind] then
                if kind ~= "Paragraph" and kind ~= "Heading" then
                    if kind == "FencedCodeBlock" then
                        v11 = beginLine(a1, v10)
                        v3 = block.literal or ""

                        if string.sub(v3, -1) == "\n" then
                            v3 = string.sub(v3, 1, -2)
                        end

                        v4, v5, v6 = string.split(v3, "\n")

                        for j, k in v4, v5, v6 do
                            if j > 1 then
                                RendererNodes.append(_out, "BREAK")
                            end

                            if k ~= "" then
                                RendererNodes.appendText(_out, k)
                            end
                        end

                        children_8 = a1._out.children
                        v13 = #children_8

                        if not (v11.contentStart < v13) then
                            v2 = #children_8
                            v13 = v11.mark + 1

                            for n = v2, v13, -1 do
                                children_8[n] = nil
                            end

                            a1._startedLine = v11.startedBefore
                        else
                            a1._drew[v11.entry.top] = true
                        end
                    elseif kind == "IndentedCodeBlock" then
                        v11 = beginLine(a1, v10)
                        v3 = block.literal or ""

                        if string.sub(v3, -1) == "\n" then
                            v3 = string.sub(v3, 1, -2)
                        end

                        v4, v5, v6 = string.split(v3, "\n")

                        for i22, i23 in v4, v5, v6 do
                            if i22 > 1 then
                                RendererNodes.append(_out, "BREAK")
                            end

                            if i23 ~= "" then
                                RendererNodes.appendText(_out, i23)
                            end
                        end

                        children_8 = a1._out.children
                        v13 = #children_8

                        if not (v11.contentStart < v13) then
                            v2 = #children_8
                            v13 = v11.mark + 1

                            for i24 = v2, v13, -1 do
                                children_8[i24] = nil
                            end

                            a1._startedLine = v11.startedBefore
                        else
                            a1._drew[v11.entry.top] = true
                        end
                    elseif kind == "HtmlBlock" then
                        v11 = beginLine(a1, v10)
                        literal = block.literal

                        if literal ~= nil and literal ~= "" then
                            RendererNodes.appendText(_out, literal)
                        end

                        children_2 = a1._out.children
                        v1 = #children_2

                        if not (v11.contentStart < v1) then
                            v3 = #children_2
                            v1 = v11.mark + 1

                            for i21 = v3, v1, -1 do
                                children_2[i21] = nil
                            end

                            a1._startedLine = v11.startedBefore
                        else
                            a1._drew[v11.entry.top] = true
                        end
                    elseif kind == TableKind.TableBlock then
                        v11 = v10
                        v12 = false

                        for i17, i18 in tableRows(a1._registry, block) do
                            v5 = beginLine(a1, v11)
                            RendererNodes.appendText(_out, i18)

                            children_4 = a1._out.children
                            v7 = #children_4

                            if not (v5.contentStart < v7) then
                                v9 = #children_4
                                v7 = v5.mark + 1

                                for i19 = v9, v7, -1 do
                                    children_4[i19] = nil
                                end

                                a1._startedLine = v5.startedBefore
                            else
                                a1._drew[v5.entry.top] = true
                            end

                            if not v12 then
                                v12 = true
                                v11 = table.clone(v10)
                                v11.separator = "line"
                                v11.prefix = nil
                            end
                        end

                        if not v12 then
                            v13 = beginLine(a1, v10)
                            children_3 = a1._out.children
                            v2 = #children_3

                            if not (v13.contentStart < v2) then
                                v4 = #children_3
                                v2 = v13.mark + 1

                                for i20 = v4, v2, -1 do
                                    children_3[i20] = nil
                                end

                                a1._startedLine = v13.startedBefore
                            else
                                a1._drew[v13.entry.top] = true
                            end
                        end
                    elseif kind == "ThematicBreak" then
                        v11 = beginLine(a1, v10)
                        RendererNodes.appendText(_out, "---")

                        children_5 = a1._out.children
                        v13 = #children_5

                        if not (v11.contentStart < v13) then
                            v2 = #children_5
                            v13 = v11.mark + 1

                            for i16 = v2, v13, -1 do
                                children_5[i16] = nil
                            end

                            a1._startedLine = v11.startedBefore
                        else
                            a1._drew[v11.entry.top] = true
                        end
                    elseif kind == "BulletList" then
                        separator_2 = v10.separator

                        if v10.prefix ~= nil then
                            v12 = beginLine(a1, v10)
                            children_7 = a1._out.children
                            v1 = #children_7

                            if not (v12.contentStart < v1) then
                                v3 = #children_7
                                v1 = v12.mark + 1

                                for m = v3, v1, -1 do
                                    children_7[m] = nil
                                end

                                a1._startedLine = v12.startedBefore
                            else
                                a1._drew[v12.entry.top] = true
                            end

                            separator_2 = "line"
                        end

                        v12 = string.rep("  ", v10.level)
                        v13 = ListMarkers.bulletPrefix(block)
                        v1 = ListMarkers.startNumber(block)
                        v2 = {}

                        for i5, i6 in Children.units(block, a1._registry, true) do
                            v8 = nil

                            if i6.block ~= nil and i6.block.kind == "ListItem" then
                                if v1 ~= nil then
                                    v8 = ("%*%*. "):format(v12, (ListMarkers.orderedPrefix(v1)))
                                    v1 = v1 + 1
                                else
                                    v8 = v12 .. v13
                                end
                            end

                            v9 = if #v2 ~= 0 then "line" else separator_2
                            table.insert(
                                v2,
                                {
                                    unit = i6,
                                    separator = v9,
                                    prefix = v8,
                                    level = v10.level,
                                    top = v10.top,
                                }
                            )
                        end

                        for i7 = #v2, 1, -1 do
                            table.insert(_stack, v2[i7])
                        end
                    elseif kind ~= "OrderedList" then
                        v11 = Children.units(block, a1._registry, false)

                        if #v11 == 0 then
                            v12 = beginLine(a1, v10)
                            children_6 = a1._out.children
                            v1 = #children_6

                            if not (v12.contentStart < v1) then
                                v3 = #children_6
                                v1 = v12.mark + 1

                                for i8 = v3, v1, -1 do
                                    children_6[i8] = nil
                                end

                                a1._startedLine = v12.startedBefore
                            else
                                a1._drew[v12.entry.top] = true
                            end
                        end

                        level = if kind ~= "ListItem" then v10.level else v10.level + 1
                        v13 = if kind ~= "ListItem" then "paragraph" else "line"
                        v1 = {}
                        v3 = nil
                        v4 = nil

                        for i9, i10 in v11, v3, v4 do
                            table.insert(
                                v1,
                                {
                                    unit = i10,
                                    separator = if i9 ~= 1 then v13 else v10.separator,
                                    prefix = if i9 ~= 1 then nil else v10.prefix,
                                    level = level,
                                    top = v10.top,
                                }
                            )
                        end

                        for i11 = #v1, 1, -1 do
                            table.insert(_stack, v1[i11])
                        end
                    else
                        separator_2 = v10.separator

                        if v10.prefix ~= nil then
                            v12 = beginLine(a1, v10)
                            children_7 = a1._out.children
                            v1 = #children_7

                            if not (v12.contentStart < v1) then
                                v3 = #children_7
                                v1 = v12.mark + 1

                                for i12 = v3, v1, -1 do
                                    children_7[i12] = nil
                                end

                                a1._startedLine = v12.startedBefore
                            else
                                a1._drew[v12.entry.top] = true
                            end

                            separator_2 = "line"
                        end

                        v12 = string.rep("  ", v10.level)
                        v13 = ListMarkers.bulletPrefix(block)
                        v1 = ListMarkers.startNumber(block)
                        v2 = {}

                        for i13, i14 in Children.units(block, a1._registry, true) do
                            v8 = nil

                            if i14.block ~= nil and i14.block.kind == "ListItem" then
                                if v1 ~= nil then
                                    v8 = ("%*%*. "):format(v12, (ListMarkers.orderedPrefix(v1)))
                                    v1 = v1 + 1
                                else
                                    v8 = v12 .. v13
                                end
                            end

                            v9 = if #v2 ~= 0 then "line" else separator_2
                            table.insert(
                                v2,
                                {
                                    unit = i14,
                                    separator = v9,
                                    prefix = v8,
                                    level = v10.level,
                                    top = v10.top,
                                }
                            )
                        end

                        for i15 = #v2, 1, -1 do
                            table.insert(_stack, v2[i15])
                        end
                    end

                    continue
                end

                a1._openLine = beginLine(a1, v10)

                return nil, block
            end
        end

        return nil, nil
    end,
    drawnUnits = function(a1) -- Line: 292; types: a1: table
        local v1 = {}

        for i, j in a1._units do
            if a1._drew[i] then
                table.insert(v1, j)
            end
        end

        return v1
    end,
}