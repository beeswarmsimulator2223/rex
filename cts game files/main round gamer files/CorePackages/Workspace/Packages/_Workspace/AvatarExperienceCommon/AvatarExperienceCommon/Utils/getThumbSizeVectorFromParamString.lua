-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getThumbSizeVectorFromParamString
-- Decompile time: 0.78 ms

return function(a1) -- Line: 9; types: a1: string
    local v1 = string.split(a1, "&")

    if #v1 == 2 then
        local v2 = string.match(v1[1], "%d[%d.]*")
        local v3 = string.match(v1[2], "%d[%d.]*")

        if v2 and v3 then
            return Vector2.new(tonumber(v2), (tonumber(v3)))
        end
    end

    return nil
end