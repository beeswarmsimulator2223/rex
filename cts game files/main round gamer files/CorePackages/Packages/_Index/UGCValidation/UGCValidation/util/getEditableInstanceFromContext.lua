-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getEditableInstanceFromContext
-- Decompile time: 2.23 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.util.Types)

return function(a1, a2, a3, a4) -- Line: 5; types: a1: userdata, a2: string
    local v1, v2

    if not a3 then
        if not a4.isServer then
            return false
        else
            error(string.format("Failed to load texture data"))
        end
    end

    local v3 = a3[a1]

    if v3 then
        v1 = v3[a2]

        if v1 and v1.instance then
            return true, v1.instance
        end

        v2 = a1[a2]

        if v2 and v2 ~= "" then
            if not a4.isServer then
                return false
            end

            error(string.format("Failed to load texture data"))

            return true, v1.instance
        end

        return false
    end

    v1 = a1[a2]

    if v1 and v1 ~= "" then
        if a4.isServer then
            error(string.format("Failed to load texture data"))
        end

        v1 = v3[a2]

        if v1 and v1.instance then
            return true, v1.instance
        end

        v2 = a1[a2]

        if v2 and v2 ~= "" then
            if not a4.isServer then
                return false
            end

            error(string.format("Failed to load texture data"))

            return true, v1.instance
        end

        return false
    end

    return false
end