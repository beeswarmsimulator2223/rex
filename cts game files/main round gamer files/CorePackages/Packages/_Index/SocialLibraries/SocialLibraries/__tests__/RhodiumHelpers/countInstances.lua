-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.RhodiumHelpers.countInstances
-- Decompile time: 0.93 ms

return function(a1, a2) -- Line: 7
    local v1 = 0
    local v2 = a2

    for k, v in pairs(a1:GetChildren()) do
        if not v2 or v:IsA(v2) then
            v1 = v1 + 1
        end
    end

    return v1
end