-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.InFlightSeeker.Kinds.ARM
-- Decompile time: 5.56 ms

local CollectionService = game:GetService("CollectionService")
local RadarBands = require(game.ReplicatedStorage.VehicleModuleScripts.RadarBands)
local v1 = {name = "ARM", skipLOS = false, honoursFlares = false, smokeBlocks = false}
local u16 = nil
local u17 = true

local function rebuild() -- Line: 17; upvalues: u16 (ref), CollectionService (val), u17 (ref)
    u16 = {}

    for i, v in ipairs(CollectionService:GetTagged("radarsource")) do
        if v:IsA("BasePart") and v.Parent then
            table.insert(u16, v)
        end
    end

    u17 = false
end

;(CollectionService:GetInstanceAddedSignal("radarsource")):Connect(function() -- Line: 27; upvalues: u17 (ref)
    u17 = true
end)

;(CollectionService:GetInstanceRemovedSignal("radarsource")):Connect(function() -- Line: 28; upvalues: u17 (ref)
    u17 = true
end)

local function getRadars() -- Line: 30; upvalues: u17 (ref), u16 (ref), rebuild (val)
    if u17 or not u16 then
        rebuild()
    end

    return u16
end

local function calculateLockStrength(a1, a2, a3) -- Line: 35
    local v1 = math.max(a1, a3)
    return a2 * 21241 / (v1 * v1)
end

function v1.collectTargets(a1, a2, a3, a4, a5, a6)
    -- Line: 40
    -- upvalues: u17 (ref), u16 (ref), rebuild (val), RadarBands (val)
    local Magnitude, Position, v1, v2, v3
    local v4 = getmetatable(a1)
    local CONFIG = v4.CONFIG
    local inFOV = v4.inFOV
    local chassis = a1.chassis
    local Attribute = a1.shell and a1.shell:GetAttribute("Band") or nil
    local _ipairs = ipairs

    if u17 or not u16 then
        rebuild()
    end

    for i, v in _ipairs(u16) do
        if v.Parent then
            v1 = v:FindFirstAncestorWhichIsA("Model")

            if v1 ~= chassis then
                if not chassis then
                    if v:GetAttribute("Active") == true and RadarBands.matches(Attribute, v) then
                        Position = v.Position

                        if inFOV(Position, a2, a3, a4) and a1:visible(Position, a2, v, v1) then
                            Magnitude = (Position - a2).Magnitude
                            v3 = math.max(Magnitude, CONFIG.MIN_DISTANCE)
                            v2 = a5 * 21241 / (v3 * v3)

                            if CONFIG.LOCK_THRESHOLD <= v2 then
                                table.insert(
                                    a6,
                                    {
                                        type = "radar",
                                        target = v,
                                        strength = v2,
                                        position = Position,
                                        distance = Magnitude,
                                    }
                                )
                            end
                        end
                    end
                elseif not v:IsDescendantOf(chassis)
                    and v:GetAttribute("Active") == true
                    and RadarBands.matches(Attribute, v) then
                    Position = v.Position

                    if inFOV(Position, a2, a3, a4) and a1:visible(Position, a2, v, v1) then
                        Magnitude = (Position - a2).Magnitude
                        v3 = math.max(Magnitude, CONFIG.MIN_DISTANCE)
                        v2 = a5 * 21241 / (v3 * v3)

                        if CONFIG.LOCK_THRESHOLD <= v2 then
                            table.insert(
                                a6,
                                {
                                    type = "radar",
                                    target = v,
                                    strength = v2,
                                    position = Position,
                                    distance = Magnitude,
                                }
                            )
                        end
                    end
                end
            end
        else
            u17 = true
        end
    end
end

return v1