-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Image.ImageSet.isFoundationImage
-- Decompile time: 0.31 ms

return function(a1) -- Line: 1; types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= "" then
            v1 = a1:match("^%w+://.*$") == nil
        end
    end

    return v1
end