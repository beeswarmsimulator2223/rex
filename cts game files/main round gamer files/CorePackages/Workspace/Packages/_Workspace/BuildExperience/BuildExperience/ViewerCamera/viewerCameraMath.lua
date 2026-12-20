-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.ViewerCamera.viewerCameraMath
-- Decompile time: 1.46 ms

return {
    grab = function(a1, a2, a3, a4) -- Line: 14; types: a1: userdata, a2: vector, a3: vector, a4: vector
        local v1 = (a1.Position - a2):Dot(a3)
        local v2 = a3

        if v1 < 0 then
            v2 = -a3
            v1 = -v1
        end

        local v3 = a4:Dot(v2)

        if not (v1 < 0.001) and not (v3 > -0.05) then
            return (CFrame.new(a2 - a4 * (v1 / -v3))) * a1.Rotation
        end

        return nil
    end,
}