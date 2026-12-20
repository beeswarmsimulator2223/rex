-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.createViewerWorldPicker
-- Decompile time: 7.27 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local FFlagBuildExperienceWorldJoystick = (require(Parent.SharedFlags)).FFlagBuildExperienceWorldJoystick

local function toScreenPoint(a1) -- Line: 25; types: a1: userdata
    return Vector2.new(a1.Position.X, a1.Position.Y)
end

local function raycast(a1, a2, a3) -- Line: 29; types: a1: userdata, a2: userdata, a3: userdata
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
            return Instance
        end

        table.insert(v3, Instance)
    end

    return nil
end

return function(a1)
    -- Line: 54
    -- upvalues: raycast (val), toScreenPoint (val), FFlagBuildExperienceWorldJoystick (val)
    -- types: a1: table
    local u1 = {}

    local function pick(a1_2)
        -- Line: 57
        -- upvalues: raycast (upval), a1 (val), toScreenPoint (upval)
        -- types: a1_2: userdata
        local v1 = raycast(a1.camera, a1.world, toScreenPoint(a1_2))

        if v1 ~= nil then
            a1.onPick(v1)
            return
        end

        if a1.onMiss ~= nil then
            a1.onMiss()
        end
    end

    local u3 = {}
    local v1 = a1.userInputService.InputBegan:Connect(function(a1_2, a2)
        -- Line: 67
        -- upvalues: a1 (val), raycast (upval), toScreenPoint (upval), FFlagBuildExperienceWorldJoystick (upval)
        -- upvalues: u1 (val)
        -- types: a1_2: userdata, a2: boolean
        local v1

        if a1_2.UserInputType ~= Enum.UserInputType.MouseButton1 then
            if a1_2.UserInputType == Enum.UserInputType.Touch then
                if FFlagBuildExperienceWorldJoystick and a2 then
                    return
                end

                v1 = a2 or a1.isBlocked() or next(u1) ~= nil

                for i, j in u1 do
                    j.isGesture = true
                end

                u1[a1_2] = {
                    start = Vector2.new(a1_2.Position.X, a1_2.Position.Y),
                    isGesture = v1,
                }
            end

            return
        end

        if not a2 and not a1.isBlocked() then
            v1 = raycast(a1.camera, a1.world, toScreenPoint(a1_2))

            if v1 ~= nil then
                a1.onPick(v1)
                return
            end

            if a1.onMiss ~= nil then
                a1.onMiss()
            end
        end
    end)
    local v2 = a1.userInputService.InputChanged:Connect(function(a1)
        -- Line: 85
        -- upvalues: u1 (val)
        -- types: a1: userdata
        local v1 = u1[a1]

        if v1 ~= nil
            and 12
                < ((Vector2.new(a1.Position.X, a1.Position.Y)) - v1.start).Magnitude then
            v1.isGesture = true
        end
    end)
    local InputEnded = a1.userInputService.InputEnded
    u3[1] = v1
    u3[2] = v2
    u3[3] = InputEnded:Connect(function(a1_2, a2)
        -- Line: 91
        -- upvalues: u1 (val), a1 (val), raycast (upval), toScreenPoint (upval)
        -- types: a1_2: userdata, a2: boolean
        local v1 = u1[a1_2]

        if v1 == nil then
            return
        end

        u1[a1_2] = nil

        if not v1.isGesture
            and not a2
            and a1_2.UserInputState ~= Enum.UserInputState.Cancel
            and not (12
                < ((Vector2.new(a1_2.Position.X, a1_2.Position.Y)) - v1.start).Magnitude)
            and not a1.isBlocked() then
            local v2 = raycast(a1.camera, a1.world, toScreenPoint(a1_2))

            if v2 ~= nil then
                a1.onPick(v2)
                return
            end

            if a1.onMiss ~= nil then
                a1.onMiss()
            end
        end
    end)

    return function() -- Line: 110; upvalues: u3 (val), u1 (val)
        for i, j in u3 do
            j:Disconnect()
        end

        table.clear(u1)
    end
end