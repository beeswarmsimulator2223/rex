-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.NavigationSymbol
-- Decompile time: 0.41 ms

return function(a1) -- Line: 4
    assert(type(a1) == "string", "Symbols must be created using a string name!")

    local v1 = newproxy(true)
    local v2 = getmetatable(v1)

    function v2.__tostring() -- Line: 10; upvalues: a1 (val)
        return a1
    end

    return v1
end