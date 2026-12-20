-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.NodeRenderers.IconRenderer
-- Decompile time: 1.05 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local Foundation = require(Parent.Foundation)
local u16 = (require(InlineRichText.Logger)):new(script.Name)
local isBuilderIcon = Foundation.Utility.isBuilderIcon
local IconElement = require(InlineRichText.Renderer.InlineElements.IconElement)

require(InlineRichText.Types)

return function(a1, a2) -- Line: 12; upvalues: u16 (val), isBuilderIcon (val), IconElement (val)
    local name = a1.attributes.name

    if not name then
        u16:warning("IconRenderer: No name provided for icon")
        return {}
    end

    if not isBuilderIcon(name) then
        u16:warning((("IconRenderer: Icon %* is not a builder icon. You must provide a Foundation builder icon name."):format(name)))
        return {}
    end

    local v1 = {}
    local new = IconElement.new
    local v2 = {name = name}
    local FontSize = tonumber(a1.attributes.size)
        or a2.styles.fontStyle.FontSize or 18
    v2.size = FontSize
    v1[1] = new(v2)

    return v1
end