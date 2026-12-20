-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.tables.TablesExtension
-- Decompile time: 2.18 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.Extension)

local TableBlockParser = require(CommonMark.ext.gfm.tables.internal.TableBlockParser)
local u15 = {DEFAULT_MAX_CELLS = 1000000}
local u16 = {}
u16.__index = u16

local function new(a1) -- Line: 50; upvalues: TableBlockParser (val), CommonMark (val)
    local _maxCells = a1._maxCells
    return {
        extendParser = function(a1) -- Line: 53; upvalues: TableBlockParser (upval), _maxCells (val)
            a1:customBlockParserFactory((TableBlockParser.Factory.new(_maxCells)))
        end,
        extendHtmlRenderer = function(a1) -- Line: 56; upvalues: CommonMark (upval)
            local TableHtmlNodeRenderer = require(CommonMark.ext.gfm.tables.internal.TableHtmlNodeRenderer)
            a1:nodeRendererFactory({
                create = function(a1, a2) -- Line: 63; upvalues: TableHtmlNodeRenderer (val)
                    return TableHtmlNodeRenderer.new(a2)
                end,
            })
        end,
    }
end

function u15.create() -- Line: 73; upvalues: u15 (val)
    return u15.builder():build()
end

function u15.builder() -- Line: 78; upvalues: u16 (val)
    return u16.new()
end

function u16.new() -- Line: 84; upvalues: u16 (val)
    return (setmetatable(
        {_maxCells = 1000000},
        u16
    ))
end

function u16.maxCells(a1, a2) -- Line: 92; types: a2: number?
    a1._maxCells = a2
    return a1
end

function u16.build(a1) -- Line: 97; upvalues: new (val)
    return (new(a1))
end

u15.Builder = u16

return u15