-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.ZoomController.Popper
-- Decompile time: 27.59 ms

local Players = game:GetService("Players")
local CurrentCamera = game.Workspace.CurrentCamera
local min = math.min
local tan = math.tan
local rad = math.rad
local new = Ray.new

local function getTotalTransparency(a1) -- Line: 11
    return 1 - (1 - a1.Transparency) * (1 - a1.LocalTransparencyModifier)
end

local function eraseFromEnd(a1, a2) -- Line: 15
    local v1 = #a1
    local v2 = a2 + 1

    for i = v1, v2, -1 do
        a1[i] = nil
    end
end

local u15 = nil
local u16 = nil

local function updateProjection()
    -- Line: 22
    -- upvalues: CurrentCamera (val), rad (val), u16 (ref), tan (val), u15 (ref)
    local v1 = rad(CurrentCamera.FieldOfView)
    local ViewportSize = CurrentCamera.ViewportSize
    local v2 = ViewportSize.X / ViewportSize.Y
    u16 = tan(v1 / 2) * 2
    u15 = v2 * u16
end

;(CurrentCamera:GetPropertyChangedSignal("FieldOfView")):Connect(updateProjection)
;(CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(updateProjection)

local v1 = rad(CurrentCamera.FieldOfView)
local ViewportSize = CurrentCamera.ViewportSize
local v2 = ViewportSize.X / ViewportSize.Y
u16 = tan(v1 / 2) * 2
u15 = v2 * u16
local NearPlaneZ = CurrentCamera.NearPlaneZ

;(CurrentCamera:GetPropertyChangedSignal("NearPlaneZ")):Connect(function()
    -- Line: 37
    -- upvalues: NearPlaneZ (ref), CurrentCamera (val)
    NearPlaneZ = CurrentCamera.NearPlaneZ
end)

local u55 = {}
local u56 = {}

local function refreshIgnoreList() -- Line: 45; upvalues: u55 (ref), u56 (val)
    local v1 = 1
    u55 = {}

    for k, v in pairs(u56) do
        u55[v1] = v
        v1 = v1 + 1
    end
end

local function playerAdded(a1) -- Line: 54; upvalues: u56 (val), u55 (ref)
    a1.CharacterAdded:Connect(function(a1_2) -- Line: 55; upvalues: u56 (upval), a1 (val), u55 (upval)
        u56[a1] = a1_2
        local v1 = 1
        u55 = {}

        for k, v in pairs(u56) do
            u55[v1] = v
            v1 = v1 + 1
        end
    end)

    a1.CharacterRemoving:Connect(function() -- Line: 59; upvalues: u56 (upval), a1 (val), u55 (upval)
        u56[a1] = nil
        local v1 = 1
        u55 = {}

        for k, v in pairs(u56) do
            u55[v1] = v
            v1 = v1 + 1
        end
    end)

    if a1.Character then
        u56[a1] = a1.Character
        local v1 = 1
        u55 = {}

        for k, v in pairs(u56) do
            u55[v1] = v
            v1 = v1 + 1
        end
    end
end

Players.PlayerAdded:Connect(playerAdded)

Players.PlayerRemoving:Connect(function(a1) -- Line: 71; upvalues: u56 (val), u55 (ref)
    u56[a1] = nil
    local v1 = 1
    u55 = {}

    for k, v in pairs(u56) do
        u55[v1] = v
        v1 = v1 + 1
    end
end)

for i, v in ipairs(Players:GetPlayers()) do
    playerAdded(v)
end

local v3 = 1
u55 = {}

for k, i2 in pairs(u56) do
    u55[v3] = i2
    v3 = v3 + 1
end

local u99 = nil
local u100 = nil

;(CurrentCamera:GetPropertyChangedSignal("CameraSubject")):Connect(function()
    -- Line: 88
    -- upvalues: CurrentCamera (val), u100 (ref)
    local CameraSubject = CurrentCamera.CameraSubject

    if CameraSubject:IsA("Humanoid") then
        u100 = CameraSubject.RootPart
        return
    end

    if CameraSubject:IsA("BasePart") then
        u100 = CameraSubject
        return
    end

    u100 = nil
end)

local function canOcclude(a1) -- Line: 99; upvalues: u99 (ref)
    local CanCollide = false

    if 1 - (1 - a1.Transparency) * (1 - a1.LocalTransparencyModifier) < 0.25 then
        CanCollide = a1.CanCollide

        if CanCollide then
            CanCollide = false

            if u99 ~= (a1:GetRootPart() or a1) then
                CanCollide = not a1:IsA("TrussPart")
            end
        end
    end

    return CanCollide
end

local u111 = {}
v3 = Vector2.new(0.4, 0)
local v4 = Vector2.new(-0.4, 0)
local v5 = Vector2.new(0, -0.4)
local v6 = Vector2.new(0, 0.4)
u111[1] = v3
u111[2] = v4
u111[3] = v5
u111[4] = v6
u111[5] = Vector2.new(0, 0.2)

local function getCollisionPoint(a1, a2) -- Line: 118; upvalues: u55 (ref), new (val)
    local v1, v2, v3, v4, v5
    local v6 = #u55
    local v7, v8 = a1, a2

    while true do
        v1, v2 = workspace:FindPartOnRayWithIgnoreList(new(v7, v8), u55, false, true)

        if v1 then
            if v1.CanCollide then
                v3 = u55
                v5 = #v3
                v4 = v6 + 1

                for k = v5, v4, -1 do
                    v3[k] = nil
                end

                return v2, true
            end

            u55[#u55 + 1] = v1

            if not v1 then
                v1 = u55
                v4 = #v1
                v2 = v6 + 1

                for j = v4, v2, -1 do
                    v1[j] = nil
                end

                return v7 + v8, false
            end
        elseif not v1 then
            v1 = u55
            v4 = #v1
            v2 = v6 + 1

            for i = v4, v2, -1 do
                v1[i] = nil
            end

            return v7 + v8, false
        end
    end
end

local function queryPoint(a1, a2, a3, a4) -- Line: 138; upvalues: u55 (ref), NearPlaneZ (ref), new (val), u99 (ref)
    local CanCollide, Magnitude, v1, v2, v3, v4, v5, v6
    local v7 = #u55
    local v8 = a3 + NearPlaneZ
    local v9 = a1 + a2 * v8
    local v10 = (1 / 0)
    local v11 = (1 / 0)
    local v12 = a1
    local v13 = 0
    local v14, v15, v16 = a1, a4, a2

    repeat
        v1, v2 = workspace:FindPartOnRayWithIgnoreList(new(v12, v9 - v12), u55, false, true)
        v13 = v13 + 1

        if v1 then
            v3 = v13 >= 64
            CanCollide = false

            if 1 - (1 - v1.Transparency) * (1 - v1.LocalTransparencyModifier) < 0.25 then
                CanCollide = v1.CanCollide

                if CanCollide then
                    CanCollide = false

                    if u99 ~= (v1:GetRootPart() or v1) then
                        CanCollide = not v1:IsA("TrussPart")
                    end
                end
            end

            if CanCollide or v3 then
                v4 = {v1}
                v5 = workspace:FindPartOnRayWithWhitelist(new(v9, v2 - v9), v4, true)
                Magnitude = (v2 - v14).Magnitude

                if not v5 or v3 then
                    v11 = Magnitude
                else
                    v6 = false

                    if v15 then
                        v6 = workspace:FindPartOnRayWithWhitelist(new(v15, v9 - v15), v4, true)
                            or workspace:FindPartOnRayWithWhitelist(new(v9, v15 - v9), v4, true)
                    end

                    if v6 then
                        v11 = Magnitude
                    elseif v8 < v10 then
                        v10 = Magnitude
                    end
                end
            end

            u55[#u55 + 1] = v1
            v12 = v2 - v16 * 0.001
        end
    until v11 < (1 / 0) or not v1

    v1 = u55
    v4 = #v1
    v2 = v7 + 1

    for i = v4, v2, -1 do
        v1[i] = nil
    end

    return v10 - NearPlaneZ, v11 - NearPlaneZ
end

local function queryViewport(a1, a2)
    -- Line: 196
    -- upvalues: CurrentCamera (val), u15 (ref), u16 (ref), NearPlaneZ (ref), queryPoint (val)
    local v1, v2, v3, v4
    local p = a1.p
    local rightVector = a1.rightVector
    local upVector = a1.upVector
    local v5 = -a1.lookVector
    local ViewportSize = CurrentCamera.ViewportSize
    local v6 = (1 / 0)
    local v7 = (1 / 0)

    for i = 0, 1 do
        v1 = rightVector * ((i - 0.5) * u15)

        for j = 0, 1 do
            v2 = upVector * ((j - 0.5) * u16)
            v3, v4 = queryPoint(p + NearPlaneZ * (v1 + v2), v5, a2, CurrentCamera:ViewportPointToRay(ViewportSize.x * i, ViewportSize.y * j).Origin)

            if v4 < v6 then
                v6 = v4
            end

            if v3 < v7 then
                v7 = v3
            end
        end
    end

    return v7, v6
end

local function testPromotion(a1, a2, a3)
    -- Line: 234
    -- upvalues: getCollisionPoint (val), min (val), queryPoint (val), u111 (val)
    local v1
    local p = a1.p
    local rightVector = a1.rightVector
    local upVector = a1.upVector
    local v2 = -a1.lookVector

    for i = 0, (min(1.25, a3.rotVelocity.magnitude + ((getCollisionPoint(p, a3.posVelocity * 1.25)) - p).Magnitude / a3.posVelocity.magnitude)), 0.0625 do
        v1 = a3.extrapolate(i)

        if a2 <= queryPoint(v1.p, -v1.lookVector, a2) then
            return false
        end
    end

    for i2, v in ipairs(u111) do
        v1 = getCollisionPoint(p, rightVector * v.x + upVector * v.y)

        if queryPoint(v1, (p + v2 * a2 - v1).Unit, a2) == (1 / 0) then
            return false
        end
    end

    return true
end

return function(a1, a2, a3) -- Line: 275; upvalues: u99 (ref), u100 (ref), queryViewport (val), testPromotion (val)
    u99 = u100 and u100:GetRootPart() or u100
    local v1 = a2
    local v2, v3 = queryViewport(a1, a2)

    if v3 < v1 then
        v1 = v3
    end

    if v2 < v1 and testPromotion(a1, a2, a3) then
        v1 = v2
    end

    u99 = nil

    return v1
end