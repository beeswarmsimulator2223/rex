-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.Tables.TablesExtension
-- Decompile time: 1.30 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Adapter.AdapterTypes)

local CommonMark = require(Parent.CommonMark)
local Rules = require(Markdown.Adapter.Rules)
local StreamingHeader = require(script.Parent.StreamingHeader)
local TableKind = require(script.Parent.TableKind)

return {
    MAX_CELLS = 10000,
    create = function() -- Line: 27; upvalues: CommonMark (val), TableKind (val), Rules (val), StreamingHeader (val)
        local v1 = CommonMark.Ext.Gfm.Tables.TablesExtension.builder():maxCells(10000):build()
        return table.freeze({
            extendParser = v1.extendParser,
            extendHtmlRenderer = v1.extendHtmlRenderer,
            extendAdapter = function(a1) -- Line: 33; upvalues: TableKind (upval), Rules (upval)
                a1:block(TableKind.TableBlock, (Rules.tableBlock(10000)))
            end,
            prepareSource = function(a1, a2, a3) -- Line: 36; upvalues: StreamingHeader (upval); types: a1: string
                if a2.isStreaming == true then
                    return (StreamingHeader.complete(a1, a3))
                end

                return a1
            end,
        })
    end,
}