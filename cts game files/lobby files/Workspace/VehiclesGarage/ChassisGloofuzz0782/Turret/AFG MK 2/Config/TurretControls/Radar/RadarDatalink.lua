-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RadarDatalink
-- Decompile time: 9.21 ms

local u0 = {}
local CollectionService = game:GetService("CollectionService")

require(script.Parent.RadarCore)

local RadarTracking = require(script.Parent.RadarTracking)

local function getTrackingPart(a1) -- Line: 7
    if a1:IsDescendantOf(workspace.Vehicles) then
        return a1:FindFirstChild("HullNode") or a1.PrimaryPart
    end

    if not a1:IsDescendantOf(workspace.Drones) then
        return nil
    end

    if a1:IsA("BasePart") then
        return a1
    end

    return a1.PrimaryPart or a1:FindFirstChildWhichIsA("BasePart", true)
end

local function getTargetType(a1) -- Line: 17
    if a1:IsDescendantOf(workspace.Drones) then
        return "drone"
    end

    return "vehicle"
end

local function getTemplate(a1, a2) -- Line: 22
    local datalinkTemplates = a1.datalinkTemplates

    if a2 == "drone" then
        return datalinkTemplates.Airborne
            or datalinkTemplates.Friendly or datalinkTemplates.Enemy
    end

    return datalinkTemplates.Friendly or datalinkTemplates.Enemy
end

function u0.poll(a1) -- Line: 28; upvalues: CollectionService (val), getTrackingPart (val), u0 (val)
    if not a1.datalink then
        return
    end

    local player = a1.module.player or a1.module.plr
    local Team = player and player.Team and player.Team.Name
    local Name = player and player.Name

    if Team and Name then
        local Drones, Vehicles, v1, v2
        local v3 = {}
        local _next = next
        local Tagged, Tagged_2 = CollectionService:GetTagged(Team)
        local v4 = a1

        for k, v in _next, Tagged, Tagged_2 do
            if v.Parent then
                Vehicles = workspace.Vehicles

                if not v:IsDescendantOf(Vehicles) then
                    Drones = workspace.Drones

                    if v:IsDescendantOf(Drones)
                        and v ~= v4.module.chassis
                        and v:GetAttribute("LastTagger") ~= Name
                        and not CollectionService:HasTag(v, "ownscan") then
                        v2 = getTrackingPart(v)

                        if v2 then
                            v3[v2] = v

                            if v4.datalinkBlips[v2] then
                                v1 = v4.datalinkBlips[v2]
                                v1.lastSeen = os.clock()
                            else
                                u0.createBlip(v4, v2, v)
                            end
                        end
                    end
                elseif v ~= v4.module.chassis
                    and v:GetAttribute("LastTagger") ~= Name
                    and not CollectionService:HasTag(v, "ownscan") then
                    v2 = getTrackingPart(v)

                    if v2 then
                        v3[v2] = v

                        if v4.datalinkBlips[v2] then
                            v1 = v4.datalinkBlips[v2]
                            v1.lastSeen = os.clock()
                        else
                            u0.createBlip(v4, v2, v)
                        end
                    end
                end
            end
        end

        local v5 = os.clock()
        local _next_2 = next
        local v6 = nil

        for k2, i in _next_2, v4.datalinkBlips, v6 do
            if not v3[k2] then
                if not i.lastSeen or 1 < v5 - i.lastSeen then
                    if i.blip then
                        i.blip:Destroy()
                    end

                    v4.datalinkBlips[k2] = nil
                end
            end
        end
    end
end

function u0.createBlip(a1, a2, a3) -- Line: 66; upvalues: RadarTracking (val)
    local v1 = if not a3:IsDescendantOf(workspace.Drones) then "vehicle" else "drone"
    local datalinkTemplates = a1.datalinkTemplates
    local Airborne = not (v1 ~= "drone") and datalinkTemplates.Airborne
        or datalinkTemplates.Friendly or datalinkTemplates.Enemy

    if not Airborne then
        return
    end

    local v2 = Airborne:Clone()
    v2.Name = "DL_" .. (a3.Name or "Unknown")
    v2.Parent = a1.tracks
    a1.datalinkBlips[a2] = {blip = v2, parentModel = a3, targetType = v1, lastSeen = os.clock()}

    a1:updateBlipPosition(a3, a2, v2, true)

    local v3 = v2:FindFirstChildOfClass("TextButton") or v2

    if v3:IsA("GuiButton") and not v2:GetAttribute("ClickSetup") then
        v2:SetAttribute("ClickSetup", true)

        v3.MouseButton1Click:Connect(function()
            -- Line: 86
            -- upvalues: RadarTracking (upval), a1 (val), a3 (val), a2 (val)
            RadarTracking.handleBlipClick(a1, a3, a2)
        end)
    end
end

function u0.updateBlips(a1) -- Line: 92
    local blip, parentModel

    if not a1.datalink then
        return
    end

    local _next = next
    local v1 = nil
    local v2 = a1

    for k, v in _next, a1.datalinkBlips, v1 do
        if not k or not k.Parent or not v.blip then
            if v.blip and v.blip.Parent then
                v.blip:Destroy()
            end

            v2.datalinkBlips[k] = nil
        elseif v.blip.Parent then
            parentModel = v.parentModel
            blip = v.blip

            v2:updateBlipPosition(parentModel, k, blip, true)
        else
            if v.blip and v.blip.Parent then
                v.blip:Destroy()
            end

            v2.datalinkBlips[k] = nil
        end
    end
end

return u0