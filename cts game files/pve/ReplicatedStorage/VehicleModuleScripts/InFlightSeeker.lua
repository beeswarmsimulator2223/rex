-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.InFlightSeeker
-- Decompile time: 59.57 ms

local CollectionService = game:GetService("CollectionService")
local Kinds = script:WaitForChild("Kinds")
local u10 = {}
u10.IR = require(Kinds:WaitForChild("IR"))
u10.ARH = require(Kinds:WaitForChild("ARH"))
u10.ARM = require(Kinds:WaitForChild("ARM"))
u10.TV = require(Kinds:WaitForChild("TV"))
u10.SARH = require(Kinds:WaitForChild("SARH"))
local u41 = {}
u41.__index = u41
u41.FOV_LOSS_GRACE = 0.35
u41.SMOKE_LOSS_GRACE = 0.35
local u47 = setmetatable(
    {},
    {__mode = "k"}
)
local u51 = setmetatable(
    {},
    {__mode = "k"}
)
local u55 = setmetatable(
    {},
    {__mode = "k"}
)
local u59 = setmetatable(
    {},
    {__mode = "k"}
)
local u61 = RaycastParams.new()
local u63 = RaycastParams.new()
local u64 = {
    BASE_TEMP = 90,
    MIN_DISTANCE = 1,
    LOCK_THRESHOLD = 0.01,
    MAX_RAYCAST_DISTANCE = 17850,
    AMBIENT_TEMP = 20,
    MIN_DETECT_DIFF = 3,
}
u41.CONFIG = u64

local function anyAlive(a1) -- Line: 41
    for i, v in ipairs(a1) do
        if v.Parent then
            return true
        end
    end

    return false
end

local function getCached(a1, a2, a3) -- Line: 48; upvalues: u59 (val)
    local v1 = a1[a2]

    if not v1 then
        v1 = a3(a2)
        a1[a2] = v1
        u59[a2] = (tick())

        return v1
    end

    if #v1 ~= 0 then
        for i, v in ipairs(v1) do
            if v.Parent then
                if true then
                    return v1
                end

                v1 = a3(a2)
                a1[a2] = v1
                u59[a2] = (tick())

                return v1
            end
        end

        if true then
            if tick() - (u59[a2] or 0) < 1 then
                return v1
            end

            v1 = a3(a2)
            a1[a2] = v1
            u59[a2] = (tick())

            return v1
        end
    end

    return v1
end

local function buildBoundingBoxes(a1) -- Line: 60
    local v1 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v.Name == "Bounding Box" and v:IsA("BasePart") then
            table.insert(v1, v)
        end
    end

    return v1
end

local function buildArmourParts(a1) -- Line: 70
    local v1 = {}
    local Hull = a1:FindFirstChild("Hull")

    if Hull then
        local v2 = Hull:FindFirstChild("Bounding Box", true)

        if v2 then
            table.insert(v1, v2)
        end
    end

    local Turret = a1:FindFirstChild("Turret")

    if Turret then
        for i, v in ipairs(Turret:GetDescendants()) do
            if v.Name == "Turret" and v:IsA("Model") and v:FindFirstChild("Bounding Box") then
                table.insert(v1, (v:FindFirstChild("Bounding Box")))
                break
            end
        end
    end

    local Fuselage = a1:FindFirstChild("Fuselage")

    if Fuselage and Fuselage:IsA("Folder") then
        for i2, i3 in ipairs(Fuselage:GetDescendants()) do
            if i3.Name == "Bounding Box" and i3:IsA("BasePart") then
                table.insert(v1, i3)
            end
        end
    end

    return v1
end

local function buildHitboxes(a1) -- Line: 101
    local v1 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "Hitbox" then
            table.insert(v1, v)
        end
    end

    return v1
end

function u41.getArmourParts(a1) -- Line: 111; upvalues: getCached (val), u47 (val), buildArmourParts (val)
    return (getCached(u47, a1, buildArmourParts))
end

function u41.getHitboxes(a1) -- Line: 115; upvalues: getCached (val), u51 (val), buildHitboxes (val)
    return (getCached(u51, a1, buildHitboxes))
end

function u41.getBoundingBoxes(a1, a2) -- Line: 119; upvalues: getCached (val), u55 (val), buildBoundingBoxes (val)
    if not a2 then
        return {}
    end

    return (getCached(u55, a2, buildBoundingBoxes))
end

function u41.inFOV(a1, a2, a3, a4) -- Line: 124
    return math.acos((math.clamp(a3:Dot((a1 - a2).Unit), -1, 1))) <= a4
end

local function raycastLOS(a1, a2, a3) -- Line: 130
    local v1, v2
    local v3 = a2 - a1
    local Magnitude = v3.Magnitude

    if Magnitude < 0.001 then
        return nil, a2
    end

    local v4 = v3 / Magnitude
    v3 = 0

    while v3 < Magnitude do
        v1 = math.min(Magnitude - v3, 10000)
        v2 = workspace:Raycast(a1 + v4 * v3, v4 * v1, a3)

        if v2 then
            return v2.Instance, v2.Position
        end

        v3 = v3 + v1
    end

    return nil, a2
end

u41.raycastLOS = raycastLOS

function u41:prepareLOSParams(a2) -- Line: 146; upvalues: CollectionService (val), u61 (val)
    local v1 = {self.shell, self.chassis}

    if a2 then
        local Hull = a2:FindFirstChild("Hull")
        local Turret = a2:FindFirstChild("Turret")
        local Fuselage = a2:FindFirstChild("Fuselage")

        if Hull then
            table.insert(v1, Hull)
        end

        if Turret then
            table.insert(v1, Turret)
        end

        if Fuselage then
            table.insert(v1, Fuselage)
        end

        for i, v in ipairs(self:getBoundingBoxes(a2)) do
            table.insert(v1, v)
        end
    end

    local _ipairs = ipairs
    local _smokeList = self._smokeList or CollectionService:GetTagged("SmokeObj")

    for i2, i3 in _ipairs(_smokeList) do
        table.insert(v1, i3)
    end

    u61.ExcludeInstances = v1

    return u61
end

function u41:smokeObstructed(a2, a3) -- Line: 171; upvalues: CollectionService (val), u63 (val), raycastLOS (val)
    if self.shell and self.shell:GetAttribute("IgnoreSmoke") then
        return false
    end

    local _smokeList = self._smokeList or CollectionService:GetTagged("SmokeObj")

    if #_smokeList == 0 then
        return false
    end

    u63.IncludeInstances = _smokeList

    return raycastLOS(a2, a3, u63) ~= nil
end

function u41:visibleWithParams(a2, a3, a4) -- Line: 181; upvalues: u64 (val), raycastLOS (val)
    local v1 = a2 - a3

    if u64.MAX_RAYCAST_DISTANCE < v1.Magnitude or self:smokeObstructed(a3, a2) then
        return false
    end

    local v2, v3 = raycastLOS(a3, a2, a4)

    if not v2 then
        return true
    end

    local Magnitude_2 = (v3 - a3).Magnitude

    return v1.Magnitude - 1 <= Magnitude_2
end

function u41.visible(a1, a2, a3, a4, a5) -- Line: 194; upvalues: u64 (val)
    if a4 and a4.Parent then
        if u64.MAX_RAYCAST_DISTANCE < (a2 - a3).Magnitude then
            return false
        end

        if a1.kind.skipLOS then
            return true
        end

        return a1:visibleWithParams(a2, a3, (a1:prepareLOSParams(a5)))
    end

    return false
end

function u41.new(a1, a2) -- Line: 201; upvalues: u41 (val)
    return (setmetatable(
        {
            tjm = a1,
            [2] = a2,
            seenflare = false,
            lastcheck = tick(),
            lastscan = 0,
        },
        u41
    ))
end

local function resolveKind(a1) -- Line: 211; upvalues: u10 (val)
    return u10[a1 and a1:GetAttribute("SeekerType")] or u10.IR
end

function u41.preArmFlareCheck(a1, a2, a3) -- Line: 216; upvalues: CollectionService (val)
    if a2 and a2:GetAttribute("ir") then
        local Magnitude, Position, VehiclesSim, _workspace, v1

        if a2:GetAttribute("SeekerType") == "TV" then
            return nil, nil
        end

        local SeekerHead = a2:FindFirstChild("SeekerHead")

        if not SeekerHead then
            return nil, nil
        end

        local WorldPosition = SeekerHead.WorldPosition
        local LookVector = a2.CFrame.LookVector
        local v2 = math.rad((a2:GetAttribute("FoV")) or 30) / 2
        local v3 = nil
        local v4 = 0
        local v5 = nil
        local v6, v7 = a1, a3

        for k, v in pairs(CollectionService:GetTagged("heatsource")) do
            if v and v:IsA("BasePart") and v.Parent then
                _workspace = workspace

                if v:IsDescendantOf(_workspace) then
                    VehiclesSim = workspace.VehiclesSim

                    if not v:IsDescendantOf(VehiclesSim) and v ~= v7 and not v:IsDescendantOf(v7) then
                        if v.Name == "Flare" or v.Name == "FlarePart" or v:HasTag("flare") then
                            Position = v.Position
                            v1 = Position - WorldPosition
                            Magnitude = v1.Magnitude

                            if not (Magnitude < 1)
                                and not (v2
                                    < math.acos((math.clamp(LookVector:Dot(v1 / Magnitude), -1, 1)))) then
                                v1 = (v:GetAttribute("Temp") or 900) / (Magnitude * Magnitude)

                                if v4 < v1 then
                                    v4 = v1
                                    v3 = v
                                    v5 = Position
                                end
                            end
                        end
                    end
                end
            end
        end

        if not v3 then
            return nil, nil
        end

        v6.seenflare = true
        v6.flaretarget = v3
        v6.lockedobj = v3
        v6.bestpos = v5

        return v3, CFrame.new()
    end

    return nil, nil
end

function u41.preArmSmokeCheck(a1, a2, a3, a4, a5) -- Line: 266; upvalues: u41 (val)
    if a1.preArmSmokeBroken then
        return true
    end

    if a2 and a5 then
        local v1 = a2:GetAttribute("SeekerType") or "IR"

        if v1 ~= "IR" and v1 ~= "TV" then
            return false
        end

        if a3 and a3.Parent then
            a1.shell = a1.shell or a2
            local SeekerHead = a2:FindFirstChild("SeekerHead")
            local WorldPosition = SeekerHead and SeekerHead.WorldPosition or a2.Position
            local Position = a4 and (a3.CFrame * a4).Position or a3.Position

            if not a1:smokeObstructed(WorldPosition, Position) then
                a1.preArmSmokeLostAt = nil
                return false
            end

            a1.preArmSmokeLostAt = a1.preArmSmokeLostAt or a5
            local Attribute = a2:GetAttribute("SmokeLossGrace") or u41.SMOKE_LOSS_GRACE

            if not (Attribute <= a5 - a1.preArmSmokeLostAt) then
                return false
            end

            a1.preArmSmokeBroken = true
            a1.smokeBroken = true

            return true
        end

        return false
    end

    return false
end

function u41:stampIOG(a2) -- Line: 292
    if a2 and self.shell then
        if self.kind and self.kind.name == "ARM" then
            self.shell:SetAttribute("IOG_X", a2.X)
            self.shell:SetAttribute("IOG_Y", a2.Y)
            self.shell:SetAttribute("IOG_Z", a2.Z)
        end
    end
end

function u41.seekerprocess(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 300
    -- upvalues: u10 (val), u41 (val), CollectionService (val)
    if a2 and a2:FindFirstChild("SeekerHead") then
        local v1, v2
        local v3 = a9 or tick()
        a1.shell = a2
        a1.chassis = a5
        a1.gb = a6
        local kind = a1.kind or u10[a2 and a2:GetAttribute("SeekerType")] or u10.IR
        a1.kind = kind

        if a1.kind.honoursFlares and a1.seenflare then
            if a1.flaretarget and a1.flaretarget.Parent then
                return a1.flaretarget, a1.flaretarget.Position, a1.lastlocktick
            end

            a1.seenflare = false
            a1.flaretarget = nil
            a1.lockedobj = nil
        end

        if not a1.seekeroffset then
            a1.seekeroffset = a2.SeekerHead.CFrame
            local lockedobj = nil
            local bestpos_2 = nil

            if not a1.preArmSmokeBroken then
                if not a3 then
                    if a7 and a7.bestpos then
                        lockedobj = a7.lockedobj
                        bestpos_2 = a7.bestpos
                    end
                elseif a3.Parent then
                    lockedobj = a3
                    bestpos_2 = a7 and not (a7.lockedobj ~= a3) and a7.bestpos
                        or a3.Position
                elseif a7 and a7.bestpos then
                    lockedobj = a7.lockedobj
                    bestpos_2 = a7.bestpos
                end
            end

            if bestpos_2 then
                local Unit_3
                local SeekerHead = a2.SeekerHead
                local Parent = SeekerHead.Parent
                local v4 = math.rad((a2:GetAttribute("Gimbal")) or 30) / 2
                local WorldPosition = SeekerHead.WorldPosition
                local LookVector = a2.CFrame.LookVector
                local Unit = (bestpos_2 - WorldPosition).Unit

                if not ((math.acos((math.clamp(LookVector:Dot(Unit), -1, 1)))) <= v4) then
                    v2 = LookVector:Cross(Unit)
                    Unit_3 = if not (0.001 < v2.Magnitude) then
                        LookVector
                    else
                        (CFrame.fromAxisAngle(v2.Unit, v4) * LookVector).Unit
                else
                    Unit_3 = Unit
                end

                SeekerHead.CFrame = Parent.CFrame:ToObjectSpace((CFrame.lookAt(WorldPosition, WorldPosition + Unit_3, (Vector3.new(0, 1, 0)))))
                a1.lockedobj = lockedobj
                a1.bestpos = bestpos_2
                a1.lasttarget = a1.lockedobj
                a1.lasttargetoffset = a1.bestpos
                a1.didImmediateSnap = true
            end
        end

        if not a1.launchedat then
            a1.launchedat = v3
        end

        a1.Head = a2.SeekerHead
        local v5 = math.rad((a2:GetAttribute("FoV")) or 30) / 2

        if a1.kind.name == "ARM"
            and a1.lockedobj
            and a1.lockedobj:GetAttribute("Active") ~= true then
            a1:stampIOG(a1.bestpos or a1.lockedobj.Position)

            a1.lockedobj = nil
            a1.bestpos = nil

            if a7 and a7.targetList then
                a7.targetList[1] = nil
            end
        end

        if a1.lockedobj
            or a7 and a7.targetList and a7.targetList[1] and a7.targetList[1].target then
            local Head = a1.Head
            local lockedobj_2 = a1.lockedobj or a7.targetList[1].target
            v1 = math.rad((a2:GetAttribute("Gimbal")) or 30) / 2
            local bestpos_4 = a1.bestpos or lockedobj_2 and lockedobj_2.Position

            if not lockedobj_2 or not lockedobj_2.Parent then
                a1:stampIOG(bestpos_4)

                a1.lockedobj = nil
                a1.bestpos = nil

                if a7 and a7.targetList then
                    a7.targetList[1] = nil
                end

                Head.CFrame = Head.CFrame:Lerp(a1.seekeroffset, 1 - (math.exp(-8 * a8)))
            elseif bestpos_4 then
                local Position = (Head.Parent.CFrame * Head.CFrame).Position
                local LookVector_2 = a2.CFrame.LookVector
                local v6 = bestpos_4 - Position
                local Unit_4 = 0.0001 < v6.Magnitude and v6.Unit or LookVector_2

                if v1 < math.acos((math.clamp(LookVector_2:Dot(Unit_4), -1, 1))) then
                    v2 = LookVector_2:Cross(Unit_4)
                    Unit_4 = if not (0.0001 < v2.Magnitude) then
                        LookVector_2
                    else
                        (CFrame.fromAxisAngle(v2.Unit, v1) * LookVector_2).Unit
                end

                Head.WorldCFrame = CFrame.lookAt(Position, Position + Unit_4)
                v6 = tonumber((a2:GetAttribute("SeekerArm"))) or 4

                if a1.kind.illuminationLock
                    or u41.inFOV(bestpos_4, Position, Unit_4, v5)
                    or not (v6 < v3) then
                    a1.fovLostAt = nil
                else
                    a1.fovLostAt = a1.fovLostAt or v3

                    if (a2:GetAttribute("FoVLossGrace") or u41.FOV_LOSS_GRACE) <= v3 - a1.fovLostAt then
                        a1:stampIOG(bestpos_4)

                        a1.lockedobj = nil
                        a1.bestpos = nil
                        a1.fovLostAt = nil

                        if a7 and a7.targetList then
                            a7.targetList[1] = nil
                        end
                    end
                end

                if a1.kind.smokeBlocks and v6 < v3 then
                    if not a1:smokeObstructed(Position, bestpos_4) then
                        a1.smokeLostAt = nil
                    else
                        a1.smokeLostAt = a1.smokeLostAt or v3
                        local Attribute_6 = a2:GetAttribute("SmokeLossGrace") or u41.SMOKE_LOSS_GRACE

                        if Attribute_6 <= v3 - a1.smokeLostAt then
                            a1.smokeBroken = true
                            a1.lockedobj = nil
                            a1.bestpos = nil
                            a1.smokeLostAt = nil
                            a1.fovLostAt = nil

                            if a7 and a7.targetList then
                                a7.targetList[1] = nil
                            end
                        end
                    end
                end
            end
        end

        if a7
            and v3 - a1.launchedat <= 0.5
            and a7.targetList
            and a7.targetList[1]
            and not a2:GetAttribute("GoneDumb")
            and not a1.smokeBroken then
            if not a1.lockedobj then
                a1.lockedobj = a7.targetList[1].target
                a1.bestpos = a7.bestpos
            end

            if not a1.lasttarget then
                a1.lasttarget = a1.lockedobj
                a1.lasttargetoffset = a1.bestpos
            end
        end

        local v7 = v3

        if v7 - (a1.lastscan or 0) < 0.1 then
            if a1.lockedobj and not a1.lockedobj.Parent then
                a1.lockedobj = nil
                a1.bestpos = nil
            end

            return a1.lockedobj, a1.bestpos, a1.lastlocktick
        end

        a1.lastscan = v7
        a1._smokeList = CollectionService:GetTagged("SmokeObj")

        debug.profilebegin("seekerprocess.scan")

        v1 = {}
        a1.kind.collectTargets(a1, a1.Head.WorldCFrame.Position, a1.Head.WorldCFrame.LookVector, v5, a2:GetAttribute("Sensitivity") or 8, v1)

        table.sort(
            v1,
            function(a1, a2) -- Line: 490
                return a2.strength < a1.strength
            end
        )

        if not (#v1 > 0) then
            if not a1.lockedobj or not a1.lockedobj.Parent then
                a1.lockedobj = nil
                a1.bestpos = nil
                a1.targetList = {}
            end

            a1.sunlocked = false
            debug.profileend()

            return a1.lockedobj, a1.bestpos, a1.lastlocktick
        end

        local v8 = v1[1]

        if not a1.kind.honoursFlares then
            a1.lockedobj = v8.target
            a1.bestpos = v8.position
            a1.targetList = v1
            a1.sunlocked = false

            debug.profileend()

            return a1.lockedobj, a1.bestpos, a1.lastlocktick
        end

        if v8.target.Name ~= "Flare"
            and v8.target.Name ~= "FlarePart"
            and not v8.target:HasTag("flare") then
            a1.lockedobj = v8.target
            a1.bestpos = v8.position
            a1.targetList = v1
            a1.sunlocked = false

            debug.profileend()

            return a1.lockedobj, a1.bestpos, a1.lastlocktick
        end

        a1.seenflare = true
        a1.flaretarget = v8.target
        a1.lockedobj = v8.target
        a1.bestpos = v8.position
        a1.targetList = v1

        debug.profileend()

        return a1.lockedobj, a1.bestpos, a1.lastlocktick
    end
end

return u41