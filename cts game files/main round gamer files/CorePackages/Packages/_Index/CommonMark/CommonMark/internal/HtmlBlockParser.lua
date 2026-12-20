-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.HtmlBlockParser
-- Decompile time: 18.59 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local AsciiMatcher = require(CommonMark.text.AsciiMatcher)
local BlockContent = require(CommonMark.internal.BlockContent)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.parser.block.BlockParserFactory)

local BlockStart = require(CommonMark.parser.block.BlockStart)
require(CommonMark.text.CharMatcher)

local HtmlInlineParser = require(CommonMark.internal.inline.HtmlInlineParser)
require(CommonMark.parser.block.MatchedBlockParser)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)

local Scanner = require(CommonMark.parser.beta.Scanner)
local SourceLine = require(CommonMark.parser.SourceLine)
local byte = string.byte
local find = string.find
local gsub = string.gsub
local lower = string.lower
local sub = string.sub

local function isWhitespace(a1) -- Line: 50; types: a1: number?
    local v1 = true

    if a1 ~= 32 then
        v1 = true

        if a1 ~= 9 then
            v1 = true

            if a1 ~= 10 then
                v1 = true

                if a1 ~= 11 then
                    v1 = true

                    if a1 ~= 12 then
                        v1 = a1 == 13
                    end
                end
            end
        end
    end

    return v1
end

local u71 = {
    ["\n"] = true,
    ["\r"] = true,
    ["\r\n"] = true,
    [""] = true,
    [" "] = true,
    [" "] = true,
}

local function isDollar(a1, a2)
    -- Line: 65
    -- upvalues: byte (val), u71 (val), sub (val)
    -- types: a1: string, a2: number
    if a2 == #a1 then
        return true
    end

    if byte(a1, a2 + 1) == 10 and a2 > 0 and byte(a1, a2 - 1 + 1) == 13 then
        return false
    end

    return u71[sub(a1, a2 + 1)] == true
end

local function nameAt(a1, a2)
    -- Line: 78
    -- upvalues: find (val), lower (val), sub (val)
    -- types: a1: string, a2: number
    local v1
    _, v1 = find(a1, "^[A-Za-z0-9]*", a2 + 1)

    return (lower((sub(a1, a2 + 1, v1)))), v1
end

local u80 = {script = true, pre = true, style = true, textarea = true}
local u91 = {}

for i, j in {
    "address",
    "article",
    "aside",
    "base",
    "basefont",
    "blockquote",
    "body",
    "caption",
    "center",
    "col",
    "colgroup",
    "dd",
    "details",
    "dialog",
    "dir",
    "div",
    "dl",
    "dt",
    "fieldset",
    "figcaption",
    "figure",
    "footer",
    "form",
    "frame",
    "frameset",
    "h1",
    "h2",
    "h3",
    "h4",
    "h5",
    "h6",
    "head",
    "header",
    "hr",
    "html",
    "iframe",
    "legend",
    "li",
    "link",
    "main",
    "menu",
    "menuitem",
    "nav",
    "noframes",
    "ol",
    "optgroup",
    "option",
    "p",
    "param",
    "search",
    "section",
    "summary",
    "table",
    "tbody",
    "td",
    "tfoot",
    "th",
    "thead",
    "title",
    "tr",
    "track",
    "ul",
} do
    u91[j] = true
end

local u186 = (AsciiMatcher.builder():range(65, 90)):range(97, 122):build()
local u200 = (AsciiMatcher.builder():range(0, 32)):anyOf("\"'=<>`"):build()
local u206 = {}
local v1 = {
    opener = function(a1)
        -- Line: 93
        -- upvalues: byte (val), find (val), lower (val), sub (val), u80 (val), u71 (val)
        -- types: a1: string
        local v1

        if byte(a1, 1) ~= 60 then
            return false
        end

        _, v1 = find(a1, "^[A-Za-z0-9]*", 2)
        local v2 = v1

        if not u80[lower((sub(a1, 2, v1)))] then
            return false
        end

        local v3 = byte(a1, v2 + 1)
        v1 = true

        if v3 ~= 32 then
            v1 = true

            if v3 ~= 9 then
                v1 = true

                if v3 ~= 10 then
                    v1 = true

                    if v3 ~= 11 then
                        v1 = true

                        if v3 ~= 12 then
                            v1 = v3 == 13
                        end
                    end
                end
            end
        end

        if not v1 then
            v1 = true

            if v3 ~= 62 then
                if v2 == #a1 then
                    return true
                end

                if byte(a1, v2 + 1) == 10 and v2 > 0 and byte(a1, v2 - 1 + 1) == 13 then
                    return false
                end

                v1 = u71[sub(a1, v2 + 1)] == true
            end
        end

        return v1
    end,
    closer = function(a1) -- Line: 106; upvalues: lower (val), find (val); types: a1: string
        local v1 = lower(a1)
        local v2 = true

        if find(v1, "</script>", 1, true) == nil then
            v2 = true

            if find(v1, "</pre>", 1, true) == nil then
                v2 = true

                if find(v1, "</style>", 1, true) == nil then
                    v2 = find(v1, "</textarea>", 1, true) ~= nil
                end
            end
        end

        return v2
    end,
}
local v2 = {
    opener = function(a1) -- Line: 115; upvalues: sub (val); types: a1: string
        return sub(a1, 1, 4) == "<!--"
    end,
    closer = function(a1) -- Line: 120; upvalues: find (val); types: a1: string
        return find(a1, "-->", 1, true) ~= nil
    end,
}
local v3 = {
    opener = function(a1) -- Line: 125; upvalues: sub (val); types: a1: string
        return sub(a1, 1, 2) == "<?"
    end,
    closer = function(a1) -- Line: 130; upvalues: find (val); types: a1: string
        return find(a1, "?>", 1, true) ~= nil
    end,
}
local v4 = {
    opener = function(a1) -- Line: 135; upvalues: find (val); types: a1: string
        return find(a1, "^<![A-Z]") ~= nil
    end,
    closer = function(a1) -- Line: 140; upvalues: find (val); types: a1: string
        return find(a1, ">", 1, true) ~= nil
    end,
}
local v5 = {
    opener = function(a1) -- Line: 145; upvalues: sub (val); types: a1: string
        return sub(a1, 1, 9) == "<![CDATA["
    end,
    closer = function(a1) -- Line: 150; upvalues: find (val); types: a1: string
        return find(a1, "]]>", 1, true) ~= nil
    end,
}
local v6 = {
    opener = function(a1)
        -- Line: 241
        -- upvalues: byte (val), find (val), lower (val), sub (val), u91 (val), u71 (val)
        -- types: a1: string
        local v1, v2

        if byte(a1, 1) ~= 60 then
            return false
        end

        _, v2 = find(a1, "^[A-Za-z0-9]*", (if byte(a1, 2) ~= 47 then 1 else 2) + 1)
        local v3 = v2

        if not u91[lower((sub(a1, v1 + 1, v2)))] then
            return false
        end

        local v4 = byte(a1, v3 + 1)
        v2 = true

        if v4 ~= 32 then
            v2 = true

            if v4 ~= 9 then
                v2 = true

                if v4 ~= 10 then
                    v2 = true

                    if v4 ~= 11 then
                        v2 = true

                        if v4 ~= 12 then
                            v2 = v4 == 13
                        end
                    end
                end
            end
        end

        if not v2 then
            v2 = true

            if v4 ~= 62 then
                if v4 == 47 and byte(a1, v3 + 1 + 1) == 62 then
                    return true
                end

                if v3 == #a1 then
                    return true
                end

                if byte(a1, v3 + 1) == 10 and v3 > 0 and byte(a1, v3 - 1 + 1) == 13 then
                    return false
                end

                v2 = u71[sub(a1, v3 + 1)] == true
            end
        end

        return v2
    end,
}
local v7 = {
    opener = function(a1)
        -- Line: 282
        -- upvalues: byte (val), find (val), gsub (val), Scanner (val), SourceLine (val), u186 (val)
        -- upvalues: HtmlInlineParser (val), u200 (val), u71 (val), sub (val)
        -- types: a1: string
        local v1

        if byte(a1, 1) ~= 60 then
            return false
        end

        local v2 = Scanner.new(
            {
                SourceLine.of(if find(a1, "\000", 1, true) == nil then a1 else gsub(a1, "%z", "\001"), nil),
            },
            0,
            1
        )
        local v3 = v2:peek()

        if not (if not u186:matches(v3) then
            if v3 ~= 47 then false else HtmlInlineParser.tryClosingTag(v2)
        else
            HtmlInlineParser.tryOpenTag(v2, u200)) then
            return false
        end

        v2:whitespace()

        local index = v2:position().index

        if index == #v1 then
            return true
        end

        if byte(v1, index + 1) == 10 and index > 0 and byte(v1, index - 1 + 1) == 13 then
            return false
        end

        return u71[sub(v1, index + 1)] == true
    end,
}
u206[1] = v1
u206[2] = v2
u206[3] = v3
u206[4] = v4
u206[5] = v5
u206[6] = v6
u206[7] = v7
v3 = {__index = AbstractBlockParser}
local u228 = setmetatable(
    {},
    v3
)
u228.__index = u228

function u228.new(a1) -- Line: 339; upvalues: Nodes (val), BlockContent (val), u228 (val); types: a1: function?
    return (setmetatable(
        {
            _finished = false,
            _block = Nodes.HtmlBlock(),
            _closingPattern = a1,
            _content = BlockContent.new(),
        },
        u228
    ))
end

function u228:getBlock() -- Line: 348
    return self._block
end

function u228.tryContinue(a1, a2) -- Line: 352; upvalues: BlockContinue (val)
    if a1._finished then
        return BlockContinue.none()
    end

    if a2:isBlank() and a1._closingPattern == nil then
        return BlockContinue.none()
    end

    return BlockContinue.atIndex(a2:getIndex())
end

function u228.addLine(a1, a2) -- Line: 367
    a1._content:add((a2:getContent()))

    local _closingPattern = a1._closingPattern

    if _closingPattern ~= nil and _closingPattern(a2:getContent()) then
        a1._finished = true
    end
end

function u228.closeBlock(a1) -- Line: 376
    a1._block.literal = a1._content:getString()
    a1._content = nil
end

local u237 = {}
u237.__index = u237

function u237.new() -- Line: 386; upvalues: u237 (val)
    return (setmetatable(
        {},
        u237
    ))
end

function u237.tryStart(a1, a2, a3)
    -- Line: 390
    -- upvalues: byte (val), u206 (val), sub (val), BlockStart (val), u228 (val)
    local v1 = a2:getNextNonSpaceIndex()
    local v2 = a2:getLine():getContent()

    if (a2:getIndent()) < 4 and byte(v2, v1 + 1) == 60 then
        local closer, opener
        local v3, v4 = a3, a2

        for i = 1, 7 do
            if i == 7 then
                if v3:getMatchedBlockParser():getBlock().kind ~= "Paragraph"
                    and not v4:getActiveBlockParser():canHaveLazyContinuationLines() then
                    opener = u206[i].opener
                    closer = u206[i].closer

                    if opener((sub(v2, v1 + 1))) then
                        return (BlockStart.of((u228.new(closer)))):atIndex((v4:getIndex()))
                    end
                end

                continue
            end

            opener = u206[i].opener
            closer = u206[i].closer

            if opener((sub(v2, v1 + 1))) then
                return (BlockStart.of((u228.new(closer)))):atIndex((v4:getIndex()))
            end
        end
    end

    return BlockStart.none()
end

u228.Factory = u237
u228._BLOCK_PATTERNS = u206

return u228