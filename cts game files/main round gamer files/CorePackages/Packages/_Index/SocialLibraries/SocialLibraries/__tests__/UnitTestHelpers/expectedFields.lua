-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.UnitTestHelpers.expectedFields
-- Decompile time: 0.95 ms

return function(a1, a2) -- Line: 1
    local v1 = {}

    for i, v in ipairs(a2) do
        v1[v] = true
    end

    local v2 = a1

    for k in pairs(v1) do
        assert(v2[k] ~= nil, (string.format("Expected field %q", k)))
    end

    for k2 in pairs(v2) do
        assert(v1[k2] ~= nil, (string.format("Did not expect field %q", k2)))
    end
end