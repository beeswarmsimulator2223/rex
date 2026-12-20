-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.tables.internal.TableHtmlNodeRenderer
-- Decompile time: 5.27 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.renderer.html.HtmlNodeRendererContext)
require(CommonMark.renderer.html.HtmlWriter)

local LinkedHashMap = require(CommonMark.internal.port.LinkedHashMap)
require(CommonMark.node.Node)
require(CommonMark.ext.gfm.tables.TableBlock)
require(CommonMark.ext.gfm.tables.TableBody)
require(CommonMark.ext.gfm.tables.TableCell)
require(CommonMark.ext.gfm.tables.TableHead)

local TableNodeRenderer = require(CommonMark.ext.gfm.tables.internal.TableNodeRenderer)
require(CommonMark.ext.gfm.tables.TableRow)

local v1 = {__index = TableNodeRenderer}
local u64 = setmetatable(
    {},
    v1
)
u64.__index = u64
local u65 = {LEFT = "left", CENTER = "center", RIGHT = "right"}

function u64.new(a1) -- Line: 50; upvalues: u64 (val)
    return (setmetatable(
        {_htmlWriter = a1:getWriter(), _context = a1},
        u64
    ))
end

local function getAttributes(a1, a2, a3) -- Line: 55; upvalues: LinkedHashMap (val); types: a3: string
    return a1._context:extendAttributes(a2, a3, (LinkedHashMap.of()))
end

local function getCellAttributes(a1, a2, a3)
    -- Line: 62
    -- upvalues: LinkedHashMap (val), u65 (val)
    -- types: a3: string
    local alignment = a2.alignment

    if alignment == nil then
        return a1._context:extendAttributes(a2, a3, (LinkedHashMap.of()))
    end

    local v1 = LinkedHashMap.new()
    v1:put("align", u65[alignment])

    return a1._context:extendAttributes(a2, a3, v1)
end

function u64.renderBlock(a1, a2) -- Line: 77; upvalues: getAttributes (val)
    a1._htmlWriter:line()
    a1._htmlWriter:tag("table", (getAttributes(a1, a2, "table")))
    a1:renderChildren(a2)
    a1._htmlWriter:tag("/table")
    a1._htmlWriter:line()
end

function u64.renderHead(a1, a2) -- Line: 85; upvalues: getAttributes (val)
    a1._htmlWriter:line()
    a1._htmlWriter:tag("thead", (getAttributes(a1, a2, "thead")))
    a1:renderChildren(a2)
    a1._htmlWriter:tag("/thead")
    a1._htmlWriter:line()
end

function u64.renderBody(a1, a2) -- Line: 93; upvalues: getAttributes (val)
    a1._htmlWriter:line()
    a1._htmlWriter:tag("tbody", (getAttributes(a1, a2, "tbody")))
    a1:renderChildren(a2)
    a1._htmlWriter:tag("/tbody")
    a1._htmlWriter:line()
end

function u64.renderRow(a1, a2) -- Line: 101; upvalues: getAttributes (val)
    a1._htmlWriter:line()
    a1._htmlWriter:tag("tr", (getAttributes(a1, a2, "tr")))
    a1:renderChildren(a2)
    a1._htmlWriter:tag("/tr")
    a1._htmlWriter:line()
end

function u64.renderCell(a1, a2) -- Line: 109; upvalues: getCellAttributes (val)
    local v1 = if not a2.header then "td" else "th"
    a1._htmlWriter:line()
    a1._htmlWriter:tag(v1, (getCellAttributes(a1, a2, v1)))
    a1:renderChildren(a2)
    a1._htmlWriter:tag("/" .. v1)
    a1._htmlWriter:line()
end

function u64:renderChildren(a2) -- Line: 118
    local v1
    local v2 = a2:getFirstChild()

    while v2 ~= nil do
        v1 = v2:getNext()
        self._context:render(v2)

        v2 = v1
    end
end

return u64