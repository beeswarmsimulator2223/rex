-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.isValidIdentifier
-- Decompile time: 0.38 ms

return function(a1) -- Line: 1; types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= "" then
            v1 = a1 ~= "0"
        end
    end

    return v1
end