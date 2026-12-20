-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiAccordionItem
-- Decompile time: 2.59 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Accordion = Foundation.Accordion

return React.memo(function(a1) -- Line: 25; upvalues: React (val), Accordion (val); types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.icon, a1.iconVariant}
    local v2 = useMemo(
        function() -- Line: 26; upvalues: a1 (val)
            if a1.icon and a1.iconVariant then
                return {name = a1.icon, variant = a1.iconVariant}
            end

            return a1.icon
        end,
        v1
    )
    local createElement = React.createElement
    local Item = Accordion.Item
    local v3 = {}
    local index = a1.index or a1.layoutOrder or 1
    v3.id = index
    v3.text = a1.text or ""
    v3.description = a1.description
    v3.icon = v2
    v3.hasDivider = a1.hasDivider
    v3.isExpanded = a1.isExpanded
    v3.LayoutOrder = a1.layoutOrder

    return createElement(Item, v3, a1.content)
end)