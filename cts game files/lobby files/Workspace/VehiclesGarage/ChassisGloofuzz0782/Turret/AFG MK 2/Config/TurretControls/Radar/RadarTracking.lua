-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RadarTracking
-- Decompile time: 12.77 ms

local u0 = {}
local CollectionService = game:GetService("CollectionService")
local RadarCore = require(script.Parent.RadarCore)
local RadarEW = require(script.Parent.RadarEW)

local function resolveBasePart(a1) -- Line: 7
    if not a1 then
        return nil
    end

    if a1:IsA("BasePart") then
        return a1
    end

    return a1:FindFirstChild("HullNode") or a1:FindFirstChildWhichIsA("BasePart", true)
end

function u0.untrack(a1) -- Line: 14
    a1.pendingLock = false
    a1.isLocked = false
    a1.lockedModel = nil
    a1.lockedPart = nil
    shared.isTracking = false
    shared.trackedTarget = nil

    if a1.radarScript._clickCandidate then
        a1.radarScript._clickCandidate = nil
        a1.radarScript._clickCandidateIsDatalink = nil
    end

    for k, v in next, a1.lockLines do
        v:Destroy()
    end

    table.clear(a1.lockLines)
    table.clear(a1.lockedTargets)

    if a1.module.radarthread then
        task.cancel(a1.module.radarthread)

        a1.module.radarthread = nil
    end

    a1.datalinkCheckCounter = nil
end

function u0.handleBlipClick(a1, a2, a3) -- Line: 35; upvalues: CollectionService (val), RadarCore (val)
    if a1.vehicle:GetAttribute("Track") ~= true then
        return
    end

    local v1 = a1.datalinkBlips[a3] ~= nil
    local v2 = a2:IsDescendantOf(workspace.Drones)
    local v3 = a3:IsA("BasePart") and CollectionService:HasTag(a3, RadarCore.MISSILE_TAG)
    local v4 = a3:IsA("BasePart") and a3.Name == "Chaff"
    local v5 = a1._suppressStartTrack == true
    local v6 = a2

    if v2 then
        v6 = a2:FindFirstChild("Hitbox", true) or a3
    end

    if not v5 then
        if not v1 and not a1.radarScript.canLockTarget(v6) then
            return
        end

        if not v1 and not v3 and not v2 and not v4 then
            local TopPoint = v6:FindFirstChild("TopPoint", true)
                or v6:IsA("Model") and v6.PrimaryPart or v6
            local HullNode = v6:FindFirstChild("HullNode")
                or v6:IsA("Model") and v6.PrimaryPart or v6
            local v7 = {workspace.Vehicles, workspace.VehiclesSim, workspace.Drones}
            local _next = next
            local Tagged, Tagged_2 = a1.module.cs:GetTagged("SmokeObj")

            for k, v in _next, Tagged, Tagged_2 do
                table.insert(v7, v)
            end

            local v8 = select(1, a1.module.segmentRay(a1.vehicle.Position, TopPoint.Position + Vector3.new(0, 1.5, 0), v7, true))
            local v9 = select(1, (a1.module.segmentRay(a1.vehicle.Position, HullNode.Position + Vector3.new(0, 1.5, 0), v7, true)))

            if v8 and v9 then
                return
            end
        end

        if a1.module.radarthread then
            task.cancel(a1.module.radarthread)

            a1.module.radarthread = nil
        end

        a1.radarScript._clickCandidate = v6
        a1.radarScript._clickCandidateIsDatalink = v1
        shared.isTracking = true
        shared.trackedTarget = v6
    end

    a1.pendingLock = true

    for k2, i in next, a1.lockLines do
        i:Destroy()
    end

    table.clear(a1.lockLines)
    table.clear(a1.lockedTargets)

    a1.lockedModel = a2
    a1.lockedPart = a3
    a1.isLocked = true
    a1.lockedTargets[a3] = a2
    local Frame = Instance.new("Frame")
    Frame.Name = "LockLine"
    Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Frame.BorderSizePixel = 0
    Frame.ZIndex = (a1.tracks and a1.tracks.ZIndex or 2) + 1
    Frame.Parent = a1.scope
    a1.lockLines[a3] = Frame

    if not v5 and a1.module._startTrack then
        task.defer(function() -- Line: 100; upvalues: a1 (val), a3 (val)
            if a1.isLocked and a1.lockedPart == a3 then
                a1.module._startTrack()
            end

            task.wait(0.1)

            a1.pendingLock = false
        end)
        return
    end

    a1.pendingLock = false
end

function u0.handleScopeClick(a1, a2, a3, a4) -- Line: 112; upvalues: u0 (val)
    local part, v1, v2
    local v3 = (a2.X - a3.X) / a4.X
    local v4 = (a2.Y - a3.Y) / a4.Y
    local v5 = nil
    local v6 = (1 / 0)
    local _next = next
    local v7 = nil
    local v8 = a1

    for k, v in _next, a1.blips, v7 do
        if v.Visible and v.Parent then
            v1 = math.sqrt((v3 - v.Position.X.Scale) ^ 2 + (v4 - v.Position.Y.Scale) ^ 2)

            if v1 < 0.05 and v1 < v6 then
                v6 = v1
                v2 = v8.cache[k]
                part = v2 and v2.part

                if not part or not part:IsA("BasePart") then
                    part = if k then
                        if not k:IsA("BasePart") then
                            k:FindFirstChild("HullNode") or k:FindFirstChildWhichIsA("BasePart", true)
                        else
                            k
                    else
                        nil
                end

                if part then
                    v5 = {model = k, part = part}
                end
            end
        end
    end

    if v8.datalink then
        local blip

        for k2, i in next, v8.datalinkBlips do
            blip = i.blip

            if blip and blip.Visible and blip.Parent then
                v2 = math.sqrt((v3 - blip.Position.X.Scale) ^ 2 + (v4 - blip.Position.Y.Scale) ^ 2)

                if v2 < 0.05 and v2 < v6 then
                    v6 = v2
                    v5 = {isDatalink = true, model = i.parentModel, part = k2}
                end
            end
        end
    end

    if v5 then
        u0.handleBlipClick(v8, v5.model, v5.part)
        return
    end

    u0.untrack(v8)
end

function u0.updateLockLines(a1, a2) -- Line: 155; upvalues: u0 (val), RadarEW (val), RadarCore (val)
    if not shared.isTracking and not a1.pendingLock then
        for k, v in next, a1.lockLines do
            v.Visible = false
        end

        a1.isLocked = false
        a1.lockedModel = nil
        a1.lockedPart = nil
        a1.datalinkCheckCounter = nil

        return
    end

    if a1.isLocked and a1.lockedPart then
        a1.datalinkCheckCounter = (a1.datalinkCheckCounter or 0) + 1

        if 7 <= a1.datalinkCheckCounter then
            a1.datalinkCheckCounter = 0

            if a1.radarScript._clickCandidateIsDatalink
                and not a1.datalinkBlips[a1.lockedPart] then
                u0.untrack(a1)
                return
            end
        end

        if RadarEW.checkJamLockBreak(shared.jammereffect or 0, a1.lockedPart, a1.module.chassis, a1.vehicle, a2) then
            u0.untrack(a1)
            return
        end
    end

    a1.isLocked = shared.isTracking or false
    local Position = a1.vehicle.Position
    local v1, v2 = RadarCore.getYawVectors(workspace.CurrentCamera)

    for k2, i in next, a1.lockLines do
        if k2.Parent then
            a1:positionLockLine(i, k2, Position, v1, v2)
        else
            i:Destroy()

            a1.lockLines[k2] = nil
            a1.lockedTargets[k2] = nil

            if a1.lockedPart == k2 then
                a1.lockedModel = nil
                a1.lockedPart = nil
            end
        end
    end
end

function u0.setupCameraLock(a1) -- Line: 197
    return nil
end

function u0.checkChaffSwitch(a1) -- Line: 201; upvalues: RadarEW (val), u0 (val)
    if a1.isLocked and a1.lockedPart then
        local v1 = a1.cache[a1.lockedModel]

        if v1 and v1.type == "chaff" then
            return
        end

        local v2 = RadarEW.getBestChaffForLock(a1.vehicle.Position, a1.lockedPart, a1.vehicle:GetAttribute("ChaffRadius") or 50, a1)

        if not v2 then
            return
        end

        if a1.module.radarthread then
            task.cancel(a1.module.radarthread)

            a1.module.radarthread = nil
        end

        u0.untrack(a1)

        a1.isLocked = true
        a1.lockedModel = v2
        a1.lockedPart = v2
        a1.lockedTargets[v2] = v2
        shared.isTracking = true
        shared.trackedTarget = v2
        a1.radarScript._clickCandidate = v2
        a1.radarScript._clickCandidateIsDatalink = false

        if a1.module._startTrack then
            task.defer(a1.module._startTrack)
        end
    end
end

return u0