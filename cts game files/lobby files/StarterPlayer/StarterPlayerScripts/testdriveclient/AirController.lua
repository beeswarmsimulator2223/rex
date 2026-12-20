-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.testdriveclient.AirController
-- Decompile time: 2.30 ms

local UserInputService = game:GetService("UserInputService")
game:GetService("Players")

local v1 = workspace.Vehicles:WaitForChild("Chassis" .. (tostring(game.Players.LocalPlayer)))
local _shared = shared
local _shared_2 = shared
_shared.xTh = 0
_shared_2.yTh = 0
shared.steerChange = Instance.new("NumberValue")
shared.BinoChange = Instance.new("BoolValue")
shared.BinoChange.Value = false
shared.zoomFollow = Instance.new("NumberValue")
shared.baseFov = 48
shared.fov = shared.baseFov
shared.zoom = 1728 / shared.baseFov
shared.zoomFollow.Value = shared.zoom
shared.fovFollow = Instance.new("NumberValue")
shared.fovFollow.Value = shared.fov
shared.recoilZoom = Instance.new("NumberValue")
shared.recoilZoom.Value = 0
shared.zoomed.Value = false
shared.lAltPressed = false
shared.cPressed = false
shared.cLatch = false
shared.xRayEnabled = false
UserInputService.MouseDeltaSensitivity = 1 * (shared.ThirdPersonSens or 1)
shared.putOutFireConns = {}
shared.chassisConns = {}
shared.turretConns = {}
shared.gunConns = {}
shared.repairConns = {}
shared.repairInputConns = {}
shared.sightVal = Instance.new("IntValue")
shared.sightVal.Value = 0

if not shared.camRollSetting then
    shared.camRollSetting = Instance.new("NumberValue")
    shared.camRollSetting.Value = 1
end

local SoundService = game.SoundService
SoundService.Interior.Volume = 0.3
SoundService.Sounds.EqualizerSoundEffect.LowGain = 0
SoundService.Sounds.EqualizerSoundEffect.MidGain = 0
SoundService.Sounds.EqualizerSoundEffect.HighGain = 0
shared.heliConns = {}

require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator).createBottomBar(v1)
require((v1:WaitForChild("HeliControls")))
;(require(((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("HeliHi")))):Start(v1.PrimaryPart)
require(game.ReplicatedStorage.VehicleModuleScripts.HeliHi.GunnerSight).init(v1)

local SuspensionTunerGui = script.Parent:FindFirstChild("SuspensionTunerGui")

if SuspensionTunerGui then
    require(SuspensionTunerGui).show({suspension = false})
end