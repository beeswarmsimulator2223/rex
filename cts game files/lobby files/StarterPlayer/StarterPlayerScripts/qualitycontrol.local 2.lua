-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["qualitycontrol.local 2"]
-- Decompile time: 7.78 ms

local function seedValue(a1, a2, a3) -- Line: 1
    local v1 = shared[a1]

    if typeof(v1) == "Instance" and v1:IsA(a2) then
        return
    end

    v1 = Instance.new(a2)
    v1.Value = a3
    shared[a1] = v1
end

local HQTracks = shared.HQTracks

if typeof(HQTracks) ~= "Instance" or not HQTracks:IsA("BoolValue") then
    local BoolValue = Instance.new("BoolValue")
    BoolValue.Value = true
    shared.HQTracks = BoolValue
end

local GlobalShadows = shared.GlobalShadows

if typeof(GlobalShadows) ~= "Instance" or not GlobalShadows:IsA("BoolValue") then
    local BoolValue_2 = Instance.new("BoolValue")
    BoolValue_2.Value = true
    shared.GlobalShadows = BoolValue_2
end

local TankDetailShadows = shared.TankDetailShadows

if typeof(TankDetailShadows) ~= "Instance" or not TankDetailShadows:IsA("BoolValue") then
    local BoolValue_3 = Instance.new("BoolValue")
    BoolValue_3.Value = true
    shared.TankDetailShadows = BoolValue_3
end

local MapLights = shared.MapLights

if typeof(MapLights) ~= "Instance" or not MapLights:IsA("BoolValue") then
    local BoolValue_4 = Instance.new("BoolValue")
    BoolValue_4.Value = true
    shared.MapLights = BoolValue_4
end

local GunfireLights = shared.GunfireLights

if typeof(GunfireLights) ~= "Instance" or not GunfireLights:IsA("BoolValue") then
    local BoolValue_5 = Instance.new("BoolValue")
    BoolValue_5.Value = true
    shared.GunfireLights = BoolValue_5
end

local ImpactLight = shared.ImpactLight

if typeof(ImpactLight) ~= "Instance" or not ImpactLight:IsA("BoolValue") then
    local BoolValue_6 = Instance.new("BoolValue")
    BoolValue_6.Value = true
    shared.ImpactLight = BoolValue_6
end

local DeathLight = shared.DeathLight

if typeof(DeathLight) ~= "Instance" or not DeathLight:IsA("BoolValue") then
    local BoolValue_7 = Instance.new("BoolValue")
    BoolValue_7.Value = true
    shared.DeathLight = BoolValue_7
end

local DeathShadow = shared.DeathShadow

if typeof(DeathShadow) ~= "Instance" or not DeathShadow:IsA("BoolValue") then
    local BoolValue_8 = Instance.new("BoolValue")
    BoolValue_8.Value = true
    shared.DeathShadow = BoolValue_8
end

local RenderTracks = shared.RenderTracks

if typeof(RenderTracks) ~= "Instance" or not RenderTracks:IsA("BoolValue") then
    local BoolValue_9 = Instance.new("BoolValue")
    BoolValue_9.Value = false
    shared.RenderTracks = BoolValue_9
end

local MAWLaunchesSmoke = shared.MAWLaunchesSmoke

if typeof(MAWLaunchesSmoke) ~= "Instance" or not MAWLaunchesSmoke:IsA("BoolValue") then
    local BoolValue_10 = Instance.new("BoolValue")
    BoolValue_10.Value = true
    shared.MAWLaunchesSmoke = BoolValue_10
end

local TrackParticles = shared.TrackParticles

if typeof(TrackParticles) ~= "Instance" or not TrackParticles:IsA("NumberValue") then
    local NumberValue = Instance.new("NumberValue")
    NumberValue.Value = 1
    shared.TrackParticles = NumberValue
end

local ImpactParticles = shared.ImpactParticles

if typeof(ImpactParticles) ~= "Instance" or not ImpactParticles:IsA("NumberValue") then
    local NumberValue_2 = Instance.new("NumberValue")
    NumberValue_2.Value = 1
    shared.ImpactParticles = NumberValue_2
end

local GunfireParticles = shared.GunfireParticles

if typeof(GunfireParticles) ~= "Instance" or not GunfireParticles:IsA("NumberValue") then
    local NumberValue_3 = Instance.new("NumberValue")
    NumberValue_3.Value = 1
    shared.GunfireParticles = NumberValue_3
end

local camRollSetting = shared.camRollSetting

if typeof(camRollSetting) ~= "Instance" or not camRollSetting:IsA("NumberValue") then
    local NumberValue_4 = Instance.new("NumberValue")
    NumberValue_4.Value = 1
    shared.camRollSetting = NumberValue_4
end

local VehicleViewport = shared.VehicleViewport

if typeof(VehicleViewport) ~= "Instance" or not VehicleViewport:IsA("BoolValue") then
    local BoolValue_11 = Instance.new("BoolValue")
    BoolValue_11.Value = true
    shared.VehicleViewport = BoolValue_11
end

local HitCamViewport = shared.HitCamViewport

if typeof(HitCamViewport) ~= "Instance" or not HitCamViewport:IsA("BoolValue") then
    local BoolValue_12 = Instance.new("BoolValue")
    BoolValue_12.Value = true
    shared.HitCamViewport = BoolValue_12
end

if shared.ViewportScale == nil then
    local UserInputService = game:GetService("UserInputService")
    local TouchEnabled = UserInputService.TouchEnabled
        and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())
    local _shared = shared
    _shared.ViewportScale = if not TouchEnabled then 1.25 else 1
end

if shared.ViewportTextScale == nil then
    shared.ViewportTextScale = 1
end

if shared.HitCamScale == nil then
    shared.HitCamScale = 1
end

if shared.MinimapScale == nil then
    shared.MinimapScale = 1
end

if shared.BottomBarScale == nil then
    shared.BottomBarScale = 1
end

if shared.CameraShake == nil then
    shared.CameraShake = 0
end

if shared.FirstPersonSens == nil then
    shared.FirstPersonSens = 1
end

if shared.ThirdPersonSens == nil then
    shared.ThirdPersonSens = 1
end

if shared.CameraSmoothing == nil then
    shared.CameraSmoothing = 0
end

if shared.xGyroSens == nil then
    shared.xGyroSens = 1
end

if shared.yGyroSens == nil then
    shared.yGyroSens = 1
end

if shared.aimGyroSens == nil then
    shared.aimGyroSens = 1
end

if shared.clientCustomServer == nil then
    shared.clientCustomServer = true
end

if shared.metric == nil then
    shared.metric = true
end

local DetailedHitcam = shared.DetailedHitcam

if typeof(DetailedHitcam) == "Instance" and DetailedHitcam:IsA("BoolValue") then
    return
end

local BoolValue_13 = Instance.new("BoolValue")
BoolValue_13.Value = false
shared.DetailedHitcam = BoolValue_13