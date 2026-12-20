-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchAutocomplete.createSearchAutocompleteRequestContext
-- Decompile time: 1.06 ms

local getSearchAutocompleteConfigKey = require(script.Parent.getSearchAutocompleteConfigKey)
return function(a1, a2, a3)
    -- Line: 3
    -- upvalues: getSearchAutocompleteConfigKey (val)
    -- types: a1: string, a2: string, a3: function
    local u5 = getSearchAutocompleteConfigKey(a1)
    return u5,
        function()
            -- Line: 9
            -- upvalues: a3 (val), a1 (val), a2 (val), getSearchAutocompleteConfigKey (upval), u5 (val)
            local v1, v2, v3 = a3()
            local v4 = v1

            if v4 then
                v4 = false

                if v2 == a1 then
                    v4 = false

                    if v3 == a2 then
                        v4 = (getSearchAutocompleteConfigKey(a1)) == u5
                    end
                end
            end

            return v4
        end
end