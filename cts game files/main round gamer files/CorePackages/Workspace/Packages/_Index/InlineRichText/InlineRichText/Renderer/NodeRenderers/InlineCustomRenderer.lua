-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.NodeRenderers.InlineCustomRenderer
-- Decompile time: 0.80 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local u13 = (require(InlineRichText.Logger)):new(script.Name)

require(InlineRichText.Types)

local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 9; upvalues: u13 (val), Cryo (val)
    local v1 = a2.inlineCustomRenderers[a1.name]

    if v1 and typeof(v1) == "function" then
        local join = Cryo.Dictionary.join
        local v2 = {}
        local v3 = a2.nodeProps[a1.name] or {}
        v2.nodeProps = v3

        return v1(a1, join(a2, v2))
    end

    u13:warning((("Node %*: No custom renderer found. For custom tags, you must provide a renderer function in the renderers prop"):format(a1.name)))

    return {}
end