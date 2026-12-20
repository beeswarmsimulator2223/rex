-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.bind
-- Decompile time: 0.28 ms

return function(a1, a2) -- Line: 7
    return function(a1_2, ...) -- Line: 8; upvalues: a2 (val), a1 (val)
        if a1_2 == a2 then
            return a1(a2, ...)
        end

        return a1(a2, a1_2, ...)
    end
end