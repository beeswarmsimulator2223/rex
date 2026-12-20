-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.strikethrough.StrikethroughExtension
-- Decompile time: 1.98 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.Extension)

local StrikethroughDelimiterProcessor = require(CommonMark.ext.gfm.strikethrough.internal.StrikethroughDelimiterProcessor)
local u15 = {}
local u16 = {}
u16.__index = u16

local function new(a1) -- Line: 57; upvalues: StrikethroughDelimiterProcessor (val), CommonMark (val)
    local _requireTwoTildes = a1._requireTwoTildes
    return {
        extendParser = function(a1) -- Line: 60; upvalues: StrikethroughDelimiterProcessor (upval), _requireTwoTildes (val)
            a1:customDelimiterProcessor((StrikethroughDelimiterProcessor.new(_requireTwoTildes)))
        end,
        extendHtmlRenderer = function(a1) -- Line: 63; upvalues: CommonMark (upval)
            local StrikethroughHtmlNodeRenderer = require(CommonMark.ext.gfm.strikethrough.internal.StrikethroughHtmlNodeRenderer)
            a1:nodeRendererFactory({
                create = function(a1, a2) -- Line: 72; upvalues: StrikethroughHtmlNodeRenderer (val)
                    return StrikethroughHtmlNodeRenderer.new(a2)
                end,
            })
        end,
    }
end

function u15.create() -- Line: 82; upvalues: u15 (val)
    return u15.builder():build()
end

function u15.builder() -- Line: 86; upvalues: u16 (val)
    return u16.new()
end

function u16.new() -- Line: 92; upvalues: u16 (val)
    return (setmetatable(
        {_requireTwoTildes = false},
        u16
    ))
end

function u16.requireTwoTildes(a1, a2) -- Line: 99; types: a2: boolean
    a1._requireTwoTildes = a2
    return a1
end

function u16.build(a1) -- Line: 104; upvalues: new (val)
    return (new(a1))
end

u15.Builder = u16

return u15