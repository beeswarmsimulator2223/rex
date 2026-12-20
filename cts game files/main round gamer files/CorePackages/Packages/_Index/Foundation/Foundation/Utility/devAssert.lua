-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.devAssert
-- Decompile time: 0.38 ms

return function(a1, a2) -- Line: 3; types: a2: string
    if _G.__DEV__ == true then
        assert(a1, a2)
    end
end