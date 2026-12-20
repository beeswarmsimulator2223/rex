-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.PlayerState
-- Decompile time: 7.80 ms

local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local v1 = {}
local u16 = {Backpack = true, Chat = true, Health = true, PlayerList = true}
local u17 = {BadgesNotificationsActive = true, PointsNotificationsActive = true}
local u18 = {}
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

function v1.Push(a1, a2)
    -- Line: 15
    -- upvalues: u18 (ref), u16 (val), StarterGui (val), u17 (val), LocalPlayer (ref), UserInputService (val)
    local coreGuis, v1
    local v2 = {}

    if typeof(a2) == "Instance" then
        v2[a2] = true
    elseif type(a2) == "table" then
        for k, v in pairs(a2) do
            if v then
                v2[v] = true
            end
        end
    end

    u18 = {screenGuis = {}, coreGuis = {}, setCores = {}}

    for k2 in pairs(u16) do
        coreGuis = u18.coreGuis
        v1 = Enum.CoreGuiType[k2]
        coreGuis[k2] = (StarterGui:GetCoreGuiEnabled(v1))

        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[k2], false)
    end

    for k3 in pairs(u17) do
        u18.setCores[k3] = (StarterGui:GetCore(k3))
        StarterGui:SetCore(k3, false)
    end

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui then
        for k4, i in pairs(PlayerGui:GetChildren()) do
            if i:IsA("ScreenGui") and i.Enabled and not v2[i] then
                table.insert(u18.screenGuis, i)

                i.Enabled = false
            end
        end
    end

    u18.fov = a1.FieldOfView
    a1.FieldOfView = 70
    u18.camType = a1.CameraType
    a1.CameraType = Enum.CameraType.Custom
    u18.camCF = a1.CFrame
    u18.camFocus = a1.Focus
    u18.mouseIcon = UserInputService.MouseIconEnabled
    UserInputService.MouseIconEnabled = false
    u18.mouseBeh = UserInputService.MouseBehavior
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
end

function v1.Pop(a1) -- Line: 36; upvalues: u18 (ref), StarterGui (val), UserInputService (val)
    local v1
    local u1 = {}
    local _pairs = pairs
    local coreGuis = u18.coreGuis or {}

    for k, v in _pairs(coreGuis) do
        pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType[k], v)
    end

    local _pairs_2 = pairs
    local setCores = u18.setCores or {}

    for k2, i in _pairs_2(setCores) do
        v1 = StarterGui

        if not pcall(StarterGui.SetCore, v1, k2, i) then
            u1[k2] = i
        end
    end

    local _pairs_3 = pairs
    local screenGuis = u18.screenGuis or {}

    for k3, j in _pairs_3(screenGuis) do
        if j.Parent then
            j.Enabled = true
        end
    end

    if u18.fov then
        a1.FieldOfView = u18.fov
    end

    if u18.camType then
        a1.CameraType = u18.camType
    end

    if u18.camCF then
        a1.CFrame = u18.camCF
    end

    if u18.camFocus then
        a1.Focus = u18.camFocus
    end

    if u18.mouseIcon ~= nil then
        UserInputService.MouseIconEnabled = u18.mouseIcon
    end

    if u18.mouseBeh then
        UserInputService.MouseBehavior = u18.mouseBeh
    end

    u18 = {}

    if next(u1) then
        task.spawn(function() -- Line: 53; upvalues: u1 (val), StarterGui (upval)
            local v1

            for i = 1, 20 do
                task.wait(0.1)

                for k, v in pairs(u1) do
                    v1 = StarterGui

                    if pcall(StarterGui.SetCore, v1, k, v) then
                        u1[k] = nil
                    end
                end

                if not next(u1) then
                    break
                end
            end
        end)
    end
end

return v1