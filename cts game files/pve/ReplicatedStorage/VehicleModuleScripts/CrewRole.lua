-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.CrewRole
-- Decompile time: 10.58 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u10 = {}
local u11 = {
    enginetoggle = true,
    cruisecontrolup = true,
    cruisecontroldown = true,
    hullaim = true,
    firesecondary = true,
    flare = true,
    structurebartoggle = true,
    snappingtoggle = true,
}

function u10.drives(a1) -- Line: 17; upvalues: Players (val), u10 (val)
    if not a1 then
        return false
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer and a1.Name == u10.chassisName(LocalPlayer) then
        return not u10.inCrew(LocalPlayer) or u10.isDriver(LocalPlayer)
    end

    return false
end

local u13 = {
    fcs = true,
    radarlock = true,
    irsttrack = true,
    sightrangeup = true,
    sightrangedown = true,
    aim = true,
    rangereset = true,
    rangefind = true,
    firerockets = true,
    thermals = true,
    unlockcamera = true,
    fixedcameratoggle = true,
    deployradar = true,
    deploything = true,
    launchdrone = true,
    droneup = true,
    dronedown = true,
}
local u14 = {
    Engine = true,
    HullAim = true,
    Hover = true,
    Flare = true,
    MG = true,
    Crate = true,
    Structures = true,
    Snapping = true,
    FreePlace = true,
    BuildCursor = true,
}
local u15 = {
    Sight = true,
    Thermals = true,
    Track = true,
    CycleTarget = true,
    RKT = true,
    DeployRadar = true,
    DeployThing = true,
    Drone = true,
}
u10.SWAP_TIMEOUT = 6

function u10.enabled() -- Line: 74
    return workspace:GetAttribute("testcrew") == true
end

function u10.role(a1) -- Line: 78; upvalues: Players (val)
    local v1 = a1 or Players.LocalPlayer

    if not v1 then
        return nil
    end

    local Attribute = v1:GetAttribute("CrewRole")

    if Attribute ~= "driver" and Attribute ~= "gunner" then
        return nil
    end

    return Attribute
end

function u10.inCrew(a1) -- Line: 90; upvalues: u10 (val)
    return u10.role(a1) ~= nil
end

function u10.isDriver(a1) -- Line: 94; upvalues: u10 (val)
    return u10.role(a1) == "driver"
end

function u10.isGunner(a1) -- Line: 98; upvalues: u10 (val)
    return u10.role(a1) == "gunner"
end

function u10.chassisName(a1) -- Line: 102; upvalues: Players (val)
    local v1 = a1 or Players.LocalPlayer

    if not v1 then
        return "Chassis"
    end

    local Attribute = v1:GetAttribute("CrewChassis")

    if typeof(Attribute) == "string" and Attribute ~= "" then
        return Attribute
    end

    return "Chassis" .. v1.Name
end

function u10.chassis(a1) -- Line: 114; upvalues: u10 (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    return Vehicles and Vehicles:FindFirstChild((u10.chassisName(a1))) or nil
end

function u10.partner(a1) -- Line: 119; upvalues: Players (val)
    local v1 = a1 or Players.LocalPlayer
    local Attribute = v1 and v1:GetAttribute("CrewPartner")

    if typeof(Attribute) == "string" and Attribute ~= "" then
        return Players:FindFirstChild(Attribute)
    end

    return nil
end

function u10.allows(a1) -- Line: 128; upvalues: u10 (val), u13 (val), u11 (val)
    local v1 = u10.role()

    if not v1 then
        return true
    end

    if v1 == "driver" then
        return not u13[a1]
    end

    if type(a1) == "string" and a1:sub(1, 5) == "place" then
        return false
    end

    return not u11[a1]
end

function u10.barHidden(a1) -- Line: 142; upvalues: u10 (val), u14 (val), u15 (val)
    local v1 = u10.role()

    if v1 and a1 then
        local Name = a1.Name

        if v1 == "gunner" then
            return u14[Name] == true
        end

        if u15[Name] then
            return true
        end

        return a1:GetAttribute("crewshell") == true
    end

    return false
end

function u10.remote(a1) -- Line: 157; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:FindFirstChild(a1)
end

function u10.roleLabel(a1) -- Line: 161
    if a1 == "driver" then
        return "DRIVER"
    end

    if a1 == "gunner" then
        return "GUNNER"
    end

    return ""
end

function u10.out(a1) -- Line: 170; upvalues: Players (val)
    local v1 = a1 or Players.LocalPlayer
    local v2 = false

    if v1 ~= nil then
        v2 = v1:GetAttribute("CrewOut") == true
    end

    return v2
end

function u10.partnerOut(a1) -- Line: 175; upvalues: u10 (val)
    local v1 = u10.partner(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = v1:GetAttribute("CrewOut") == true
    end

    return v2
end

function u10.replacer(a1) -- Line: 180; upvalues: u10 (val)
    if u10.out(a1) then
        return false
    end

    if u10.role(a1) ~= "gunner" then
        return true
    end

    return u10.partnerOut(a1)
end

return u10