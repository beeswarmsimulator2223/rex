-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark
-- Decompile time: 7.12 ms

local _script = script
local AbstractBlockParser = require(_script.parser.block.AbstractBlockParser)
local AbstractVisitor = require(_script.node.AbstractVisitor)
local ApiOptions = require(_script.internal.port.ApiOptions)
local AsciiMatcher = require(_script.text.AsciiMatcher)
local AutolinkInlineParser = require(_script.internal.inline.AutolinkInlineParser)
local BlockContinue = require(_script.parser.block.BlockContinue)

require(_script.parser.block.BlockParser)
require(_script.parser.block.BlockParserFactory)

local BlockQuoteParser = require(_script.internal.BlockQuoteParser)
local BlockStart = require(_script.parser.block.BlockStart)

require(_script.text.CharMatcher)

local Characters = require(_script.text.Characters)
local CustomBlock = require(_script.node.CustomBlock)
local CustomNode = require(_script.node.CustomNode)

require(_script.parser.delimiter.DelimiterProcessor)
require(_script.parser.delimiter.DelimiterRun)

local EmphasisDelimiterProcessor = require(_script.internal.inline.EmphasisDelimiterProcessor)
require(_script.Extension)
require(_script.parser.IncludeSourceSpans)
require(_script.parser.beta.InlineContentParser)
require(_script.parser.beta.InlineContentParserFactory)
require(_script.parser.InlineParser)
require(_script.parser.InlineParserContext)
require(_script.parser.beta.InlineParserState)
require(_script.parser.beta.LinkInfo)
require(_script.parser.beta.LinkProcessor)

local LinkResult = require(_script.parser.beta.LinkResult)
local LinkedHashMap = require(_script.internal.port.LinkedHashMap)

require(_script.parser.block.MatchedBlockParser)

local Nodes = require(_script.node.Nodes)
local ParsedInline = require(_script.parser.beta.ParsedInline)

require(_script.parser.block.ParserState)
require(_script.parser.beta.Position)

local Scanner = require(_script.parser.beta.Scanner)
local SourceLine = require(_script.parser.SourceLine)
local SourceLines = require(_script.parser.SourceLines)
local SourceSpan = require(_script.node.SourceSpan)
local SourceSpans = require(_script.node.SourceSpans)
local StrikethroughExtension = require(_script.ext.gfm.strikethrough.StrikethroughExtension)

require(_script.ext.gfm.tables.TableBlock)
require(_script.ext.gfm.tables.TableBody)

local TableCell = require(_script.ext.gfm.tables.TableCell)
require(_script.ext.gfm.tables.TableHead)
require(_script.ext.gfm.tables.TableRow)

local TablesExtension = require(_script.ext.gfm.tables.TablesExtension)
require(_script.node.Visitor)

return {
    Node = table.freeze({
        AbstractVisitor = AbstractVisitor,
        CustomBlock = CustomBlock,
        CustomNode = CustomNode,
        Nodes = Nodes,
        SourceSpan = SourceSpan,
        SourceSpans = SourceSpans,
    }),
    Parser = table.freeze({
        SourceLine = SourceLine,
        SourceLines = SourceLines,
        Beta = table.freeze({LinkResult = LinkResult, ParsedInline = ParsedInline, Scanner = Scanner}),
        Block = table.freeze({
            AbstractBlockParser = AbstractBlockParser,
            BlockContinue = BlockContinue,
            BlockStart = BlockStart,
        }),
        Delimiter = table.freeze({EmphasisLikeDelimiterProcessor = EmphasisDelimiterProcessor}),
    }),
    Renderer = table.freeze({
        Html = (function(a1, a2) -- Line: 178; types: a2: table
            local u4 = table.clone(a1)

            local function member(a1) -- Line: 180; upvalues: u4 (val), a2 (val); types: a1: string
                local v1 = u4[a1]

                if v1 == nil and a2[a1] ~= nil then
                    u4[a1] = (a2[a1]())
                end

                return v1
            end

            local v1 = table.freeze({
                __index = function(a1, a2_2) -- Line: 191; upvalues: u4 (val), a2 (val)
                    local v1 = u4[a2_2]

                    if v1 == nil and a2[a2_2] ~= nil then
                        u4[a2_2] = (a2[a2_2]())
                    end

                    return v1
                end,
                __iter = function() -- Line: 194; upvalues: a2 (val), u4 (val)
                    local v1

                    for i in a2 do
                        if u4[i] == nil and a2[i] ~= nil then
                            v1 = a2[i]()
                            u4[i] = v1
                        end
                    end

                    return next, u4
                end,
            })

            setmetatable(a1, v1)
            table.freeze(a1)

            return a1
        end)(
            {LinkedHashMap = LinkedHashMap},
            {
                DefaultUrlSanitizer = function() -- Line: 221; upvalues: _script (val)
                    return require(_script.renderer.html.DefaultUrlSanitizer)
                end,
            }
        ),
    }),
    Text = table.freeze({AsciiMatcher = AsciiMatcher, Characters = Characters}),
    Ext = table.freeze({
        Gfm = table.freeze({
            Strikethrough = table.freeze({StrikethroughExtension = StrikethroughExtension}),
            Tables = table.freeze({TableCell = TableCell, TablesExtension = TablesExtension}),
        }),
    }),
    Internal = table.freeze({AutolinkInlineParser = AutolinkInlineParser, BlockQuoteParser = BlockQuoteParser}),
    parse = function(a1, a2) -- Line: 252; upvalues: ApiOptions (val); types: a1: string
        return ApiOptions.getParser(a2):parse(a1)
    end,
    renderHtml = function(a1, a2) -- Line: 258; upvalues: ApiOptions (val)
        return ApiOptions.getHtmlRenderer(a2):render(a1)
    end,
}