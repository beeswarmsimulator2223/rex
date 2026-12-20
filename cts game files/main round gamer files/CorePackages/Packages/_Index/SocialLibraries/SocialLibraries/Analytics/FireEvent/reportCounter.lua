-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.FireEvent.reportCounter
-- Decompile time: 0.35 ms

require(script.Parent.Types)
return function(a1) -- Line: 4; types: a1: table
    return function(a1_2) -- Line: 5; upvalues: a1 (val)
        a1:reportCounter(a1_2.name, a1_2.count or 1)
        return a1_2
    end
end