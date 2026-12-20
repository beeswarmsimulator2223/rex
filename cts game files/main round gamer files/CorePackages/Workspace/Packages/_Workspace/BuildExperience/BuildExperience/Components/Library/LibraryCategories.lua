-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryCategories
-- Decompile time: 1.97 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")

require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)
require(script.Parent.LibraryTypes)

return {
    fromItems = function(a1, a2) -- Line: 13; types: a1: table
        local v1 = {}
        local v2 = {"Model", "Image", "Sound"}
        local v3 = nil
        local v4 = nil

        for i, j in v2, v3, v4 do
            for k, n in a1 do
                if n.kind == j then
                    table.insert(
                        v1,
                        {
                            key = if j ~= "Model" then if j ~= "Image" then "Sounds" else "Images" else "Models",
                            title = if j ~= "Model" then
                                if j ~= "Image" then v5.sound else v5.image
                            else
                                v5.model,
                            itemKind = n.kind,
                        }
                    )
                    break
                end
            end
        end

        return v1
    end,
}