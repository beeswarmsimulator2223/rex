-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.TestingAnalytics.formatErrorForIncorrectKey
-- Decompile time: 0.37 ms

return function(a1) -- Line: 1
    return function(a1_2, a2) -- Line: 2; upvalues: a1 (val)
        local v1, v2 = a1(a1_2)

        if v1 == false then
            return v1, v2 .. ". Issue with: " .. a2
        end

        return v1
    end
end