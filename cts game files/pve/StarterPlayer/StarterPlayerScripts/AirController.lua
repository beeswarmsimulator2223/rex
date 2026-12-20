-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.AirController
-- Decompile time: 11.67 ms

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
local _shared_3 = shared
_shared_3.zoom = if workspace:GetAttribute("modifier") ~= "LARP" then 1728 / shared.baseFov else 0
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

local function dcConns(a1) -- Line: 29
    if type(a1) ~= "table" then
        return
    end

    for k, v in next, a1 do
        if typeof(v) == "RBXScriptConnection" then
            v:Disconnect()
        end
    end
end

dcConns(shared.putOutFireConns)

shared.putOutFireConns = {}
dcConns(shared.chassisConns)

shared.chassisConns = {}
dcConns(shared.turretConns)

shared.turretConns = {}
dcConns(shared.gunConns)

shared.gunConns = {}
dcConns(shared.repairConns)

shared.repairConns = {}
dcConns(shared.repairInputConns)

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

dcConns(shared.heliConns)

shared.heliConns = {}
shared.planeConns = {}

require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator).createBottomBar(v1)
require(v1:WaitForChild("HeliControls"))

local HeliHi = require((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("HeliHi"))
HeliHi:Start(v1.PrimaryPart)
require(game.ReplicatedStorage.VehicleModuleScripts.HeliHi.AutoFlip).init(HeliHi.mouseController, v1)

local v2 = workspace:GetAttribute("heli_boundary")

if v2 == nil then
    v2 = true
end

if v2 then
    local PerimeterHandler = require(game.ReplicatedStorage.VehicleModuleScripts.HeliHi.PerimeterHandler)
    task.spawn(function() -- Line: 77; upvalues: PerimeterHandler (val), HeliHi (val)
        PerimeterHandler.init(HeliHi.mouseController)
    end)
end

require(game.ReplicatedStorage.VehicleModuleScripts.HeliHi.GunnerSight).init(v1)