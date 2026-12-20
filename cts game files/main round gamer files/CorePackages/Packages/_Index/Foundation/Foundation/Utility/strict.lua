-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.strict
-- Decompile time: 0.91 ms

return function(a1, a2) -- Line: 1; types: a2: string?
    local u5 = a2

    if not u5 then
        u5 = tostring(a1)
    end

    return (setmetatable(
        a1,
        {
            __index = function(a1, a2) -- Line: 5; upvalues: u5 (val)
                error(("%q (%s) is not a valid member of %s"):format(tostring(a2), typeof(a2), u5), 2)
            end,
            __newindex = function(a1, a2) -- Line: 11; upvalues: u5 (val)
                error(("%q (%s) is not a valid member of %s"):format(tostring(a2), typeof(a2), u5), 2)
            end,
        }
    ))
end