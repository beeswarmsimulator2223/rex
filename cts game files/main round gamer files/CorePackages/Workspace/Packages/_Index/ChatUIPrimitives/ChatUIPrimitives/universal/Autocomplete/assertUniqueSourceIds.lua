-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Autocomplete.assertUniqueSourceIds
-- Decompile time: 1.09 ms

return function(a1) -- Line: 3; types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = false

        if type(j.id) == "string" then
            v1 = j.id ~= ""
        end

        assert(v1, "Autocomplete source id is required")
        assert(v2[j.id] == nil, "Duplicate autocomplete source id: " .. j.id)

        v2[j.id] = true
    end
end