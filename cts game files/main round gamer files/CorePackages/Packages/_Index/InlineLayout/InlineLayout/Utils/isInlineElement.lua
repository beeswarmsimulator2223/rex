-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Utils.isInlineElement
-- Decompile time: 0.67 ms

local Parent = script:FindFirstAncestor("Utils").Parent
local HardBreakElement = require(Parent.Components.InlineLayout.InlineLayoutElements.HardBreakElement)
local InlineElementType = require(Parent.Utils.InlineElementType)

return function(a1) -- Line: 6; upvalues: HardBreakElement (val), InlineElementType (val)
    if a1 == HardBreakElement then
        return true
    end

    if type(a1) ~= "table" then
        return false
    end

    local v1 = getmetatable(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = v1.__type == InlineElementType
    end

    return v2
end