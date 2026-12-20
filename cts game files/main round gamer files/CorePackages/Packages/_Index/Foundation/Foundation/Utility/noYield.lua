-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.noYield
-- Decompile time: 0.36 ms

return function(a1) -- Line: 1; types: a1: function
    local v1 = coroutine.create(a1)
    return (function(a1, a2, ...) -- Line: 2; types: a1: thread, a2: boolean
        if not a2 or coroutine.status(a1) ~= "dead" then
            return nil
        end

        return ...
    end)(v1, coroutine.resume(v1))
end