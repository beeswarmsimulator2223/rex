-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.getVideoFillSize
-- Decompile time: 4.31 ms

return function(a1, a2) -- Line: 4; types: a1: userdata, a2: userdata
    if a1.X ~= 0 and a1.Y ~= 0 and a2.X ~= 0 and a2.Y ~= 0 then
        local v1 = a1.X / a1.Y
        local v2 = a2.X / a2.Y
        local v3 = v1 / v2

        if v3 >= 1 then
            return UDim2.fromScale(1, v3)
        end

        return UDim2.fromScale(v2 / v1, 1)
    end

    return UDim2.fromScale(1, 1)
end