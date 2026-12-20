-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Utils.pruneConsecutiveNewLines
-- Decompile time: 0.33 ms

return function(a1) -- Line: 1
    return string.gsub(a1, "\n\n*", "\n")
end