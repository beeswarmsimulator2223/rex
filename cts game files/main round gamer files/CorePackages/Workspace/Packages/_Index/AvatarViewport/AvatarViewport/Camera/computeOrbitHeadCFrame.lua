-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Camera.computeOrbitHeadCFrame
-- Decompile time: 2.09 ms

local Constants = require(script.Parent.Parent.Constants)
return function(a1) -- Line: 18; upvalues: Constants (val); types: a1: table
    local v1 = a1.character:FindFirstChild(a1.focusPartName or Constants.DefaultFocusPartName)

    if v1 and v1:IsA("BasePart") then
        local baseDistance = a1.baseDistance or Constants.DefaultOrbitBaseDistance
        local fieldOfViewDeg = a1.fieldOfViewDeg or Constants.DefaultOrbitFieldOfViewDeg
        local layout = a1.layout
        local Position = v1.Position
        local v2 = a1.fieldOfViewForDistanceScaleDeg or fieldOfViewDeg
        local v3 = 1

        if v2 > 0 and fieldOfViewDeg > 0 and v2 ~= fieldOfViewDeg then
            v3 = (math.tan((math.rad(v2 * 0.5))))
                / math.tan((math.rad(fieldOfViewDeg * 0.5)))
        end

        local v4 = baseDistance * a1.distanceScale * v3

        return CFrame.lookAt(((CFrame.new(Position)) * CFrame.Angles(0, math.rad(a1.yRotDeg), 0) * (CFrame.new(0, 0.05, -v4))).Position, Position + Vector3.new(0, -((0.5 - (layout.cutoutTopOffset + layout.cutoutDiameter * 0.5) / math.max(layout.viewportHeight, 1)) * v4 * (math.tan((math.rad(fieldOfViewDeg * 0.5)))) * 2), 0))
    end

    return nil
end