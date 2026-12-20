-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.createAssetIdListGetter
-- Decompile time: 2.05 ms

local function isNumericId(a1) -- Line: 4; types: a1: string
    return string.match(a1, "^%d+$") ~= nil
end

return function(a1) -- Line: 8; types: a1: function
    local u1 = nil
    local u4 = table.freeze({})
    local u5 = false

    return function() -- Line: 13; upvalues: a1 (val), u1 (ref), u4 (ref), u5 (ref)
        local v1
        local v2 = a1()

        if v2 == u1 then
            return u4, u5
        end

        u1 = v2

        if string.gsub(v2, "^%s*(.-)%s*$", "%1") == "" then
            u5 = false
            u4 = table.freeze({})

            return u4, u5
        end

        local v3 = {}

        for i, j in string.split(v2, ",") do
            v1 = string.gsub(j, "^%s*(.-)%s*$", "%1")

            if v1 ~= "" then
                if not (string.match(v1, "^%d+$") ~= nil) then
                    u5 = true
                    u4 = table.freeze({})

                    return u4, u5
                end

                v3[v1] = true
            end
        end

        u5 = false
        u4 = table.freeze(v3)

        return u4, u5
    end
end