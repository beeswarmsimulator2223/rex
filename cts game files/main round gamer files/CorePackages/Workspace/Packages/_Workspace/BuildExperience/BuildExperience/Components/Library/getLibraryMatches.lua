-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.getLibraryMatches
-- Decompile time: 3.44 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)

return function(a1, a2, a3, a4, a5) -- Line: 6; types: a1: table, a3: string, a4: string?, a5: boolean
    local folderId, v1, v2
    local v3 = {}
    local v4 = string.lower(a3)
    local v5 = {}

    if a5 and a4 ~= nil then
        for i, j in a1 do
            if j.className == "Folder" and j.folderId ~= nil then
                v5[j.id] = j.folderId
            end
        end
    end

    local v6 = nil
    local v7 = nil

    for k, n in a1, v6, v7 do
        v1 = n.folderId == a4

        if a5 then
            folderId = n.folderId

            while a4 ~= nil do
                if folderId == nil or folderId == a4 then
                    break
                end

                folderId = v5[folderId]
            end

            v2 = false

            if n.className ~= "Folder" then
                v2 = true

                if a4 ~= nil then
                    v2 = folderId == a4
                end
            end

            v1 = v2
        end

        if a2 == nil then
            if v1 then
                if v4 == ""
                    or string.find(string.lower(n.displayName), v4, 1, true) ~= nil then
                    table.insert(v3, n)
                end
            end
        elseif n.kind == a2 and v1 then
            if v4 == "" or string.find(string.lower(n.displayName), v4, 1, true) ~= nil then
                table.insert(v3, n)
            end
        end
    end

    return v3
end