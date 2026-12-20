-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.computeRotatedTrackFraction
-- Decompile time: 0.66 ms

return function(a1, a2, a3, a4) -- Line: 10; types: a1: userdata, a2: userdata, a3: number, a4: number
    if a3 <= 0 then
        return 0
    end

    local v1 = math.rad(a4)

    return (math.clamp((a1 - a2):Dot((Vector2.new(math.cos(v1), (math.sin(v1))))) / a3 + 0.5, 0, 1))
end