-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.inline.HtmlInlineParser
-- Decompile time: 9.81 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AsciiMatcher = require(CommonMark.text.AsciiMatcher)

require(CommonMark.text.CharMatcher)
require(CommonMark.parser.beta.InlineContentParser)
require(CommonMark.parser.beta.InlineContentParserFactory)
require(CommonMark.parser.beta.InlineParserState)

local Nodes = require(CommonMark.node.Nodes)
local ParsedInline = require(CommonMark.parser.beta.ParsedInline)

require(CommonMark.parser.beta.Position)
require(CommonMark.parser.beta.Scanner)

local byte = string.byte
local u48 = {}
u48.__index = u48
local u63 = (AsciiMatcher.builder():range(65, 90)):range(97, 122):build()
local u78 = (u63:newBuilder():range(48, 57)):c(45):build()
local u92 = (u63:newBuilder():c(95)):c(58):build()
local u111 = ((u92:newBuilder():range(48, 57)):c(46)):c(45):build()
local u164 = (((((((((((AsciiMatcher.builder():c(32)):c(9)):c(10)):c(11)):c(12)):c(13)):c(34)):c(39)):c(61)):c(60)):c(62)):c(96):build()

local function htmlInline(a1, a2) -- Line: 90; upvalues: Nodes (val), ParsedInline (val)
    local v1 = a2:getSource(a1, (a2:position())):getContent()
    local v2 = Nodes.HtmlInline()
    v2.literal = v1

    return ParsedInline.of(v2, a2:position())
end

local function tryOpenTag(a1, a2) -- Line: 99; upvalues: u78 (val), u92 (val), u111 (val)
    local v1, v2
    a1:next()
    a1:match(u78)

    local v3 = 1 <= (a1:whitespace())
    local v4 = a1

    while v3 do
        if not (1 <= (v4:match(u92))) then
            break
        end

        v4:match(u111)

        v3 = 1 <= (v4:whitespace())

        if v4:nextChar(61) then
            v4:whitespace()

            v2 = v4:peek()

            if v2 == 39 then
                v4:next()

                if (v4:findChar(39)) < 0 then
                    return false
                end

                v4:next()
            elseif v2 ~= 34 then
                if (v4:findMatcher(v1)) <= 0 then
                    return false
                end
            else
                v4:next()

                if (v4:findChar(34)) < 0 then
                    return false
                end

                v4:next()
            end

            v3 = 1 <= (v4:whitespace())
        end
    end

    v4:nextChar(47)

    return v4:nextChar(62)
end

function u48.new() -- Line: 156; upvalues: u48 (val)
    return (setmetatable(
        {
            _noProcessingInstructionEnd = false,
            _noCommentEnd = false,
            _noCdataEnd = false,
            _noDeclarationEnd = false,
        },
        u48
    ))
end

function u48.tryParse(a1, a2)
    -- Line: 166
    -- upvalues: u63 (val), tryOpenTag (val), u164 (val), htmlInline (val), u78 (val), u63 (val), ParsedInline (val)
    local v1 = a2:scanner()
    local v2 = v1:position()

    v1:next()

    local v3 = v1:peek()

    if u63:matches(v3) then
        if tryOpenTag(v1, u164) then
            return htmlInline(v2, v1)
        end

        return ParsedInline.none()
    end

    if v3 == 47 then
        local v4
        v1:next()

        if not (1 <= (v1:match(u63))) then
            v4 = false
        else
            v1:match(u78)
            v1:whitespace()

            v4 = v1:nextChar(62)
        end

        if v4 then
            return htmlInline(v2, v1)
        end

        return ParsedInline.none()
    end

    if v3 == 63 then
        if a1:tryProcessingInstruction(v1) then
            return htmlInline(v2, v1)
        end

        return ParsedInline.none()
    end

    if v3 == 33 then
        v1:next()

        v3 = v1:peek()

        if v3 ~= 45 then
            if v3 ~= 91 then
                if u63:matches(v3) and a1:tryDeclaration(v1) then
                    return htmlInline(v2, v1)
                end
            elseif a1:tryCdata(v1) then
                return htmlInline(v2, v1)
            end
        elseif a1:tryComment(v1) then
            return htmlInline(v2, v1)
        end
    end

    return ParsedInline.none()
end

function u48:tryProcessingInstruction(a2) -- Line: 207
    local v1

    if self._noProcessingInstructionEnd then
        return false
    end

    a2:next()

    while true do
        if (a2:findChar(63)) <= 0 then
            break
        end

        a2:next()

        if a2:nextChar(62) then
            return true
        end
    end

    self._noProcessingInstructionEnd = v1 < 0

    return false
end

function u48:tryComment(a2) -- Line: 234
    if self._noCommentEnd then
        return false
    end

    a2:next()

    if not a2:nextChar(45) then
        return false
    end

    if not a2:nextChar(62) and not a2:nextString("->") then
        while true do
            if not (0 <= (a2:findChar(45))) then
                break
            end

            if a2:nextString("-->") then
                return true
            end

            a2:next()
        end

        self._noCommentEnd = true

        return false
    end

    return true
end

function u48:tryCdata(a2) -- Line: 268
    if self._noCdataEnd then
        return false
    end

    a2:next()

    if a2:nextString("CDATA[") then
        while true do
            if not (0 <= (a2:findChar(93))) then
                break
            end

            if a2:nextString("]]>") then
                return true
            end

            a2:next()
        end

        self._noCdataEnd = true
    end

    return false
end

function u48:tryDeclaration(a2) -- Line: 294; upvalues: u63 (val)
    if self._noDeclarationEnd then
        return false
    end

    a2:match(u63)

    if (a2:whitespace()) <= 0 then
        return false
    end

    if 0 <= (a2:findChar(62)) then
        a2:next()
        return true
    end

    self._noDeclarationEnd = true

    return false
end

local u174 = {}
u174.__index = u174

function u174.new() -- Line: 316; upvalues: u174 (val)
    return (setmetatable(
        {},
        u174
    ))
end

function u174.getTriggerCharacters(a1) -- Line: 320
    return {[60] = true}
end

function u174.create(a1) -- Line: 324; upvalues: u48 (val)
    return u48.new()
end

u48.Factory = u174
u48.tryOpenTag = tryOpenTag

function u48.tryClosingTag(a1) -- Line: 142; upvalues: u63 (val), u78 (val)
    a1:next()

    if not (1 <= (a1:match(u63))) then
        return false
    end

    a1:match(u78)
    a1:whitespace()

    return a1:nextChar(62)
end

return u48