-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.invariant
-- Decompile time: 0.28 ms

return {
    invariant = function(a1, a2) -- Line: 8; types: a2: string?
        if not a1 then
            error(a2 or "Unexpected invariant triggered.")
        end
    end,
}