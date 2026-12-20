-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.strikethrough.internal.StrikethroughHtmlNodeRenderer
-- Decompile time: 1.77 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.renderer.html.HtmlNodeRendererContext)
require(CommonMark.renderer.html.HtmlWriter)

local LinkedHashMap = require(CommonMark.internal.port.LinkedHashMap)
require(CommonMark.node.Node)

local v1 = {
    __index = require(CommonMark.ext.gfm.strikethrough.internal.StrikethroughNodeRenderer),
}
local u34 = setmetatable(
    {},
    v1
)
u34.__index = u34

function u34.new(a1) -- Line: 29; upvalues: u34 (val)
    return (setmetatable(
        {_context = a1, _html = a1:getWriter()},
        u34
    ))
end

function u34:render(a2) -- Line: 34; upvalues: LinkedHashMap (val)
    self._html:tag("del", (self._context:extendAttributes(a2, "del", (LinkedHashMap.of()))))
    self:renderChildren(a2)
    self._html:tag("/del")
end

function u34:renderChildren(a2) -- Line: 41
    local v1
    local v2 = a2:getFirstChild()

    while v2 ~= nil do
        v1 = v2:getNext()
        self._context:render(v2)

        v2 = v1
    end
end

return u34