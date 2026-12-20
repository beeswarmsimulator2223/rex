-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.FireEvent.optionallyLog
-- Decompile time: 0.44 ms

require(script.Parent.Types)
return function(a1, a2) -- Line: 4; types: a2: function
    return function(a1_2) -- Line: 5; upvalues: a1 (val), a2 (val); types: a1_2: string
        if a1 then
            a1:info((a2(a1_2)))
        end

        return a1_2
    end
end