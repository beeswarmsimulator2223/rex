-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.ViewportProjection
-- Decompile time: 9.83 ms

local u0 = {}

function u0.worldToViewport(a1, a2, a3, a4) -- Line: 9; types: a1: Vector2, a2: number, a3: userdata, a4: vector
    local v1 = a1:PointToObjectSpace(a4)
    local v2 = -v1.Z

    if not (v2 <= 0.001) and not (a3.X <= 0) and not (a3.Y <= 0) then
        local v3 = math.tan((math.rad(a2)) / 2)
        local v4 = v3 * a3.X / a3.Y
        local v5 = v1.X / v2 / v4
        local v6 = v1.Y / v2 / v3

        return (Vector2.new((v5 + 1) * 0.5 * a3.X, (1 - v6) * 0.5 * a3.Y)), v2
    end

    return Vector2.zero, (math.min(v2, 0))
end

function u0.viewportToRay(a1, a2, a3, a4) -- Line: 28; types: a1: Vector2, a2: number, a3: userdata, a4: userdata
    if not (a3.X <= 0) and not (a3.Y <= 0) then
        local v1 = math.tan((math.rad(a2)) / 2)
        local v2 = v1 * a3.X / a3.Y
        local v3 = a4.X / a3.X * 2 - 1
        local v4 = 1 - a4.Y / a3.Y * 2

        return a1:VectorToWorldSpace((Vector3.new(v3 * v2, v4 * v1, -1))).Unit
    end

    return a1.LookVector
end

function u0.isInsideViewport(a1, a2, a3) -- Line: 44; types: a1: userdata, a2: userdata, a3: number
    local v1 = false
    local X = a1.X

    if -a3 <= X then
        v1 = false
        local Y = a1.Y

        if -a3 <= Y then
            v1 = false

            if a1.X <= a2.X + a3 then
                v1 = a1.Y <= a2.Y + a3
            end
        end
    end

    return v1
end

function u0.projectBounds(a1, a2) -- Line: 64; upvalues: u0 (val); types: a1: userdata, a2: table
    local Z, v1, v2, v3, v4, v5, v6, v7
    local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
    local v8 = (1 / 0)
    local v9 = (1 / 0)
    local v10 = (-1 / 0)
    local v11 = (-1 / 0)
    local v12 = {-0.5, 0.5}
    local v13 = nil
    local v14 = nil
    local v15 = a2

    for i, j in v12, v13, v14 do
        v1 = {-0.5, 0.5}
        v2 = nil
        v3 = nil

        for k, n in v1, v2, v3 do
            for m, i5 in {-0.5, 0.5} do
                v6 = j * BoundingBox_2.X
                v7 = n * BoundingBox_2.Y
                Z = BoundingBox_2.Z
                v4, v5 = u0.worldToViewport(v15.cameraCFrame, v15.fieldOfView, v15.viewportSize, (BoundingBox:PointToWorldSpace((Vector3.new(v6, v7, i5 * Z)))))

                if v5 > 0 then
                    v8 = math.min(v8, v4.X)
                    v9 = math.min(v9, v4.Y)
                    v10 = math.max(v10, v4.X)
                    v11 = math.max(v11, v4.Y)
                end
            end
        end
    end

    if v8 == (1 / 0) then
        return nil
    end

    return {x = v8, y = v9, width = v10 - v8, height = v11 - v9}
end

return u0