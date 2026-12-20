-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.loadRecycledInlineLayout
-- Decompile time: 0.54 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Types)

local u9 = false

return function() -- Line: 11; upvalues: Parent (val), u9 (ref)
    local RecycledInlineLayout = require(Parent.RecycledInlineLayout)

    if RecycledInlineLayout.isSupported then
        return RecycledInlineLayout
    end

    if not u9 then
        u9 = true
        warn("MarkdownViewer: RecycledInlineLayout needs FFlagViewRecyclerReact08; using the old InlineLayout.")
    end

    return nil
end