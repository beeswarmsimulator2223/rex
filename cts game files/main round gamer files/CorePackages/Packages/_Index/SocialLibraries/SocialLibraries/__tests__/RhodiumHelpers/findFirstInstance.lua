-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.RhodiumHelpers.findFirstInstance
-- Decompile time: 2.13 ms

local function getProperty(a1, a2) -- Line: 6
    local success, err = pcall(function() -- Line: 7; upvalues: a1 (val), a2 (val)
        return a1[a2]
    end)
    return not (success ~= true) and err or nil
end

local function propertyMatch(a1, a2) -- Line: 14
    local err, success

    for k, v in pairs(a2) do
        success, err = pcall(function() -- Line: 7; upvalues: a1 (val), k (val)
            return a1[k]
        end)

        if (not (success ~= true) and err or nil) ~= v then
            return false
        end
    end

    return true
end

return function(a1, a2) -- Line: 24; upvalues: propertyMatch (val)
    for i, v in ipairs(a1:GetDescendants()) do
        if propertyMatch(v, a2) then
            return v
        end
    end

    return nil
end