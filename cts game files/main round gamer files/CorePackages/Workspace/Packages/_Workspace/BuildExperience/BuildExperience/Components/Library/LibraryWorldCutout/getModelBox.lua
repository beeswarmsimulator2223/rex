-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryWorldCutout.getModelBox
-- Decompile time: 1.56 ms

return function(a1) -- Line: 8; types: a1: userdata
    local v1
    local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()

    if BoundingBox_2 == Vector3.new(0, 0, 0) then
        return nil
    end

    local v2 = nil
    local v3 = nil

    for i = -1, 1, 2 do
        for j = -1, 1, 2 do
            for k = -1, 1, 2 do
                v1 = BoundingBox:PointToWorldSpace(BoundingBox_2 * (Vector3.new(i, j, k)) / 2)
                v2 = if v2 ~= nil then v2:Min(v1) else v1
                v3 = if v3 ~= nil then v3:Max(v1) else v1
            end
        end
    end

    return {center = BoundingBox.Position, minimum = v2, maximum = v3}
end