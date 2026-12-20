-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.LandingGearBackupWorking
-- Decompile time: 27.66 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local u10 = {}
u10.__index = u10

local function loadAdjustedGrip(a1, a2) -- Line: 38
    if a1 <= 0 then
        return 0
    end

    local v1 = (a1 / 5000) ^ -0.15000000000000002

    return a1 * a2 * v1
end

local function pacejkaScale(a1) -- Line: 44
    return math.sin((math.atan(8 * (a1 / 0.9))) * 1.6) / 0.7360973961456656
end

function u10.new(a1, a2, a3) -- Line: 49; upvalues: u10 (val), RunService (val)
    local v1, v2, v3, v4
    local u228 = setmetatable(
        {},
        u10
    )
    u228.model = a1
    u228.config = a2
    u228.heliModules = a3
    u228.body = a1
    u228.wheels = {}
    u228.connections = {}
    u228._steerAngleDeg = 0
    u228._grounded = false
    u228._brakeEngagement = 0
    local Wheels = a1:FindFirstChild("Wheels")

    if not Wheels then
        return u228
    end

    local v5 = {a1.Parent or a1}

    for i, v in ipairs(Wheels:GetChildren()) do
        if v:IsA("BasePart") then
            v.CanCollide = false

            if v:GetAttribute("Stiffness") == nil then
                v:SetAttribute("Stiffness", 600)
            end

            if v:GetAttribute("Damping") == nil then
                v:SetAttribute("Damping", 50)
            end

            if v:GetAttribute("BrakeForce") == nil then
                v:SetAttribute("BrakeForce", 1.5)
            end

            if v:GetAttribute("TireGrip") == nil then
                v:SetAttribute("TireGrip", 0.55)
            end

            if v:GetAttribute("RollFriction") == nil then
                v:SetAttribute("RollFriction", 0.005)
            end

            if v:GetAttribute("BrakeFrictionMult") == nil then
                v:SetAttribute("BrakeFrictionMult", 1.8)
            end

            if v:GetAttribute("SteerAuthority") == nil then
                v:SetAttribute("SteerAuthority", 0.7)
            end

            v1 = math.max(v.Size.X, v.Size.Y, v.Size.Z) * 0.5
            v3 = u228.body.CFrame:ToObjectSpace(v.CFrame).Position
                - Vector3.new(0, v1, 0)
            v2 = string.find(string.lower(v.Name), "nose") ~= nil

            if v:GetAttribute("OleoCurve") == nil then
                v:SetAttribute("OleoCurve", if not v2 then 1.5 else 1)
            end

            v1 = v:FindFirstChild("Visual")
            v4 = 0

            if v1 and v1:IsA("BasePart") then
                v4 = math.max(v1.Size.X, v1.Size.Y, v1.Size.Z) * 0.5
                v1.Anchored = true
                v1.CanCollide = false

                table.insert(v5, v1)
            end

            table.insert(v5, v)

            table.insert(
                u228.wheels,
                {
                    part = v,
                    localOffset = v3,
                    isNoseWheel = v2,
                    visual = v1,
                    visualRadius = v4,
                    stiffness = v:GetAttribute("Stiffness"),
                    damping = v:GetAttribute("Damping"),
                    oleoCurve = v:GetAttribute("OleoCurve"),
                    brakeForce = v:GetAttribute("BrakeForce"),
                    tireGrip = v:GetAttribute("TireGrip"),
                    rollFriction = v:GetAttribute("RollFriction"),
                    brakeFrictionMult = v:GetAttribute("BrakeFrictionMult"),
                    steerAuthority = v:GetAttribute("SteerAuthority"),
                }
            )
        end
    end

    u228.rayParams = RaycastParams.new()
    u228.rayParams.ExcludeInstances = v5
    u228.rayParams.IgnoreWater = true

    function _G.helibrake(a1, a2) -- Line: 137
        if a1 ~= nil then
            local _shared = shared
            _shared.brakeActive = not not a1
        end

        shared.brakeStrength = a2 or 1
    end

    u228.connections.step = RunService.PreSimulation:Connect(function(a1) -- Line: 144; upvalues: u228 (val)
        u228:_step(a1)
    end)
    u228.connections.render = RunService.RenderStepped:Connect(function() -- Line: 148; upvalues: u228 (val)
        u228:_updateVisuals()
    end)

    return u228
end

function u10:_updateSteering(a2, a3, a4) -- Line: 155; upvalues: UserInputService (val)
    local v1 = 0

    if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
        v1 = 1
    elseif UserInputService:IsKeyDown(Enum.KeyCode.E) then
        v1 = -1
    end

    if (math.abs(v1)) > 0.01 then
        self._steerAngleDeg = math.clamp(self._steerAngleDeg + v1 * 1.5 * a2, -35, 35)
        return
    end

    local v2 = (math.abs((a3:Dot(a4.LookVector))) * 0.5 + 1) * 10 * a2

    if math.abs(self._steerAngleDeg) <= v2 then
        self._steerAngleDeg = 0
        return
    end

    self._steerAngleDeg = self._steerAngleDeg - math.sign(self._steerAngleDeg) * v2
end

function u10:_step(a2) -- Line: 180; types: self: table, a2: number
    local body = self.body

    if body and body.Parent and not (a2 <= 0) then
        local Magnitude, Magnitude_2, Normal, brakeFrictionMult, tireGrip, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
            v11, v12, v13, v14, v15

        if a2 > 0.05 then
            a2 = 0.05
        end

        if _G.keybindSystem and _G.keybindSystem.isActionActive then
            local _shared = shared
            _shared.brakeActive = not not _G.keybindSystem:isActionActive("helibrake")
        end

        local AssemblyLinearVelocity = body.AssemblyLinearVelocity
        local AssemblyAngularVelocity = body.AssemblyAngularVelocity
        local AssemblyCenterOfMass = body.AssemblyCenterOfMass
        local CFrame_2 = body.CFrame
        local UpVector = CFrame_2.UpVector
        local RightVector = CFrame_2.RightVector
        local LookVector = CFrame_2.LookVector

        self:_updateSteering(a2, AssemblyLinearVelocity, CFrame_2)

        local v16 = shared.brakeActive == true
        local v17 = shared.brakeStrength or 1
        local v18 = a2 / 0.7

        if not v16 then
            self._brakeEngagement = math.max(self._brakeEngagement - v18 * 2, 0)
        else
            self._brakeEngagement = math.min(self._brakeEngagement + v18, 1)
        end

        local _brakeEngagement = self._brakeEngagement
        local v19 = false
        local v20 = self

        for i, v in ipairs(self.wheels) do
            v2 = CFrame_2 * v.localOffset + UpVector * 5
            v1 = workspace:Raycast(v2, -UpVector * 5, v20.rayParams)

            if v1 then
                v3 = 5 - (v1.Position - v2).Magnitude

                if not (v3 <= 0) then
                    v19 = true
                    Normal = v1.Normal
                    v5 = AssemblyLinearVelocity
                        + AssemblyAngularVelocity:Cross(v1.Position - AssemblyCenterOfMass)
                    v6 = v5:Dot(Normal)
                    v7 = body.AssemblyMass / #v20.wheels
                    v8 = math.clamp(v3 / 5, 0, 1)
                    v3 = v.stiffness * 5 * v8 ^ v.oleoCurve
                    v8 = if not (v6 < 0) then 0.4 else 2.5
                    v8 = v3 + -v.damping * v8 * v6

                    if v8 < 0 then
                        v8 = 0
                    end

                    body:ApplyImpulseAtPosition(Normal * v8 * a2, v2)

                    v9 = not v.isNoseWheel
                    v6 = RightVector - Normal * RightVector:Dot(Normal)
                    Magnitude = v6.Magnitude

                    if Magnitude > 0.0001 then
                        v6 = v6 / Magnitude
                    end

                    v2 = LookVector - Normal * LookVector:Dot(Normal)
                    Magnitude_2 = v2.Magnitude

                    if Magnitude_2 > 0.0001 then
                        v2 = v2 / Magnitude_2
                        v4 = v5:Dot(v2)

                        if v9 and Magnitude > 0.0001 then
                            v10 = v5:Dot(v6)
                            v12 = _brakeEngagement * math.clamp(math.abs(v4) / 8, 0, 1)
                                * 0.55
                            v11 = v.tireGrip * (1 - v12)

                            if not (v8 <= 0) then
                                v14 = (v8 / 5000) ^ -0.15000000000000002
                                v12 = v8 * v11 * v14
                            else
                                v12 = 0
                            end

                            v11 = -v10 * v7
                            v13 = v12
                                * (math.sin((math.atan(8 * ((math.abs(v10)) / 0.9))) * 1.6)
                                    / 0.7360973961456656)
                                * a2

                            if v13 < v11 then
                                v11 = v13
                            end

                            if v11 < -v13 then
                                v11 = -v13
                            end

                            body:ApplyImpulseAtPosition(v6 * v11, v1.Position)
                        end

                        brakeFrictionMult = v16 and v9 and v.brakeFrictionMult or 1
                        v10 = -v4 * v7
                        v11 = v8 * v.rollFriction * brakeFrictionMult * a2

                        if v11 < v10 then
                            v10 = v11
                        end

                        if v10 < -v11 then
                            v10 = -v11
                        end

                        if 1e-06 < (math.abs(v10)) then
                            body:ApplyImpulseAtPosition(v2 * v10, v1.Position)
                        end

                        if v9 and _brakeEngagement > 0 then
                            v11 = v8 * v.brakeForce * v17 * _brakeEngagement
                            v10 = -math.sign(v4) * v11 * a2
                            v11 = v7 * math.abs(v4) * 0.6

                            if v11 < math.abs(v10) then
                                v10 = math.sign(v10) * v11
                            end

                            body:ApplyImpulseAtPosition(v2 * v10, v1.Position)
                        end

                        if v.isNoseWheel and Magnitude > 0.0001 then
                            v12 = math.abs(v20._steerAngleDeg)

                            if v12 > 0.01 then
                                v9 = math.abs(v4)
                                v5 = 1 / (v9 * 0.5 + 1)
                                v2 = math.clamp(v9 / 4, 0, 1) * 1 + 0
                                v5 = math.sin((math.rad(v20._steerAngleDeg)) * v5) * v4
                                v9 = -v5 * v7 * v.steerAuthority * v2
                                tireGrip = v.tireGrip

                                if not (v8 <= 0) then
                                    v15 = (v8 / 5000) ^ -0.15000000000000002
                                    v12 = v8 * tireGrip * v15
                                else
                                    v12 = 0
                                end

                                v13 = v12
                                    * (math.sin((math.atan(8 * ((math.abs(v5)) / 0.9))) * 1.6)
                                        / 0.7360973961456656)
                                    * a2
                                    * v2

                                if v13 < v9 then
                                    v9 = v13
                                end

                                if v9 < -v13 then
                                    v9 = -v13
                                end

                                body:ApplyImpulseAtPosition(v6 * v9, v1.Position)
                            end
                        end
                    end
                end
            end
        end

        v20._grounded = v19
    end
end

function u10:_updateVisuals() -- Line: 308
    local body = self.body

    if body and body.Parent then
        local v1, v2, v3
        local CFrame_2 = body.CFrame
        local UpVector = CFrame_2.UpVector
        local v4 = CFrame_2 - CFrame_2.Position
        local v5 = self

        for i, v in ipairs(self.wheels) do
            if v.visual then
                v1 = CFrame_2 * v.localOffset + UpVector * 5
                v3 = workspace:Raycast(v1, -UpVector * 5, v5.rayParams)
                v2 = if not v3 then
                    v1 - UpVector * 5 + UpVector * v.visualRadius
                else
                    v3.Position + UpVector * v.visualRadius
                v1 = CFrame.new()

                if v.isNoseWheel then
                    v1 = CFrame.fromAxisAngle(UpVector, (math.rad(v5._steerAngleDeg)))
                end

                v.visual.CFrame = CFrame.new(v2) * v1 * v4
            end
        end
    end
end

function u10.IsGrounded(a1) -- Line: 340
    return a1._grounded == true
end

function u10.Destroy(a1) -- Line: 344
    for i, j in a1.connections do
        j:Disconnect()
    end

    table.clear(a1.connections)
    table.clear(a1.wheels)
end

return u10