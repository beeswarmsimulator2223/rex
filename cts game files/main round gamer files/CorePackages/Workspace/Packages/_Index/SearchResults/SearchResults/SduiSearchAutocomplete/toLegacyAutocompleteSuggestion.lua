-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchAutocomplete.toLegacyAutocompleteSuggestion
-- Decompile time: 2.47 ms

local Parent = (script:FindFirstAncestor("SearchResults")).Parent
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger

return function(a1) -- Line: 37; upvalues: DiscoveryEventErrorLogger (val); types: a1: table?
    if a1 == nil then
        return nil
    end

    if typeof(a1.prefix) == "string" and a1.suggestions ~= nil then
        local search_query, suggestion_type, v1
        local v2 = {}
        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in a1.suggestions, v3, v4 do
            search_query = j.search_query

            if typeof(search_query) == "string" and search_query ~= "" then
                suggestion_type = j.suggestion_type

                if suggestion_type == "SUGGESTION_TYPE_RICH" then
                    v1 = {type = 0, searchQuery = search_query}
                    v1.canonicalTitle = if not j.canonical_title then
                        search_query
                    else
                        if j.canonical_title == "" then search_query else j.canonical_title
                    v1.universeId = j.universe_id
                    v1.position = j.position

                    table.insert(v2, v1)
                    continue
                end

                if suggestion_type ~= "SUGGESTION_TYPE_QUERY"
                    and suggestion_type ~= "SUGGESTION_TYPE_TRENDING_QUERY" then
                    DiscoveryEventErrorLogger.reportError(
                        "SearchAutocomplete",
                        "toLegacyAutocompleteSuggestion: unsupported suggestion_type",
                        {suggestionType = tostring(suggestion_type)}
                    )
                    return nil
                end

                table.insert(
                    v2,
                    {type = 1, searchQuery = search_query, position = j.position}
                )
                continue
            end

            DiscoveryEventErrorLogger.reportError("SearchAutocomplete", "toLegacyAutocompleteSuggestion: row has no search_query")

            return nil
        end

        return {prefix = v5.prefix, algorithmName = v5.algorithm_name or "", entries = v2}
    end

    DiscoveryEventErrorLogger.reportError("SearchAutocomplete", "toLegacyAutocompleteSuggestion: ranked data has no prefix or suggestions")

    return nil
end