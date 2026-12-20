-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.CameraToggleStateController
-- Decompile time: 4.44 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local u29 = LocalPlayer:GetMouse()
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUI = require(script.Parent:WaitForChild("CameraUI"))
local u46 = false
local u48 = tick()
local u49 = false
local u50 = false
local u51 = false

CameraUI.setCameraModeToastEnabled(false)

return function(a1)
    -- Line: 28
    -- upvalues: CameraInput (val), u46 (ref), u49 (ref), u48 (ref), CameraUI (val), u51 (ref), u50 (ref), u29 (val)
    -- upvalues: UserInputService (val), UserGameSettings (val)
    -- types: a1: boolean
    local v1 = CameraInput.getTogglePan()

    if a1 and v1 ~= u46 then
        u49 = true
    end

    if u46 ~= v1 or tick() - u48 > 3 then
        CameraUI.setCameraModeToastOpen(v1 and tick() - u48 < 3)

        if v1 then
            u49 = false
        end

        u48 = tick()
        u46 = v1
    end

    if a1 ~= u51 then
        if a1 then
            u50 = CameraInput.getTogglePan()
            CameraInput.setTogglePan(true)
        elseif not u49 then
            CameraInput.setTogglePan(u50)
        end
    end

    if not a1 then
        if CameraInput.getTogglePan() then
            u29.Icon = "rbxasset://textures/Cursors/CrossMouseIcon.png"
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        elseif not CameraInput.getHoldPan() then
            u29.Icon = ""
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        else
            u29.Icon = ""
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        end

        UserGameSettings.RotationType = Enum.RotationType.MovementRelative
    else
        if not CameraInput.getTogglePan() then
            u29.Icon = ""
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        else
            u29.Icon = "rbxasset://textures/Cursors/CrossMouseIcon.png"
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end

        UserGameSettings.RotationType = Enum.RotationType.CameraRelative
    end

    u51 = a1
end