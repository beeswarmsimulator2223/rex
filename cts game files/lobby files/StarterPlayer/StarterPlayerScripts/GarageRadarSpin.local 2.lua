-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["GarageRadarSpin.local 2"]
-- Decompile time: 7.08 ms

local RunService = game:GetService("RunService")
local RadarCore = require(game.ReplicatedStorage.VehicleModuleScripts.TurretControls.Radar.RadarCore)
local VehiclesGarage = workspace:WaitForChild("VehiclesGarage")
local u18 = {}

local function release(a1) -- Line: 9; upvalues: u18 (val)
    local v1 = u18[a1]

    if not v1 then
        return
    end

    u18[a1] = nil

    for i, v in ipairs(v1.conns) do
        pcall(function() -- Line: 14; upvalues: v (val)
            v:Disconnect()
        end)
    end
end

local function manage(a1)
    -- Line: 18
    -- upvalues: u18 (val), VehiclesGarage (val), RadarCore (val), RunService (val), release (val)
    if not u18[a1] and typeof(a1) == "Instance" and a1:IsA("Model") then
        local u10 = {conns = {}, radars = {}, folders = {}}
        u18[a1] = u10

        local function regather()
            -- Line: 23
            -- upvalues: u18 (upval), a1 (val), u10 (val), VehiclesGarage (upval), RadarCore (upval)
            local v1 = u18[a1]

            if v1 == u10 and a1.Parent == VehiclesGarage then
                local HingeConstraint
                u10.folders = RadarCore.getRadarFolders(a1)
                v1 = {}

                for i, v in ipairs(a1:GetDescendants()) do
                    if v:IsA("BasePart") and v.Name == "Radar" then
                        HingeConstraint = v:FindFirstChildOfClass("HingeConstraint")

                        if HingeConstraint then
                            table.insert(
                                v1,
                                {
                                    part = v,
                                    hinge = HingeConstraint,
                                    origRate = HingeConstraint.AngularVelocity,
                                    hzAngle = v:GetAttribute("HzAngle") or 360,
                                }
                            )
                        end
                    end
                end

                u10.radars = v1
            end
        end

        local u16 = false

        local function scheduleRegather() -- Line: 44; upvalues: u16 (ref), regather (val)
            if u16 then
                return
            end

            u16 = true
            task.defer(function() -- Line: 47; upvalues: u16 (upval), regather (upval)
                u16 = false
                regather()
            end)
        end

        table.insert(
            u10.conns,
            (a1.DescendantAdded:Connect(function(a1) -- Line: 52; upvalues: u16 (ref), regather (val)
                if a1:IsA("BasePart") and a1.Name == "Radar" then
                    if u16 then
                        return
                    end

                    u16 = true
                    task.defer(function() -- Line: 47; upvalues: u16 (upval), regather (upval)
                        u16 = false
                        regather()
                    end)

                    return
                end

                if a1:IsA("HingeConstraint") then
                    if u16 then
                        return
                    end

                    u16 = true
                    task.defer(function() -- Line: 47; upvalues: u16 (upval), regather (upval)
                        u16 = false
                        regather()
                    end)
                end
            end))
        )

        table.insert(
            u10.conns,
            (a1.DescendantRemoving:Connect(function(a1) -- Line: 57; upvalues: u16 (ref), regather (val)
                if a1:IsA("BasePart") and a1.Name == "Radar" then
                    if u16 then
                        return
                    end

                    u16 = true
                    task.defer(function() -- Line: 47; upvalues: u16 (upval), regather (upval)
                        u16 = false
                        regather()
                    end)
                end
            end))
        )

        task.spawn(function() -- Line: 63; upvalues: regather (val), u10 (val), u18 (upval), a1 (val)
            local v1 = os.clock() + 5

            while os.clock() < v1 do
                regather()

                if #u10.radars > 0 and #u10.folders > 0 then
                    break
                end

                if u18[a1] ~= u10 then
                    break
                end

                task.wait(0.25)
            end
        end)

        table.insert(
            u10.conns,
            (RunService.Heartbeat:Connect(function()
                -- Line: 72
                -- upvalues: a1 (val), VehiclesGarage (upval), release (upval), u10 (val), RadarCore (upval)
                if a1.Parent ~= VehiclesGarage then
                    release(a1)
                    return
                end

                for i, v in ipairs(u10.radars) do
                    if v.hinge.Parent then
                        if not RadarCore.radarOperational(v.part, u10.folders) then
                            RadarCore.parkHinge(v.hinge, v.part:GetAttribute("RestTargetAngle"), v.origRate)
                        else
                            RadarCore.setupHinge(v.hinge, v.hzAngle, v.hzAngle / 2, v.origRate, (math.abs(v.origRate)))
                        end
                    end
                end
            end))
        )
    end
end

for i, v in ipairs(VehiclesGarage:GetChildren()) do
    manage(v)
end

VehiclesGarage.ChildAdded:Connect(manage)
VehiclesGarage.ChildRemoved:Connect(release)