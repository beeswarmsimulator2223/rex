-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.FormattingTags.FormattingTagHtmlNodeRenderer
-- Decompile time: 1.43 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)

require(script.Parent.FormattingTag)

local LinkedHashMap = CommonMark.Renderer.Html.LinkedHashMap
local u19 = table.freeze({b = "strong", i = "em", u = "u", s = "del"})
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 38; upvalues: u20 (val)
    return (setmetatable(
        {_context = a1, _html = a1:getWriter()},
        u20
    ))
end

function u20.getNodeTypes(a1) -- Line: 42
    return {"FormattingTag", "FormattingTagText"}
end

function u20:render(a2) -- Line: 46; upvalues: u19 (val), LinkedHashMap (val)
    if a2.kind == "FormattingTagText" then
        self._html:text(a2.literal)
        return
    end

    local v1 = u19[a2.tagName]
    self._html:tag(v1, (self._context:extendAttributes(a2, v1, (LinkedHashMap.of()))))
    self:renderChildren(a2)
    self._html:tag("/" .. v1)
end

function u20:renderChildren(a2) -- Line: 58
    local v1
    local v2 = a2:getFirstChild()

    while v2 ~= nil do
        v1 = v2:getNext()
        self._context:render(v2)

        v2 = v1
    end
end

return u20