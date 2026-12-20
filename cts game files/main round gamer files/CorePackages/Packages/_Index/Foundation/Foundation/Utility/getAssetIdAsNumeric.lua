-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getAssetIdAsNumeric
-- Decompile time: 0.55 ms

return function(a1) -- Line: 3
    if typeof(a1) == "number" then
        return a1
    end

    local v1 = tonumber((a1:match("(%d+)$")))

    if v1 then
        return v1
    end

    return -1
end