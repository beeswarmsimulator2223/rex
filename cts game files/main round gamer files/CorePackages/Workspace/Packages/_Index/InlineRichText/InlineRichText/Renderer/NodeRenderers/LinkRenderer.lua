-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.NodeRenderers.LinkRenderer
-- Decompile time: 2.77 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local Cryo = require(Parent.Cryo)
local InlineLayout = require(Parent.InlineLayout)
local TextElement = InlineLayout.Components.InlineLayoutElements.TextElement
local LinkElement = InlineLayout.Components.InlineLayoutElements.LinkElement
local LinkBehavior = require(InlineRichText.Enums.LinkBehavior)
local InlineCustomRenderer = require(InlineRichText.Renderer.NodeRenderers.InlineCustomRenderer)

require(InlineRichText.Types)

return function(a1, a2)
    -- Line: 13
    -- upvalues: Cryo (val), LinkBehavior (val), InlineCustomRenderer (val), TextElement (val), LinkElement (val)
    local u2 = {showUnderline = true, textStyle = a2.styles.textStyle}
    local u14 = Cryo.Dictionary.union(
        u2,
        a2.nodeProps or {}
    )
    local u18 = a1.attributes.href or ""
    local u23 = a2.linker.evaluateLinkBehavior(u18)

    if u23 == LinkBehavior.Hide then
        return {}
    end

    if u23 == LinkBehavior.Disable then
        return InlineCustomRenderer(
            Cryo.Dictionary.join(
                a1,
                {name = "TEXT_SPAN"}
            ),
            a2
        )
    end

    local v1 = a2.processChildren(a1, a2)
    local v2 = Cryo.List.map(
        v1,
        function(a1, a2_2) -- Line: 30; upvalues: TextElement (upval), u14 (val), Cryo (upval), a2 (val), u2 (val)
            local new = TextElement.new
            local v1 = {LayoutOrder = a2_2}
            local engineTags = if not u14.showUnderline then
                a1.engineTags
            else
                Cryo.List.join(
                    {{name = "u", attributes = {}}},
                    a1.engineTags
                )
            v1.EngineTags = engineTags
            v1.Text = a1.text
            v1.fontStyle = a2.styles.fontStyle
            v1.textStyle = Cryo.Dictionary.union(u2.textStyle, u14.textStyle)

            return new(v1)
        end
    )

    if #v2 > 0 then
        return {
            LinkElement.new(
                v2,
                {
                    onActivated = function() -- Line: 44; upvalues: a2 (val), u18 (val), u23 (val)
                        a2.linker.onActivated({url = u18, linkBehavior = u23})
                    end,
                }
            ),
        }
    end

    return {}
end