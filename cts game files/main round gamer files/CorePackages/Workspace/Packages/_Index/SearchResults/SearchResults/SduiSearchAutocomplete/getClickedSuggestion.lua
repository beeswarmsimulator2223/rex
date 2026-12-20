-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchAutocomplete.getClickedSuggestion
-- Decompile time: 0.79 ms

return function(a1, a2, a3, a4, a5) -- Line: 4; types: a1: table?, a2: function, a3: string, a4: string, a5: number
    if a1 ~= nil and a1.prefix == a3 then
        local v1 = a2(a1)

        if v1 == nil then
            return nil
        end

        local v2 = v1.entries[a5]

        if v2 ~= nil and v2.searchQuery == a4 then
            return {entries = v1.entries, entry = v2}
        end

        return nil
    end

    return nil
end