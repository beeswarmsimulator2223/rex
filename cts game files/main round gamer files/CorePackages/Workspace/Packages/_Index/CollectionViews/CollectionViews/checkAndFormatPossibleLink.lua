-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.checkAndFormatPossibleLink
-- Decompile time: 0.84 ms

return function(a1, a2, a3, a4, a5) -- Line: 7; types: a1: string?, a2: string?, a3: string?, a4: string?, a5: string?
    if a1 ~= nil and a1 ~= "" and typeof(a1) == "string" then
        assert(a1 ~= nil, "Text can't be nil")
        assert(typeof(a1) == "string", "Text must be a string")

        local v1 = a2 or "{linkStart}"
        local v2 = a3 or "{linkEnd}"
        local v3 = false

        if string.find(a1, v1) ~= nil then
            v3 = string.find(a1, v2) ~= nil
        end

        if v3 then
            return v3, ((string.gsub(a1, v1, a4 or "<u><b>")):gsub(v2, a5 or "</b></u>"))
        end

        return v3, a1
    end

    return false, a1
end