-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Definitions.isElement
-- Decompile time: 1.07 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local HardBreak = require(RecycledInlineLayout.Definitions.HardBreak)

return function(a1) -- Line: 7; upvalues: HardBreak (val)
    local v1

    if a1 == HardBreak then
        return true
    end

    if typeof(a1) ~= "table" or not table.isfrozen(a1) then
        return false
    end

    if a1.type == "Leaf" then
        v1 = typeof(a1.definition) == "table"
    else
        v1 = false

        if a1.type == "Span" then
            v1 = typeof(a1.definition) == "table"
        end
    end

    return v1
end