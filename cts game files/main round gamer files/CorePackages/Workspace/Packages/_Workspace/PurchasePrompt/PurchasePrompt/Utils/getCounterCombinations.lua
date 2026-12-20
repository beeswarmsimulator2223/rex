-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getCounterCombinations
-- Decompile time: 1.42 ms

return function(a1, a2, a3, a4, a5) -- Line: 1; types: a1: string, a2: string, a3: string, a4: string?, a5: number?
    local v1 = {}

    if a4 == nil then
        table.insert(v1, a1 .. a2 .. a3)
    else
        table.insert(v1, a1 .. a4 .. a2 .. a3)
    end

    if a5 ~= nil then
        local v2 = tostring(a5)

        if a4 ~= nil then
            table.insert(v1, a1 .. a4 .. a2 .. v2 .. a3)
            return v1
        end

        table.insert(v1, a1 .. a2 .. v2 .. a3)
    end

    return v1
end