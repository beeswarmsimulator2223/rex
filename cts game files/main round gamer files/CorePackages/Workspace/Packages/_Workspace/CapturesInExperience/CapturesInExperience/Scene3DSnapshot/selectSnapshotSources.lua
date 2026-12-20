-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Scene3DSnapshot.selectSnapshotSources
-- Decompile time: 9.44 ms

local u0 = {}
u0[1] = (Vector3.new(1, 1, 1))
u0[2] = (Vector3.new(1, 1, -1))
u0[3] = (Vector3.new(1, -1, 1))
u0[4] = (Vector3.new(1, -1, -1))
u0[5] = (Vector3.new(-1, 1, 1))
u0[6] = (Vector3.new(-1, 1, -1))
u0[7] = (Vector3.new(-1, -1, 1))
u0[8] = (Vector3.new(-1, -1, -1))

local function isCharacter(a1) -- Line: 48; types: a1: userdata
    return a1:IsA("Model") and a1:FindFirstChildOfClass("Humanoid") ~= nil
end

return function(a1) -- Line: 52; upvalues: u0 (val); types: a1: table
    local Parent, Parent_2, v1, v2, v3
    local Position = a1.cameraCFrame.Position
    local u6 = a1.cameraCFrame:Inverse()
    local v4 = math.rad(a1.fovMargin)
    local v5 = math.rad(a1.fieldOfView * 0.5)
    local v6 = math.atan((math.tan(v5)) * a1.aspect)
    local u26 = math.tan((math.min(v5 + v4, 1.53588974175501)))
    local u32 = math.tan((math.min(v6 + v4, 1.53588974175501)))

    local function isInView(a1_2)
        -- Line: 63
        -- upvalues: u0 (upval), u6 (val), u32 (val), u26 (val), a1 (val), Position (val)
        -- types: a1_2: userdata
        local v1, v2, v3, v4
        local v5 = a1_2.Size * 0.5
        local v6 = 0
        local v7 = 0
        local v8 = 0
        local v9 = 0
        local v10 = 0
        local v11 = 0
        local v12 = nil
        local v13 = nil

        for i, j in u0, v12, v13 do
            v1 = u6 * (a1_2.CFrame * (v5 * j))
            v2 = -v1.Z
            v3 = v2 * u32
            v4 = v2 * u26

            if v2 <= 0 then
                v6 = v6 + 1
            end

            if a1.maxDepth < v2 then
                v7 = v7 + 1
            end

            if v3 < v1.X then
                v8 = v8 + 1
            end

            if v3 < -v1.X then
                v9 = v9 + 1
            end

            if v4 < v1.Y then
                v10 = v10 + 1
            end

            if v4 < -v1.Y then
                v11 = v11 + 1
            end
        end

        local v14 = #u0
        v12 = true

        if v6 ~= v14 then
            v12 = true

            if v7 ~= v14 then
                v12 = true

                if v8 ~= v14 then
                    v12 = true

                    if v9 ~= v14 then
                        v12 = true

                        if v10 ~= v14 then
                            v12 = v11 == v14
                        end
                    end
                end
            end
        end

        return not v12
            or (v15.Position - Position).Magnitude - v5.Magnitude <= a1.nearRadius
    end

    local function nearestCharacter(a1_2) -- Line: 102; upvalues: a1 (val); types: a1_2: userdata
        local Parent = a1_2.Parent

        while Parent ~= nil do
            if Parent == a1.root then
                break
            end

            if Parent:IsA("Model") and Parent:FindFirstChildOfClass("Humanoid") ~= nil then
                return Parent
            end

            Parent = Parent.Parent
        end

        return nil
    end

    local v7 = {}
    local u157 = {}
    local u159 = {}

    local function addCharacter(a1) -- Line: 117; upvalues: u159 (val), u157 (val); types: a1: userdata
        if not u159[a1] then
            u159[a1] = true
            table.insert(u157, a1)
        end
    end

    if a1.localCharacter ~= nil then
        local localCharacter = a1.localCharacter

        if not u159[localCharacter] then
            u159[localCharacter] = true
            table.insert(u157, localCharacter)
        end
    end

    for i, j in a1.root:GetDescendants() do
        if j:IsA("BasePart") and not j:IsA("Terrain") and isInView(j) then
            v1 = nearestCharacter(j)

            if v1 == nil then
                u159[j] = true
                table.insert(v7, j)
            elseif not u159[v1] then
                u159[v1] = true
                table.insert(u157, v1)
            end
        end
    end

    local function isUnderCandidate(a1_2) -- Line: 143; upvalues: a1 (val), u159 (val); types: a1_2: userdata
        local Parent = a1_2.Parent

        while Parent ~= nil do
            if Parent == a1.root then
                break
            end

            if u159[Parent] then
                return true
            end

            Parent = Parent.Parent
        end

        return false
    end

    local v8 = {}
    local v9 = nil
    local v10 = nil

    for k, n in v7, v9, v10 do
        Parent_2 = n.Parent

        while Parent_2 ~= nil do
            if Parent_2 == a1.root then
                break
            end

            if not u159[Parent_2] then
                Parent_2 = Parent_2.Parent
                continue
            else
                v2 = true
            end

            if not v2 then
                table.insert(v8, n)
            end

            break
        end

        if true then
            table.insert(v8, n)
        end
    end

    local v11 = {}
    v10 = nil
    v1 = nil

    for m, i5 in u157, v10, v1 do
        Parent = i5.Parent

        while Parent ~= nil do
            if Parent == a1.root then
                break
            end

            if not u159[Parent] then
                Parent = Parent.Parent
                continue
            else
                v3 = true
            end

            if not v3 then
                table.insert(v11, i5)
            end

            break
        end

        if true then
            table.insert(v11, i5)
        end
    end

    return {looseParts = v8, characters = v11}
end