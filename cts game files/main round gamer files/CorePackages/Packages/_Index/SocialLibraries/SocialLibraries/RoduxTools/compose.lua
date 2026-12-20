-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.RoduxTools.compose
-- Decompile time: 0.97 ms

return function(...) -- Line: 4
    local v1 = {...}
    local v2 = #v1

    if v2 == 0 then
        return function(a1) -- Line: 9
            return a1
        end
    end

    local v3 = v1[1]

    for i = 2, v2 do
        local u12 = v1[i]
        local u14 = v3

        function v3(...) -- Line: 18; upvalues: u14 (val), u12 (val)
            return u14(u12(...))
        end
    end

    return v3
end