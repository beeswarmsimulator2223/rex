-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.util
-- Decompile time: 0.40 ms

return {
    deprecate = function(a1, a2, a3) -- Line: 4
        return function(...) -- Line: 5; upvalues: a2 (val), a3 (val), a1 (val)
            if not a2 then
                warn(("[http] %s deprecated. See documentation at http://requests.paric.xyz/"):format(a3 or "Function"))
            else
                warn(("[http] %s deprecated in version %s. See documentation at http://requests.paric.xyz/"):format(a3, a2 or "Function"))
            end

            return a1(...)
        end
    end,
}