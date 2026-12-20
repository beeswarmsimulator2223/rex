-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.Mention.MentionHtmlNodeRenderer
-- Decompile time: 0.98 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)

require(script.Parent.Mention)

local LinkedHashMap = CommonMark.Renderer.Html.LinkedHashMap
local u17 = {}
u17.__index = u17

function u17.new(a1) -- Line: 30; upvalues: u17 (val)
    return (setmetatable(
        {_context = a1, _html = a1:getWriter()},
        u17
    ))
end

function u17.getNodeTypes(a1) -- Line: 34
    return {"Mention"}
end

function u17.render(a1, a2) -- Line: 38; upvalues: LinkedHashMap (val)
    local v1 = LinkedHashMap.new()
    v1:put("id", a2.id)

    if a2.name ~= nil then
        v1:put("name", a2.name)
    end

    a1._html:tag("mention", (a1._context:extendAttributes(a2, "mention", v1)))
    a1._html:tag("/mention")
end

return u17