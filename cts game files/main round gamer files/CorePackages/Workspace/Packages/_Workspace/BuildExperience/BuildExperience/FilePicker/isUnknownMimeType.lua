-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.isUnknownMimeType
-- Decompile time: 0.44 ms

return function(a1) -- Line: 5; types: a1: string
    local v1 = true

    if a1 ~= "application/octet-stream" then
        v1 = a1 == ""
    end

    return v1
end