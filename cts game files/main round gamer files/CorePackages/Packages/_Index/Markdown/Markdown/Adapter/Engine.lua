-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.Engine
-- Decompile time: 22.45 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(script.Parent.AdapterTypes)

local Children = require(script.Parent.Children)
require(Parent.CommonMark)

local FlattenBlocks = require(script.Parent.FlattenBlocks)
local Passes = require(script.Parent.Passes)
local PlainText = require(script.Parent.PlainText)

require(script.Parent.Registry)

local RendererNodes = require(script.Parent.RendererNodes)
require(Markdown.Types)

local function newToken(a1) -- Line: 90; types: a1: table
    a1.lastToken = a1.lastToken + 1
    return a1.lastToken
end

local function append(a1, a2, a3, a4)
    -- Line: 95
    -- upvalues: RendererNodes (val), Passes (val)
    -- types: a1: table, a3: string
    local v1 = RendererNodes.append(a2, a3, a4)

    if not RendererNodes.isInline(v1) then
        a1.depths[v1] = (a1.depths[a2] or 0) + 1

        if Passes.isDroppable(a3) then
            a1.droppable[v1] = a2
        end
    end

    return v1
end

local function emitText(a1, a2, a3, a4)
    -- Line: 109
    -- upvalues: RendererNodes (val)
    -- types: a1: table, a3: string, a4: number
    if a3 == "" then
        return
    end

    local lastText = a1.lastText

    if lastText ~= nil and a1.lastTextToken == a4 and a1.registry.passes.mergeText then
        local children = a2.children

        if children[#children] == lastText then
            local v1 = a1.textParts[lastText]

            if v1 == nil then
                a1.textParts[lastText] = {lastText.text, a3}
                return
            end

            table.insert(v1, a3)

            return
        end
    end

    a1.lastText = RendererNodes.appendText(a2, a3)
    a1.lastTextToken = a4
end

local function inlineChainFrame(a1, a2, a3, a4) -- Line: 130; types: a3: number, a4: number
    return {
        kind = "inlines",
        index = 0,
        into = a2,
        cursor = a1,
        token = a3,
        depth = a4,
    }
end

local function hasBlockChild(a1) -- Line: 134
    local v1 = a1:getFirstChild()

    while v1 ~= nil do
        if v1.isBlock then
            return true
        end

        v1 = v1:getNext()
    end

    return false
end

local function childrenFrame(a1, a2, a3, a4, a5)
    -- Line: 147
    -- upvalues: RendererNodes (val), Children (val)
    -- types: a1: table, a4: number?, a5: number
    local lastToken, v1

    if RendererNodes.holdsBlocks(a3) then
        return {
            kind = "units",
            index = 0,
            into = a3,
            units = Children.units(a2, a1.registry, false),
        }
    end

    if not RendererNodes.isInline(a3) then
        local v2
        v1 = a2:getFirstChild()

        while v1 ~= nil do
            if not v1.isBlock then
                v1 = v1:getNext()
                continue
            else
                v2 = true
            end

            if v2 then
                return {
                    kind = "flatten",
                    index = 0,
                    into = a3,
                    node = a2,
                    inlineOnly = a1.registry.blockInText == "drop",
                }
            end

            v1 = a2:getFirstChild()
            lastToken = a4

            if not lastToken then
                a1.lastToken = a1.lastToken + 1
                lastToken = a1.lastToken
            end

            return {
                kind = "inlines",
                index = 0,
                into = a3,
                cursor = v1,
                token = lastToken,
                depth = a1.depths[a3] or a5,
            }
        end

        if false then
            return {
                kind = "flatten",
                index = 0,
                into = a3,
                node = a2,
                inlineOnly = a1.registry.blockInText == "drop",
            }
        end
    end

    v1 = a2:getFirstChild()
    lastToken = a4

    if not lastToken then
        a1.lastToken = a1.lastToken + 1
        lastToken = a1.lastToken
    end

    return {
        kind = "inlines",
        index = 0,
        into = a3,
        cursor = v1,
        token = lastToken,
        depth = a1.depths[a3] or a5,
    }
end

local u53 = {}
u53.__index = u53

local function newContext(a1, a2, a3, a4)
    -- Line: 196
    -- upvalues: u53 (val)
    -- types: a1: table, a3: number?, a4: number
    local v1 = {_closed = false, parent = a2, depth = a4}
    local v2 = false

    if a2 == a1.root then
        v2 = #a2.children == 0
    end

    v1.isFirstTopLevel = v2
    v1.options = a1.options
    v1._run = a1
    v1._token = a3

    return (setmetatable(v1, u53))
end

local function schedule(a1, a2) -- Line: 209; types: a2: table
    if a1._closed then
        error("An adapter context schedules work only while its handler runs")
    end

    local _pending = a1._pending

    if _pending == nil then
        a1._pending = {a2}
        return
    end

    table.insert(_pending, a2)
end

local function tokenOf(a1) -- Line: 221
    local _token = a1._token

    if _token ~= nil then
        return _token
    end

    local _run = a1._run
    _run.lastToken = _run.lastToken + 1
    local lastToken = _run.lastToken
    a1._token = lastToken

    return lastToken
end

function u53.block(a1, a2, a3) -- Line: 231; upvalues: append (val); types: a2: string
    return (append(a1._run, a1.parent, a2, a3))
end

function u53.append(a1, a2, a3, a4) -- Line: 235; upvalues: append (val); types: a3: string
    return (append(a1._run, a2, a3, a4))
end

function u53.text(a1, a2) -- Line: 239; upvalues: RendererNodes (val), emitText (val); types: a2: string
    local v1

    if RendererNodes.holdsBlocks(a1.parent) then
        error((("ctx:text needs an inline target, not %*"):format(a1.parent.name)))
    end

    local _run_2 = a1._run
    local parent_2 = a1.parent
    local _token = a1._token

    if _token == nil then
        local _run = a1._run
        _run.lastToken = _run.lastToken + 1
        local lastToken = _run.lastToken
        a1._token = lastToken
        v1 = lastToken
    else
        v1 = _token
    end

    emitText(_run_2, parent_2, a2, v1)
end

function u53.adaptChildrenOf(a1, a2, a3) -- Line: 246; upvalues: childrenFrame (val)
    local v1 = childrenFrame(a1._run, a2, a3 or a1.parent, a1._token, a1.depth)

    if a1._closed then
        error("An adapter context schedules work only while its handler runs")
    end

    local _pending = a1._pending

    if _pending == nil then
        a1._pending = {v1}
        return
    end

    table.insert(_pending, v1)
end

function u53.adaptInlinesOf(a1, a2, a3) -- Line: 250
    local v1
    local v2 = a2:getFirstChild()
    local _token = a1._token

    if _token == nil then
        local _run = a1._run
        _run.lastToken = _run.lastToken + 1
        local lastToken = _run.lastToken
        a1._token = lastToken
        v1 = lastToken
    else
        v1 = _token
    end

    local depth = a1._run.depths[a3] or a1.depth
    local v3 = {
        kind = "inlines",
        index = 0,
        into = a3,
        cursor = v2,
        token = v1,
        depth = depth,
    }

    if a1._closed then
        error("An adapter context schedules work only while its handler runs")
    end

    local _pending = a1._pending

    if _pending == nil then
        a1._pending = {v3}
        return
    end

    table.insert(_pending, v3)
end

function u53.flatten(a1, a2, a3, a4) -- Line: 254
    local v1 = {
        kind = "flatten",
        index = 0,
        into = a3,
        node = a2,
        options = a4,
    }

    if a1._closed then
        error("An adapter context schedules work only while its handler runs")
    end

    local _pending = a1._pending

    if _pending == nil then
        a1._pending = {v1}
        return
    end

    table.insert(_pending, v1)
end

function u53.childrenOf(a1, a2) -- Line: 258
    local u4 = a2:getFirstChild()
    return function() -- Line: 260; upvalues: u4 (ref)
        local v1 = u4

        if v1 ~= nil then
            u4 = v1:getNext()
        end

        return v1
    end
end

function u53.plainText(a1, a2) -- Line: 269; upvalues: PlainText (val)
    return PlainText(a1._run.registry, a2)
end

function u53.gap(a1, a2, a3) -- Line: 273
    table.insert(
        a1._run.gaps,
        {kind = a2, node = a3}
    )
end

function u53._units(a1, a2, a3) -- Line: 278; upvalues: Children (val); types: a3: boolean
    return Children.units(a2, a1._run.registry, a3)
end

function u53._flattenUnits(a1, a2, a3, a4, a5) -- Line: 282; types: a2: table
    local v1 = {
        kind = "flatten",
        index = 0,
        into = a3,
        units = a2,
        options = a4,
        node = a5,
    }

    if a1._closed then
        error("An adapter context schedules work only while its handler runs")
    end

    local _pending = a1._pending

    if _pending == nil then
        a1._pending = {v1}
        return
    end

    table.insert(_pending, v1)
end

local function callHandler(a1, a2, a3, a4, a5, a6)
    -- Line: 292
    -- upvalues: u53 (val)
    -- types: a1: table, a5: number?, a6: number
    local v1 = {_closed = false, parent = a4, depth = a6}
    local v2 = false

    if a4 == a1.root then
        v2 = #a4.children == 0
    end

    v1.isFirstTopLevel = v2
    v1.options = a1.options
    v1._run = a1
    v1._token = a5
    local v3 = setmetatable(v1, u53)

    a2(a3, v3)

    v3._closed = true
    local _pending = v3._pending

    if _pending ~= nil then
        for i = #_pending, 1, -1 do
            table.insert(a1.stack, _pending[i])
        end
    end
end

local function adaptUnit(a1, a2, a3)
    -- Line: 311
    -- upvalues: append (val), childrenFrame (val), callHandler (val)
    -- types: a1: table
    local v1
    local block = a2.block

    if block == nil then
        local v2 = append(a1, a3, "PARAGRAPH")
        local stack = a1.stack
        v1 = {kind = "inlines", index = 0, into = v2, list = a2.inlines}
        a1.lastToken = a1.lastToken + 1
        v1.token = a1.lastToken
        v1.depth = a1.depths[v2]

        table.insert(stack, v1)

        return
    end

    local registry = a1.registry
    local unknownBlock = registry.block[block.kind] or registry.unknownBlock

    if unknownBlock.form == "as" then
        v1 = append(a1, a3, unknownBlock.as, if unknownBlock.attributes == nil then nil else unknownBlock.attributes(block))
        table.insert(a1.stack, (childrenFrame(a1, block, v1, nil, a1.depths[v1])))

        return
    end

    if unknownBlock.form == "handler" then
        callHandler(a1, unknownBlock.handler, block, a3, nil, a1.depths[a3] or 0)
    end
end

local function adaptInline(a1, a2, a3)
    -- Line: 336
    -- upvalues: emitText (val), append (val), callHandler (val)
    -- types: a1: table, a3: table
    local v1
    local registry = a1.registry
    local unknownInline = registry.inline[a2.kind] or registry.unknownInline
    local form = unknownInline.form
    local into = a3.into
    local token = a3.token

    if form == "text" then
        emitText(a1, into, unknownInline.text(a2), token)
        return
    end

    if form == "style" then
        v1 = append(
            a1,
            into,
            "STYLED_TEXT",
            {style = unknownInline.style}
        )
        local v2 = a2:getFirstChild()

        if v2 == nil then
            return
        end

        table.insert(
            a1.stack,
            {
                kind = "inlines",
                index = 0,
                into = v1,
                cursor = v2,
                token = token,
                depth = a3.depth,
            }
        )

        return
    end

    if form ~= "children" then
        if form == "handler" then
            callHandler(a1, unknownInline.handler, a2, into, token, a3.depth)
        end

        return
    end

    v1 = a2:getFirstChild()

    if v1 == nil then
        return
    end

    table.insert(
        a1.stack,
        {
            kind = "inlines",
            index = 0,
            into = into,
            cursor = v1,
            token = token,
            depth = a3.depth,
        }
    )
end

local u73 = table.freeze({})

local function startFlatten(a1, a2)
    -- Line: 362
    -- upvalues: u73 (val), Children (val), FlattenBlocks (val)
    -- types: a1: table, a2: table
    local v1, v2, v3, v4, v5, v6, v7
    local options = a2.options or u73
    local units = a2.units or Children.units(a2.node, a1.registry, false)
    local except = options.except
    local v8 = units

    if except ~= nil then
        v5 = {}
        v6 = {}
        v7 = false
        v3 = nil
        v4 = nil
        v2, v1 = a2, a1

        for i, j in units, v3, v4 do
            if except == nil then
                if not v2.inlineOnly or j.block == nil then
                    table.insert(v5, j)

                    v6[j] = v7
                end
            elseif j.block == except then
                v7 = true
            elseif not v2.inlineOnly or j.block == nil then
                table.insert(v5, j)

                v6[j] = v7
            end
        end

        v8 = v5
        v2.afterExcept = v6
    elseif not a2.inlineOnly then
        v2, v1 = a2, a1
    else
        v5 = {}
        v6 = {}
        v7 = false
        v3 = nil
        v4 = nil
        v2, v1 = a2, a1

        for k, n in units, v3, v4 do
            if except == nil then
                if not v2.inlineOnly or n.block == nil then
                    table.insert(v5, n)

                    v6[n] = v7
                end
            elseif n.block == except then
                v7 = true
            elseif not v2.inlineOnly or n.block == nil then
                table.insert(v5, n)

                v6[n] = v7
            end
        end

        v8 = v5
        v2.afterExcept = v6
    end

    v2.flattening = FlattenBlocks.start(v8, v2.into, v1.registry, options.drop)
end

local function finishFlatten(a1, a2)
    -- Line: 385
    -- upvalues: u73 (val), FlattenBlocks (val), Children (val)
    -- types: a1: table, a2: table
    local v1, v2
    local options = a2.options or u73
    local gap = options.gap

    if gap == nil then
        return
    end

    local v3 = FlattenBlocks.drawnUnits(a2.flattening)
    local v4 = true

    if not (#v3 > 1) then
        v4 = false

        if #v3 == 1 then
            v4 = not Children.isParagraphLike(v3[1])
        end
    end

    local afterExcept = a2.afterExcept

    if afterExcept == nil then
        v2, v1 = a2, a1
    else
        local v5 = nil
        local v6 = nil
        v2, v1 = a2, a1

        for i, j in v3, v5, v6 do
            v4 = v4 or afterExcept[j] == true
        end
    end

    if v4 then
        table.insert(
            v1.gaps,
            {kind = gap, node = v2.node}
        )
    end
end

local function stepFlatten(a1, a2)
    -- Line: 406
    -- upvalues: startFlatten (val), FlattenBlocks (val), finishFlatten (val)
    -- types: a1: table, a2: table
    if a2.flattening == nil then
        startFlatten(a1, a2)
    end

    local v1, v2 = FlattenBlocks.resume(a2.flattening)

    if v1 == nil and v2 == nil then
        table.remove(a1.stack)
        finishFlatten(a1, a2)

        return
    end

    local into = a2.into
    local v3 = a1.depths[into] or 0

    if v1 == nil then
        local stack_2 = a1.stack
        local v4 = v2:getFirstChild()
        a1.lastToken = a1.lastToken + 1

        table.insert(
            stack_2,
            {
                kind = "inlines",
                index = 0,
                into = into,
                cursor = v4,
                token = a1.lastToken,
                depth = v3,
            }
        )

        return
    end

    local stack = a1.stack
    local v5 = {kind = "inlines", index = 0, into = into, list = v1}
    a1.lastToken = a1.lastToken + 1
    v5.token = a1.lastToken
    v5.depth = v3

    table.insert(stack, v5)
end

local function drain(a1)
    -- Line: 428
    -- upvalues: adaptUnit (val), adaptInline (val), stepFlatten (val)
    -- types: a1: table
    local cursor, kind, list, v1, v2
    local stack = a1.stack
    local v3 = a1

    while #stack > 0 do
        v1 = stack[#stack]
        kind = v1.kind

        if kind == "units" then
            v1.index = v1.index + 1
            v2 = v1.units[v1.index]

            if v2 ~= nil then
                adaptUnit(v3, v2, v1.into)
            else
                table.remove(stack)
            end
        elseif kind ~= "inlines" then
            stepFlatten(v3, v1)
        else
            list = v1.list

            if list == nil then
                cursor = v1.cursor

                if cursor ~= nil then
                    v1.cursor = cursor:getNext()
                end
            else
                v1.index = v1.index + 1
                cursor = list[v1.index]
            end

            if cursor ~= nil then
                adaptInline(v3, cursor, v1)
            else
                stack[#stack] = nil
            end
        end
    end
end

local v1 = {}
local u81 = table.freeze({})

function v1.adapt(a1, a2, a3)
    -- Line: 468
    -- upvalues: RendererNodes (val), u81 (val), childrenFrame (val), drain (val), Passes (val)
    local ROOT = RendererNodes.create("ROOT")
    ROOT.index = 1
    ROOT.offset = 1
    local v1 = {
        lastTextToken = 0,
        lastToken = 0,
        registry = a1,
        root = ROOT,
        stack = {},
        gaps = {},
        options = a3 or u81,
        textParts = {},
        droppable = {},
        depths = {[ROOT] = 0},
    }

    table.insert(v1.stack, (childrenFrame(v1, a2, ROOT, nil, 0)))
    drain(v1)
    Passes.finish(v1.textParts, v1.droppable, a1.passes)

    return ROOT, v1.gaps
end

return v1