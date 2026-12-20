-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.isValidScreenComponent
-- Decompile time: 0.46 ms

return function(a1) -- Line: 2
    local v1 = type(a1)
    local v2 = true

    if v1 ~= "function" then
        v2 = false

        if v1 == "table" then
            v2 = type(a1.render) == "function"
        end
    end

    return v2
end