-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetFaeStatus.normalizeFaeStatus
-- Decompile time: 0.67 ms

return function(a1) -- Line: 10
    if type(a1) ~= "table" then
        return nil, (("Type table required, got %*."):format((type(a1))))
    end

    local features = a1.features

    if type(features) ~= "table" then
        return nil, (("features field is required and must be a table, got %*."):format((type(features))))
    end

    local v1 = {}

    for i, j in features do
        if type(j) == "table"
            and type(j.featureName) == "string"
            and type(j.access) == "string" then
            table.insert(
                v1,
                {featureName = j.featureName, access = j.access}
            )
        end
    end

    return {features = v1}, nil
end