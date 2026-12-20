-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.ReleaseHelpers.throttleUserId
-- Decompile time: 0.22 ms

return function(a1) -- Line: 1; types: a1: table
    return a1.userId % 100 + 1 <= a1.throttle
end