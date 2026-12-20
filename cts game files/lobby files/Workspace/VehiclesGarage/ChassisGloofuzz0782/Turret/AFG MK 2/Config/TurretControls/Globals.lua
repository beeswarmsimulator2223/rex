-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Globals
-- Decompile time: 4.24 ms

return function(a1) -- Line: 1
    shared.targetChassisRepair = nil
    shared.lasthelpedteammate = nil
    shared.currentlyrepairing = {}
    shared.storeZoom = 24
    shared.storeFoV = 24
    shared.ammobrought = 0
    shared.currentammo = 0
    shared.spawnammobrought = 0
    shared.loaderMult = 1
    shared.gunnerMult = 1
    shared.commanderMult = 1
    shared.hzMult = shared.hzMult or 1
    shared.vtMult = shared.vtMult or 1
    shared.otherRepairing = 0
    shared.canFireSmoke = true
    shared.canFireFlare = true
    shared.offsetTurretAngle = 0
    shared.offsetFiringAngle = 0
    local _shared = shared
    _shared.GunMount = (((a1.chassis:WaitForChild("Gun")):WaitForChild(a1.chassis.GunStr.Value)):WaitForChild("Fixed")):WaitForChild("GunMount")
    shared.hullParts = {}
    shared.hullPartsnont = {}
    shared.turretParts = {}
    shared.moduleParts = {}
    shared.gunParts = {}
    shared.repairing = false
    shared.ReplacingDriver = false
    shared.ReplacingGunner = false
    shared.EngineRepairing = false
    shared.BatteryRepairing = false
    shared.TransmissionRepairing = false
    shared.RadioRepairing = false
    shared.HzRepairing = false
    shared.VtRepairing = false
    shared.BreechRepairing = false
    shared.CannonRepairing = false
    shared.TireRepairing = false
    shared.AmmoRackRepairing = false
    shared.APSRadarRepairing = false
    shared.RadarRepairing = false
    local _shared_2 = shared
    _shared_2.HzPos = (a1.chassis.Hull:WaitForChild(a1.chassis.HullStr.Value)):WaitForChild("Config").HzPos.Value
    shared.VtPos = script.Parent.Parent.VtPos.Value
    shared.HzTraverse = script.Parent.Parent.HzTraverse.Value
    shared.VtTraverse = script.Parent.Parent.VtTraverse.Value
    local _shared_3 = shared
    _shared_3.HzLimits = (a1.chassis.Turret:WaitForChild(a1.chassis.TurretStr.Value)):WaitForChild("Config").HzLimits.Value
    shared.VtLimits = script.Parent.Parent.VtLimits.Value
    shared.TurretWeight = script.Parent.Parent.TurretWeight.Value
    shared.CamHeight = Instance.new("NumberValue")
    shared.CamHeight.Value = 0
    shared.GunPos = script.Parent.Parent.GunPos.Value
    shared.xAngle = a1.hullNode.Orientation.Y
    shared.yAngle = 0
    shared.zAngle = 0
    shared.adj = 0
    shared.hzLimits = string.split(shared.HzLimits, ",")
    shared.vtLimits = string.split(shared.VtLimits, ",")
    shared.scopeBlack = game.ReplicatedStorage.ScopeBlack:Clone()
    shared.scopeBlack.Parent = a1.chassis.Gun[a1.chassis.GunStr.Value].Fixed.GunMount
    shared.xShake = 0
    shared.yShake = 0
    shared.randomRot = 1
    _G.IRCMInterfereing = false
    _G.canscroll = true
    _G.structuresshowing = false
    shared.placingArmed = false
    shared.structureToolActive = false

    if _G.structuremodeexit then
        pcall(_G.structuremodeexit)

        _G.structuremodeexit = nil
    end

    pcall(function() -- Line: 82
        (game:GetService("RunService")):UnbindFromRenderStep("structuretools")
    end)

    pcall(function() -- Line: 86
        game:GetService("GamepadService"):DisableGamepadCursor()
    end)

    for k in pairs(_G) do
        if type(k) == "string" and k:sub(1, 7) == "placing" then
            _G[k] = false
        end
    end
end