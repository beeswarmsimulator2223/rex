-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dropdown.markSelectedItem
-- Decompile time: 1.50 ms

local markSelectedItem
local Foundation = script:FindFirstAncestor("Foundation")

require(Foundation.Components.BaseMenu)
require(Foundation.Components.Types)

function markSelectedItem(a1, a2) -- Line: 10; upvalues: markSelectedItem (val)
    local v1, v2

    if a2 == nil then
        return a1, nil
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = nil
    local v7 = a2

    for i, j in a1, v5, v6 do
        if j.id then
            v2 = j

            if j.id == v7 then
                v2 = table.clone(j)
                v2.isChecked = true
                v4 = v2
            end

            table.insert(v3, v2)
        elseif j.items then
            v2, v1 = markSelectedItem(j.items, v7)
            table.insert(
                v3,
                {title = j.title, items = v2}
            )

            v4 = v4 or v1
        end
    end

    return v3, v4
end

return markSelectedItem