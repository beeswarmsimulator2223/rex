-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.convertToPascalCase
-- Decompile time: 1.25 ms

local convertToPascalCase

local function toPascalCase(a1) -- Line: 1
    if type(a1) ~= "string" then
        return (tostring(a1))
    end

    return a1:gsub("^%l", string.upper)
end

function convertToPascalCase(a1) -- Line: 10; upvalues: convertToPascalCase (val); types: a1: table
    local upper, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if type(i) == "string" then
            if type(i) == "string" then
                upper = string.upper
                v1 = i:gsub("^%l", upper)
            else
                v1 = tostring(i)
            end

            if type(j) ~= "table" then
                v2[v1] = j
            else
                v2[v1] = (convertToPascalCase(j))
            end
        else
            v2[i] = j
        end
    end

    return v2
end

return convertToPascalCase