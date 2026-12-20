-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.NodeRenderers.EngineTagRenderer
-- Decompile time: 0.88 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local Cryo = require(Parent.Cryo)

require(InlineRichText.Types)

return function(a1, a2) -- Line: 7; upvalues: Cryo (val)
    local u2 = {name = a1.name, attributes = a1.attributes}
    return Cryo.List.map(
        a2.processChildren(a1, a2),
        function(a1) -- Line: 14; upvalues: Cryo (upval), u2 (val)
            return {
                text = a1.text,
                engineTags = Cryo.List.join(
                    a1.engineTags,
                    {u2}
                ),
            }
        end
    )
end