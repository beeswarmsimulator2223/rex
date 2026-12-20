-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.LoadoutFocus
-- Decompile time: 27.31 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = game.Players.LocalPlayer
local u13 = {
    {0, 0},
    {0, -20},
    {0, 20},
    {30, 0},
    {-30, 0},
    {30, -20},
    {-30, -20},
    {0, -40},
    {60, 0},
    {-60, 0},
    {60, -25},
    {-60, -25},
    {0, 40},
    {90, 0},
    {-90, 0},
    {120, 0},
    {-120, 0},
    {180, 0},
}
local u69 = RaycastParams.new()
u69.FilterType = Enum.RaycastFilterType.Include
local u71 = nil
local u72 = nil
local u73 = nil
local u74 = 0
local u75 = 0

local function chassis() -- Line: 39; upvalues: LocalPlayer (val)
    local VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
    return VehiclesGarage and VehiclesGarage:FindFirstChild("Chassis" .. LocalPlayer.Name)
end

local function aircraft(a1) -- Line: 44
    local v1 = true

    if a1:GetAttribute("heli") ~= true then
        v1 = a1:GetAttribute("plane") == true
    end

    return v1
end

local function focuspoint() -- Line: 48
    local loadoutpresets = shared.loadoutpresets

    if type(loadoutpresets) == "table" and type((rawget(loadoutpresets, "focuspoint"))) == "function" then
        local success, err, v1, v2, v3 = pcall(loadoutpresets.focuspoint)

        if success and typeof(err) == "Vector3" then
            local v4 = tonumber(v1)
            return err, v4, not (type(v2) ~= "table") and v2 or {}, v3
        end

        return nil
    end

    return nil
end

local function resuming() -- Line: 61
    local loadoutpresets = shared.loadoutpresets

    if type(loadoutpresets) == "table" and type((rawget(loadoutpresets, "resuming"))) == "function" then
        local success, err = pcall(loadoutpresets.resuming)
        return success and err == true
    end

    return false
end

local function readpose() -- Line: 71
    if shared.xPos
        and shared.yPos
        and shared.zPos
        and shared.xAngle
        and shared.yAngle then
        return {
            shared.xPos,
            shared.yPos,
            shared.zPos,
            shared.xAngle,
            shared.yAngle,
        }
    end

    return nil
end

local function writepose(a1, a2) -- Line: 78
    local _shared = shared
    local _shared_2 = shared
    local _shared_3 = shared
    local X = a1.X
    local Y = a1.Y
    local Z = a1.Z
    _shared.xPos = X
    _shared_2.yPos = Y
    _shared_3.zPos = Z
    local _shared_4 = shared
    _shared_4.xAngle = math.deg((math.atan2(-a2.X, -a2.Z)))
    local _shared_5 = shared
    _shared_5.yAngle = math.clamp(math.deg((math.asin((math.clamp(a2.Y, -1, 1))))), -80, 80)
end

local function clear(a1, a2, a3, a4) -- Line: 86; upvalues: u69 (val)
    local v1, v2, v3
    u69.FilterDescendantsInstances = {a1}
    local v4 = a2
    local v5, v6 = a3, a4

    for i = 1, 6 do
        v2 = v5 - v4

        if v2.Magnitude < 0.05 then
            return true
        end

        v3 = workspace:Raycast(v4, v2, u69)

        if not v3 then
            return true
        end

        v1 = false

        for i2, v in ipairs(v6) do
            if v3.Instance:IsDescendantOf(v) then
                v1 = true
                break
            end
        end

        if not v1 and v3.Instance.Transparency < 0.9 then
            return false
        end

        v4 = v3.Position + v2.Unit * 0.05
    end

    return true
end

local function extent(a1) -- Line: 114
    local v1
    local v2 = nil
    local v3 = nil

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.Transparency < 1 then
            v1 = v.Size * 0.5

            for i2, i3 in ipairs({
                v.CFrame * v1,
                v.CFrame * -v1,
                v.CFrame * Vector3.new(v1.X, -v1.Y, -v1.Z),
                v.CFrame * Vector3.new(-v1.X, v1.Y, v1.Z),
            }) do
                v2 = v2 and v2:Min(i3) or i3
                v3 = v3 and v3:Max(i3) or i3
            end
        end
    end

    return v2, v3
end

UserInputService.InputChanged:Connect(function(a1)
    -- Line: 128
    -- upvalues: u72 (ref), UserInputService (val), u74 (ref), u75 (ref)
    if u72 and a1.UserInputType == Enum.UserInputType.MouseMovement then
        if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            return
        end

        u74 = u74 - a1.Delta.X * 0.3
        u75 = math.clamp(u75 - a1.Delta.Y * 0.3, -60, 60)
    end
end)

RunService:BindToRenderStep(
    "loadoutfocus",
    Enum.RenderPriority.Camera.Value - 1,
    function()
        -- Line: 139
        -- upvalues: LocalPlayer (val), focuspoint (val), u72 (ref), u73 (ref), u71 (ref), readpose (val), extent (val)
        -- upvalues: u74 (ref), u75 (ref), clear (val), u13 (val), writepose (val)
        local FieldOfView, Unit, ViewportSize, aim, err_2, floor, front, mid, p, right, size, span, success_2, u249,
            u280, u290, u307, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
        local CurrentCamera = workspace.CurrentCamera
        local VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
        local u536 = VehiclesGarage

        if u536 then
            u536 = VehiclesGarage:FindFirstChild("Chassis" .. LocalPlayer.Name)
        end

        local v16 = nil
        local v17 = nil
        local v18 = nil
        local v19 = nil

        if u536 then
            v12 = true

            if u536:GetAttribute("heli") ~= true then
                v12 = u536:GetAttribute("plane") == true
            end

            if v12 and not _G.testing then
                v12, v13, v14, v15 = focuspoint()
                v16 = v12
                v17 = v13
                v18 = v14
                v19 = v15
            end
        end

        if not v16 then
            if u72 then
                local _shared, _shared_2, _shared_3, _shared_4, _shared_5
                u73 = u73 or os.clock()
                v12 = os.clock() - u73

                if not (v12 < 0.5) then
                    local loadoutpresets = shared.loadoutpresets

                    if type(loadoutpresets) ~= "table" then
                        v12 = false
                    elseif type((rawget(loadoutpresets, "resuming"))) == "function" then
                        local success, err = pcall(loadoutpresets.resuming)
                        v12 = success and err == true
                    else
                        v12 = false
                    end

                    if not v12 then
                        u72 = nil
                        u73 = nil

                        if u71 then
                            _shared = shared
                            _shared_2 = shared
                            _shared_3 = shared
                            _shared_4 = shared
                            _shared_5 = shared
                            v1, v2, v3, v4, v5 = table.unpack(u71)
                            _shared.xPos = v1
                            _shared_2.yPos = v2
                            _shared_3.zPos = v3
                            _shared_4.xAngle = v4
                            _shared_5.yAngle = v5
                        end

                        u71 = nil

                        return
                    end
                end

                if not _G.testing then
                    return
                end

                u72 = nil
                u73 = nil

                if u71 then
                    _shared = shared
                    _shared_2 = shared
                    _shared_3 = shared
                    _shared_4 = shared
                    _shared_5 = shared
                    v1, v2, v3, v4, v5 = table.unpack(u71)
                    _shared.xPos = v1
                    _shared_2.yPos = v2
                    _shared_3.zPos = v3
                    _shared_4.xAngle = v4
                    _shared_5.yAngle = v5
                end

                u71 = nil
            end

            return
        end

        u73 = nil

        if not u71 then
            u71 = readpose()

            if not u71 then
                return
            end
        end

        v12 = not (type(v19) ~= "string") and v19:match("^[^|]+") or v19

        if u72 and u72.root == v12 then
            u72.models = v18
            p = u72.p
            size = u72.size
            front = u72.front
            right = u72.right
            mid = u72.mid
            floor = u72.floor
            v12 = (p - mid):Dot(right)
            v2 = math.abs(v12)
            v1 = if not (math.max(size * 0.5, 0.5) < v2) then
                if not (0 <= ((Vector3.new(u71[1], u71[2], u71[3]) - mid):Dot(right))) then
                    -1
                else
                    1
            else
                if not (v12 > 0) then -1 else 1
            Unit = (front * 0.8191520442889918 + right * v1 * 0.573576436351046).Unit
            u249 = (CFrame.fromAxisAngle(Unit:Cross((Vector3.new(0, 1, 0))).Unit, -0.08726646259971647)):VectorToWorldSpace(Unit)
            v15 = true

            if not (0.001 < (math.abs(u74))) then
                v15 = 0.001 < (math.abs(u75))
            end

            FieldOfView = CurrentCamera.FieldOfView
            ViewportSize = CurrentCamera.ViewportSize
            u280 = math.tan((math.rad(FieldOfView * 0.5)))
            u290 = u280 * (0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1)
            u307 = math.max(math.max(size * 0.5, 0.5) / (u280 * 0.5), 2.5)

            function span(a1) -- Line: 235; upvalues: u72 (upval), u290 (val), u280 (val)
                local v1, v2, v3, v4
                local v5 = (1 / 0)
                local v6 = (-1 / 0)
                local v7 = (1 / 0)
                local v8 = (-1 / 0)

                for i, v in ipairs(u72.corners) do
                    v1 = a1:PointToObjectSpace(v)
                    v2 = -v1.Z

                    if v2 < 0.05 then
                        return nil
                    end

                    v3 = v1.X / (v2 * u290)
                    v4 = v1.Y / (v2 * u280)
                    v5 = math.min(v5, v3)
                    v6 = math.max(v6, v3)
                    v7 = math.min(v7, v4)
                    v8 = math.max(v8, v4)
                end

                return (math.max((v6 - v5) * 0.5, (v8 - v7) * 0.5))
            end

            function aim(a1, a2)
                -- Line: 250
                -- upvalues: u249 (val), u307 (val), u72 (upval), span (val), p (ref), floor (val), clear (upval)
                -- upvalues: u536 (val)
                local v1 = (CFrame.Angles(0, math.rad(a1), 0)):VectorToWorldSpace(u249)
                local v2 = v1:Cross((Vector3.new(0, 1, 0)))
                local v3 = 0.001 < v2.Magnitude
                    and (CFrame.fromAxisAngle(v2.Unit, (math.rad(a2)))):VectorToWorldSpace(v1)
                    or v1
                v2 = u307

                if u72.corners then
                    for i = 1, 2 do
                        v1 = span(CFrame.lookAt(p + v3 * v2, p))

                        if not v1 or not (v1 > 0.001) then
                            break
                        end

                        v2 = math.max(v2 * v1 / 0.5, 2.5)
                    end
                end

                local v4 = p + v3 * v2

                if v4.Y < floor then
                    v4 = Vector3.new(v4.X, floor, v4.Z)
                end

                return v4, (clear(u536, p, v4, u72.models)), v3
            end

            if v15 then
                v3 = aim(u74, u75)
            elseif not u72.turn then
                v6, v7 = aim(u13[1][1], u13[1][2])
                v3 = v6
                u72.turn = 1

                if not v7 then
                    v6 = nil
                    v7 = #u13

                    for i = 2, v7 do
                        v8, v9, v10 = aim(u13[i][1], u13[i][2])

                        if v9 then
                            v11 = v10:Dot(front)

                            if not v6 or v6 < v11 then
                                v6 = v11
                                v3 = v8
                                u72.turn = i
                            end
                        end
                    end
                end
            else
                v3 = aim(u13[u72.turn][1], u13[u72.turn][2])
            end

            writepose(v3, (p - v3).Unit)

            return
        end

        v19 = nil

        for i2, v in ipairs(v18) do
            success_2, err_2, v4 = pcall(v.GetBoundingBox, v)

            if success_2 and err_2 then
                v5 = v19 or {v16}

                for i3, j in ipairs({-0.5, 0.5}) do
                    for i4, k in ipairs({-0.5, 0.5}) do
                        for i5, n in ipairs({-0.5, 0.5}) do
                            table.insert(v5, (err_2 * (CFrame.new(v4.X * j, v4.Y * k, v4.Z * n))).Position)
                        end
                    end
                end
            end
        end

        v13, v14 = extent(u536)
        local Pivot = u536:GetPivot()
        local v20 = Vector3.new(Pivot.LookVector.X, 0, Pivot.LookVector.Z)
        v1 = Vector3.new(Pivot.RightVector.X, 0, Pivot.RightVector.Z)

        if v13 and not (v20.Magnitude < 0.001) and not (v1.Magnitude < 0.001) then
            u72 = {
                root = v12,
                p = v16,
                size = v17 or 8,
                corners = v19,
                models = v18,
                front = v20.Unit,
                right = v1.Unit,
                mid = (v13 + v14) * 0.5,
                floor = v13.Y + 0.6,
            }
            u74 = 0
            u75 = 0
            p = u72.p
            size = u72.size
            front = u72.front
            right = u72.right
            mid = u72.mid
            floor = u72.floor
            v12 = (p - mid):Dot(right)
            v2 = math.abs(v12)
            v1 = if not (math.max(size * 0.5, 0.5) < v2) then
                if not (0 <= ((Vector3.new(u71[1], u71[2], u71[3]) - mid):Dot(right))) then
                    -1
                else
                    1
            else
                if not (v12 > 0) then -1 else 1
            Unit = (front * 0.8191520442889918 + right * v1 * 0.573576436351046).Unit
            u249 = (CFrame.fromAxisAngle(Unit:Cross((Vector3.new(0, 1, 0))).Unit, -0.08726646259971647)):VectorToWorldSpace(Unit)
            v15 = true

            if not (0.001 < (math.abs(u74))) then
                v15 = 0.001 < (math.abs(u75))
            end

            FieldOfView = CurrentCamera.FieldOfView
            ViewportSize = CurrentCamera.ViewportSize
            u280 = math.tan((math.rad(FieldOfView * 0.5)))
            u290 = u280 * (0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1)
            u307 = math.max(math.max(size * 0.5, 0.5) / (u280 * 0.5), 2.5)

            function span(a1) -- Line: 235; upvalues: u72 (upval), u290 (val), u280 (val)
                local v1, v2, v3, v4
                local v5 = (1 / 0)
                local v6 = (-1 / 0)
                local v7 = (1 / 0)
                local v8 = (-1 / 0)

                for i, v in ipairs(u72.corners) do
                    v1 = a1:PointToObjectSpace(v)
                    v2 = -v1.Z

                    if v2 < 0.05 then
                        return nil
                    end

                    v3 = v1.X / (v2 * u290)
                    v4 = v1.Y / (v2 * u280)
                    v5 = math.min(v5, v3)
                    v6 = math.max(v6, v3)
                    v7 = math.min(v7, v4)
                    v8 = math.max(v8, v4)
                end

                return (math.max((v6 - v5) * 0.5, (v8 - v7) * 0.5))
            end

            function aim(a1, a2)
                -- Line: 250
                -- upvalues: u249 (val), u307 (val), u72 (upval), span (val), p (ref), floor (val), clear (upval)
                -- upvalues: u536 (val)
                local v1 = (CFrame.Angles(0, math.rad(a1), 0)):VectorToWorldSpace(u249)
                local v2 = v1:Cross((Vector3.new(0, 1, 0)))
                local v3 = 0.001 < v2.Magnitude
                    and (CFrame.fromAxisAngle(v2.Unit, (math.rad(a2)))):VectorToWorldSpace(v1)
                    or v1
                v2 = u307

                if u72.corners then
                    for i = 1, 2 do
                        v1 = span(CFrame.lookAt(p + v3 * v2, p))

                        if not v1 or not (v1 > 0.001) then
                            break
                        end

                        v2 = math.max(v2 * v1 / 0.5, 2.5)
                    end
                end

                local v4 = p + v3 * v2

                if v4.Y < floor then
                    v4 = Vector3.new(v4.X, floor, v4.Z)
                end

                return v4, (clear(u536, p, v4, u72.models)), v3
            end

            if v15 then
                v3 = aim(u74, u75)
            elseif not u72.turn then
                v6, v7 = aim(u13[1][1], u13[1][2])
                v3 = v6
                u72.turn = 1

                if not v7 then
                    v6 = nil
                    v7 = #u13

                    for m = 2, v7 do
                        v8, v9, v10 = aim(u13[m][1], u13[m][2])

                        if v9 then
                            v11 = v10:Dot(front)

                            if not v6 or v6 < v11 then
                                v6 = v11
                                v3 = v8
                                u72.turn = m
                            end
                        end
                    end
                end
            else
                v3 = aim(u13[u72.turn][1], u13[u72.turn][2])
            end

            writepose(v3, (p - v3).Unit)
        end
    end
)