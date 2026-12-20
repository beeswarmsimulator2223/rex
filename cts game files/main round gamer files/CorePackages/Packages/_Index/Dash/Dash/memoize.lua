-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.memoize
-- Decompile time: 0.87 ms

require(script.Parent.Types)
return function(a1, a2) -- Line: 26; types: a2: function?
    local u2 = {}
    return function(...) -- Line: 29; upvalues: a2 (val), u2 (val), a1 (val)
        local v1 = {...}
        local v2 = if not a2 then table.concat(v1, "|") else a2(...)

        if u2[v2] == nil then
            u2[v2] = (a1(...))
        end

        return u2[v2]
    end
end