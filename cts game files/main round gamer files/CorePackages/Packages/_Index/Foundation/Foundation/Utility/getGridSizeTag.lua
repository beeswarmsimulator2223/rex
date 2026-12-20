-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getGridSizeTag
-- Decompile time: 1.11 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

return function(a1) -- Line: 6
    if typeof(a1) == "number" then
        return (("col-%*"):format(a1))
    end

    local v1 = {}

    for i, j in a1 do
        if typeof(j) == "number" then
            table.insert(v1, (("%*-col-%*"):format(i, j)))
        end
    end

    return table.concat(v1, " ")
end