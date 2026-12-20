-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.Underline.UnderlineHtmlNodeRenderer
-- Decompile time: 1.52 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local LinkedHashMap = (require(Parent.CommonMark)).Renderer.Html.LinkedHashMap
local u12 = {}
u12.__index = u12

function u12.new(a1) -- Line: 32; upvalues: u12 (val)
    return (setmetatable(
        {_context = a1, _html = a1:getWriter()},
        u12
    ))
end

function u12.getNodeTypes(a1) -- Line: 36
    return {"Underline"}
end

function u12:render(a2) -- Line: 40; upvalues: LinkedHashMap (val)
    self._html:tag("u", (self._context:extendAttributes(a2, "u", (LinkedHashMap.of()))))
    self:renderChildren(a2)
    self._html:tag("/u")
end

function u12:renderChildren(a2) -- Line: 47
    local v1
    local v2 = a2:getFirstChild()

    while v2 ~= nil do
        v1 = v2:getNext()
        self._context:render(v2)

        v2 = v1
    end
end

return u12