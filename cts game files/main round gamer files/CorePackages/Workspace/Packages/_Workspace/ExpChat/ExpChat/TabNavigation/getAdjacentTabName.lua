-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.TabNavigation.getAdjacentTabName
-- Decompile time: 1.25 ms

return function(a1, a2, a3) -- Line: 19; types: a1: table, a2: string, a3: number
    if #a1 < 2 then
        return nil
    end

    local v1 = table.clone(a1)
    table.sort(
        v1,
        function(a1, a2) -- Line: 25
            return a1.tabIndex < a2.tabIndex
        end
    )

    local v2 = nil

    for i, j in v1 do
        if j.name == a2 then
            v2 = i
            break
        end
    end

    if v2 == nil then
        return nil
    end

    local v3 = #v1

    return v1[(v2 - 1 + a3) % v3 + 1].name
end