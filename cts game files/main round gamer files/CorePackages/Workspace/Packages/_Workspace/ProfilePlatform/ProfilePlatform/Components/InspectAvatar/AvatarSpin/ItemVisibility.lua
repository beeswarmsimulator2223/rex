-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.ItemVisibility
-- Decompile time: 12.96 ms

local Easing = require(script.Parent.Easing)
require(script.Parent.ItemAnchors)

local ViewportProjection = require(script.Parent.ViewportProjection)
local u15 = {}

function u15.anchorPosition(a1) -- Line: 34
    return a1.part.CFrame:PointToWorldSpace(a1.offset)
end

function u15.facingWeight(a1, a2, a3, a4)
    -- Line: 38
    -- upvalues: Easing (val)
    -- types: a2: Vector2, a3: vector, a4: vector
    local normal = a1.normal

    if not normal then
        return a1.weight
    end

    local v1 = (a2:VectorToWorldSpace(normal)):Dot((a3 - a4).Unit)

    return (Easing.smoothstep(math.cos((math.rad(a1.zeroDegrees))), math.cos((math.rad(a1.fullDegrees))), v1))
        * a1.weight
end

function u15.evaluate(a1, a2, a3)
    -- Line: 55
    -- upvalues: u15 (val), ViewportProjection (val)
    -- types: a1: table, a2: table, a3: function
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local Position = a2.cameraCFrame.Position
    local v10 = {}
    local v11 = nil
    local v12 = nil
    local v13, v14 = a2, a3

    for i, j in a1, v11, v12 do
        v1 = nil
        v2 = nil
        v3 = nil

        for k, n in j.anchors, v2, v3 do
            v4 = u15.anchorPosition(n)
            v5 = u15.facingWeight(n, v13.rootCFrame, Position, v4)
            v6, v7 = ViewportProjection.worldToViewport(v13.cameraCFrame, v13.fieldOfView, v13.viewportSize, v4)
            v8 = false

            if v5 > 0 then
                v8 = false

                if v7 > 0 then
                    v8 = ViewportProjection.isInsideViewport(v6, v13.viewportSize, -4)
                        and v14(Position, v4, n)
                end
            end

            v9 = if not v8 then 0 else v5

            if v1 == nil or v1.weight < v9 then
                v1 = {itemId = j.itemId, position = v6, facing = v5, weight = v9}
            end
        end

        if v1 then
            table.insert(v10, v1)
        end
    end

    return v10
end

function u15.visibleCharacterParams(a1, a2) -- Line: 92; types: a1: userdata, a2: userdata
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j ~= a2 then
            table.insert(v1, j)
        end
    end

    for k, n in a2:GetDescendants() do
        if n:IsA("BasePart") and 1 <= n.Transparency then
            table.insert(v1, n)
        end
    end

    local v2 = RaycastParams.new()
    v2.FilterType = Enum.RaycastFilterType.Exclude
    v2.FilterDescendantsInstances = v1

    return v2
end

function u15.createRaycastCheck(a1, a2) -- Line: 110; upvalues: u15 (val); types: a1: userdata, a2: userdata
    local u6 = u15.visibleCharacterParams(a1, a2)
    return function(a1_2, a2, a3) -- Line: 112; upvalues: a1 (val), u6 (val); types: a1_2: vector, a2: vector
        local v1 = a2 - a1_2
        local v2 = a1:Raycast(a1_2, v1 * 1.02, u6)

        if v2 == nil then
            return true
        end

        if v2.Instance ~= a3.target and not v2.Instance:IsDescendantOf(a3.target) then
            local Distance = v2.Distance
            return v1.Magnitude - 0.08 <= Distance
        end

        return true
    end
end

return u15