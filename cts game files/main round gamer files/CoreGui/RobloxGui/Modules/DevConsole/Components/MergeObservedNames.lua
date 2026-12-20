-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MergeObservedNames
-- Decompile time: 0.40 ms

return function(a1, a2, a3) -- Line: 7; types: a1: table, a2: table, a3: string
    local v1
    local v2 = false

    for i, j in a1 do
        v1 = j[a3]

        if v1 and not a2[v1] then
            a2[v1] = true
            v2 = true
        end
    end

    return v2
end