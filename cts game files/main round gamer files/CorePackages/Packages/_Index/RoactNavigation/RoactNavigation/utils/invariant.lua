-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.invariant
-- Decompile time: 0.54 ms

local function u3(a1) -- Line: 12; types: a1: string?
end

if _G.__DEV__ then
    function u3(a1) -- Line: 15; types: a1: string?
        if a1 == nil then
            error("invariant requires an error message argument")
        end
    end
end

return function(a1, a2, ...) -- Line: 22; upvalues: u3 (ref); types: a1: boolean, a2: string?
    u3(a2)

    if not a1 then
        if a2 == nil then
            error("Minified exception occurred; use the non-minified dev environment for the full error message and additional helpful warnings.", 2)
            return
        end

        error(string.format(a2, ...), 2)
    end
end