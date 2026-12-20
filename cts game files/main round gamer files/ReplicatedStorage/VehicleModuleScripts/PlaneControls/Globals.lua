-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.PlaneControls.Globals
-- Decompile time: 1.03 ms

return function(a1) -- Line: 1
    shared.targetChassisRepair = nil
    shared.lasthelpedteammate = nil
    shared.currentlyrepairing = {}
    shared.storeZoom = 24
    shared.storeFoV = 24
    shared.ammobrought = 0
    shared.currentammo = 0
    shared.loaderMult = 1
    shared.gunnerMult = 1
    shared.commanderMult = 1
    shared.otherRepairing = 0
    shared.canFireSmoke = true
    shared.canFireFlare = true
    shared.offsetTurretAngle = 0
    shared.offsetFiringAngle = 0
    shared.hullParts = {}
    shared.hullPartsnont = {}
    shared.turretParts = {}
    shared.moduleParts = {}
    shared.gunParts = {}
    shared.repairing = false
    shared.planeCrashed = false
    shared.ReplacingDriver = false
    shared.ReplacingGunner = false
    shared.EngineRepairing = false
    shared.TransmissionRepairing = false
    shared.RadioRepairing = false
    shared.HzRepairing = false
    shared.VtRepairing = false
    shared.BreechRepairing = false
    shared.CannonRepairing = false
    shared.TireRepairing = false
    shared.APSRadarRepairing = false
    shared.RadarRepairing = false
    shared.xAngle = a1.hullNode.Orientation.Y
    shared.yAngle = 0
    shared.zAngle = 0
    shared.adj = 0
    shared.xShake = 0
    shared.yShake = 0
    shared.clips = {}
    shared.randomRot = 1
    shared.repairMods = {}
    shared.ammoracktbl = {}
    _G.IRCMInterfereing = false
end