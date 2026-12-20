-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.LinkReferenceDefinitionParser
-- Decompile time: 11.67 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Escaping = require(CommonMark.internal.util.Escaping)
local LinkScanner = require(CommonMark.internal.util.LinkScanner)
local Nodes = require(CommonMark.node.Nodes)

require(CommonMark.parser.beta.Position)

local Scanner = require(CommonMark.parser.beta.Scanner)
require(CommonMark.parser.SourceLine)

local SourceLines = require(CommonMark.parser.SourceLines)
require(CommonMark.node.SourceSpan)

local byte = string.byte
local gsub = string.gsub
local sub = string.sub
local u44 = {}
u44.__index = u44
u44.State = table.freeze({
    START_DEFINITION = "START_DEFINITION",
    LABEL = "LABEL",
    DESTINATION = "DESTINATION",
    START_TITLE = "START_TITLE",
    TITLE = "TITLE",
    PARAGRAPH = "PARAGRAPH",
})
local State = u44.State

function u44.new(a1) -- Line: 97; upvalues: State (val), u44 (val); types: a1: boolean?
    local v1 = {_titleDelimiter = 0, _referenceValid = false}
    local PARAGRAPH = if a1 ~= false then State.START_DEFINITION else State.PARAGRAPH
    v1._state = PARAGRAPH
    v1._paragraphLines = {}
    v1._definitions = {}
    v1._sourceSpans = {}

    return (setmetatable(v1, u44))
end

function u44.parse(a1, a2) -- Line: 111; upvalues: State (val), Scanner (val), SourceLines (val)
    local _state, v1
    table.insert(a1._paragraphLines, a2)

    if a1._state == State.PARAGRAPH then
        return
    end

    local v2 = Scanner.of(SourceLines.of(a2))
    local v3 = a1

    while v2:hasNext() do
        v1 = nil
        _state = v3._state

        if _state == State.START_DEFINITION then
            v1 = v3:startDefinition(v2)
        elseif _state == State.LABEL then
            v1 = v3:label(v2)
        elseif _state == State.DESTINATION then
            v1 = v3:destination(v2)
        elseif _state == State.START_TITLE then
            v1 = v3:startTitle(v2)
        elseif _state ~= State.TITLE then
            error((("Unknown parsing state: %*"):format(_state)))
        else
            v1 = v3:title(v2)
        end

        if not v1 then
            v3._state = State.PARAGRAPH
            v3:finishReference()

            return
        end
    end
end

function u44.addSourceSpan(a1, a2) -- Line: 148
    table.insert(a1._sourceSpans, a2)
end

function u44.getParagraphLines(a1) -- Line: 153; upvalues: SourceLines (val)
    return SourceLines.ofList(a1._paragraphLines)
end

function u44.getParagraphSourceSpans(a1) -- Line: 157
    return a1._sourceSpans
end

function u44.getDefinitions(a1) -- Line: 161
    a1:finishReference()
    return a1._definitions
end

function u44.getState(a1) -- Line: 166
    return a1._state
end

local function removeLast(a1, a2) -- Line: 170; types: a1: number, a2: table
    if #a2 <= a1 then
        table.clear(a2)
        return
    end

    local v1 = a1 - 1

    for i = 0, v1 do
        table.remove(a2)
    end
end

function u44.removeLines(a1, a2) -- Line: 180; upvalues: removeLast (val); types: a2: number
    local _sourceSpans = a1._sourceSpans
    local v1 = table.freeze(
        table.move(
            _sourceSpans,
            math.max(#_sourceSpans - a2, 0) + 1,
            #_sourceSpans,
            1,
            {}
        )
    )

    removeLast(a2, a1._paragraphLines)
    removeLast(a2, _sourceSpans)

    return v1
end

function u44:startDefinition(a2) -- Line: 189; upvalues: State (val)
    self:finishReference()
    a2:whitespace()

    if not a2:nextChar(91) then
        return false
    end

    self._state = State.LABEL
    local v1 = {}
    self._label = v1

    if not a2:hasNext() then
        table.insert(v1, "\n")
    end

    return true
end

local function codePointCount(a1) -- Line: 212; upvalues: gsub (val); types: a1: string
    local v1
    _, v1 = gsub(a1, "[^€-¿]", "")

    return v1
end

function u44:label(a2) -- Line: 217; upvalues: LinkScanner (val), gsub (val), Escaping (val), State (val)
    local v1
    local v2 = a2:position()

    if not LinkScanner.scanLinkLabelContent(a2) then
        return false
    end

    local _label = self._label
    table.insert(_label, (a2:getSource(v2, (a2:position())):getContent()))

    if not a2:hasNext() then
        table.insert(_label, "\n")
        return true
    end

    if not a2:nextChar(93) or not a2:nextChar(58) then
        return false
    end

    local v3 = table.concat(_label)
    _, v1 = gsub(v3, "[^€-¿]", "")

    if v1 > 999 or Escaping.normalizeLabelContent(v3) == "" then
        return false
    end

    self._state = State.DESTINATION
    a2:whitespace()

    return true
end

function u44:destination(a2) -- Line: 258; upvalues: LinkScanner (val), byte (val), sub (val), State (val)
    a2:whitespace()

    local v1 = a2:position()

    if not LinkScanner.scanLinkDestination(a2) then
        return false
    end

    local v2 = a2:getSource(v1, (a2:position())):getContent()
    self._destination = if byte(v2, 1) ~= 60 then v2 else sub(v2, 2, #v2 - 1)
    local v3 = a2:whitespace()

    if not a2:hasNext() then
        self._referenceValid = true
        table.clear(self._paragraphLines)

        self._state = State.START_TITLE

        return true
    end

    if v3 == 0 then
        return false
    end

    self._state = State.START_TITLE

    return true
end

function u44:startTitle(a2) -- Line: 285; upvalues: State (val)
    a2:whitespace()

    if not a2:hasNext() then
        self._state = State.START_DEFINITION
        return true
    end

    self._titleDelimiter = 0
    local v1 = a2:peek()

    if v1 == 34 or v1 == 39 then
        self._titleDelimiter = v1
    elseif v1 == 40 then
        self._titleDelimiter = 41
    end

    if self._titleDelimiter == 0 then
        self._state = State.START_DEFINITION
    else
        self._state = State.TITLE
        local v2 = {}
        self._title = v2

        a2:next()

        if not a2:hasNext() then
            table.insert(v2, "\n")
        end
    end

    return true
end

function u44:title(a2) -- Line: 315; upvalues: LinkScanner (val), State (val)
    local v1 = a2:position()

    if not LinkScanner.scanLinkTitleContent(a2, self._titleDelimiter) then
        self._title = nil
        return false
    end

    local _title = self._title
    table.insert(_title, (a2:getSource(v1, (a2:position())):getContent()))

    if not a2:hasNext() then
        table.insert(_title, "\n")
        return true
    end

    a2:next()
    a2:whitespace()

    if a2:hasNext() then
        self._title = nil
        return false
    end

    self._referenceValid = true
    table.clear(self._paragraphLines)

    self._state = State.START_DEFINITION

    return true
end

function u44:finishReference() -- Line: 350; upvalues: Escaping (val), Nodes (val)
    if not self._referenceValid then
        return
    end

    local v1 = Escaping.unescapeString(self._destination)
    local v2 = if self._title == nil then
        nil
    else
        Escaping.unescapeString(table.concat(self._title))
    local v3 = Nodes.LinkReferenceDefinition(table.concat(self._label), v1, v2)

    v3:setSourceSpans(self._sourceSpans)
    table.clear(self._sourceSpans)
    table.insert(self._definitions, v3)

    self._label = nil
    self._referenceValid = false
    self._destination = nil
    self._title = nil
end

return u44