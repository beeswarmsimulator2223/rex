-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.getFolderPreview
-- Decompile time: 0.88 ms

local getFolderPreview
require(script.Parent.LibraryTypes)

function getFolderPreview(a1, a2) -- Line: 3; upvalues: getFolderPreview (val); types: a2: table
    local v1

    if a1.className ~= "Folder" then
        return nil
    end

    local v2 = {}

    for i, j in a2 do
        if j.folderId == a1.id and j.kind == a1.kind then
            if j.className ~= "Folder" then
                return j
            end

            table.insert(v2, j)
        end
    end

    for k, n in v2 do
        v1 = getFolderPreview(n, a2)

        if v1 ~= nil then
            return v1
        end
    end

    return nil
end

return getFolderPreview