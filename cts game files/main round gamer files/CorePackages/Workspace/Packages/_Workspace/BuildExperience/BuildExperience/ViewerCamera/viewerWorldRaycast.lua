-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.ViewerCamera.viewerWorldRaycast
-- Decompile time: 1.65 ms

return function(a1, a2, a3) -- Line: 10; types: a1: userdata, a2: userdata, a3: userdata
    local Instance, v1
    local v2 = a1:ScreenPointToRay(a3.X, a3.Y)
    local v3 = {}
    local Terrain = a2:FindFirstChildWhichIsA("Terrain")

    if Terrain ~= nil then
        table.insert(v3, Terrain)
    end

    local v4 = RaycastParams.new()
    v4.FilterType = Enum.RaycastFilterType.Exclude
    v4.BruteForceAllSlow = true

    for i = 1, 50 do
        v4.FilterDescendantsInstances = v3
        v1 = a2:Raycast(v2.Origin, v2.Direction * 1000, v4)

        if v1 == nil then
            return nil
        end

        Instance = v1.Instance

        if Instance:IsA("BasePart") and Instance.Transparency < 1 then
            return v1
        end

        table.insert(v3, Instance)
    end

    return nil
end