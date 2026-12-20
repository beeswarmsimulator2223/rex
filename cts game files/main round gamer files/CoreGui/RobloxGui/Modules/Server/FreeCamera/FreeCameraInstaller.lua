-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.FreeCamera.FreeCameraInstaller
-- Decompile time: 4.57 ms

local v1
local u5 = game:DefineFastFlag("AllowLuobuFreecamGroup", false)
local EngineFeature = game:DefineFastFlag("FreeCameraToIAS", false)

if EngineFeature then
    EngineFeature = game:GetEngineFeature("PlayerScriptStatusProperty")
end

local u17 = {4358041}
local u19 = {7842878}
local Players = game:GetService("Players")
local PolicyService = game:GetService("PolicyService")
local RunService = game:GetService("RunService")
local StarterPlayer = game:GetService("StarterPlayer")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ServerUtil = require(RobloxGui.Modules.Server.ServerUtil)

return function()
    -- Line: 28
    -- upvalues: EngineFeature (val), StarterPlayer (val), ServerUtil (val), RunService (val), u17 (val), u5 (val)
    -- upvalues: PolicyService (val), u19 (val), Players (val)
    local function WaitForChildOfClass(a1, a2) -- Line: 29
        local v1 = a1:FindFirstChildOfClass(a2)

        while true do
            if not v1 then
                v1 = v2.ChildAdded:Wait()
                continue
            end

            if v1.ClassName == a2 then
                break
            end

            v1 = v2.ChildAdded:Wait()
        end

        return v1
    end

    local function AddFreeCamera(a1)
        -- Line: 37
        -- upvalues: WaitForChildOfClass (val), EngineFeature (upval), StarterPlayer (upval), ServerUtil (upval)
        local v1
        local v2 = WaitForChildOfClass(a1, "PlayerGui")

        if not EngineFeature then
            v1 = script.Parent:WaitForChild("FreeCamera")
        else
            local PlayerModuleStatus = StarterPlayer.PlayerModuleStatus
            local v3 = true

            if PlayerModuleStatus ~= 1 then
                v3 = PlayerModuleStatus == 2
            end

            local v4 = if not v3 then "FreeCamera" else "FreeCameraIAS"
            v1 = script.Parent:WaitForChild(v4)
        end

        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "Freecam"
        ScreenGui.ResetOnSpawn = false
        local LocalScript = Instance.new("LocalScript")
        LocalScript.Name = "FreecamScript"
        LocalScript.Source = ServerUtil.getSourceForServerScript(v1)
        LocalScript.Parent = ScreenGui
        ScreenGui.Parent = v2
    end

    local function ShouldAddFreeCam(a1)
        -- Line: 62
        -- upvalues: RunService (upval), u17 (upval), u5 (upval), PolicyService (upval), u19 (upval)
        local err_3, success_3

        if RunService:IsStudio() then
            return true
        end

        if a1.UserId <= 0 then
            return false
        end

        local success, err = pcall(a1.GetCanManageAsync, a1)

        if success and err then
            return true
        end

        for i, v in ipairs(u17) do
            success_3, err_3 = pcall(a1.IsInGroup, a1, v)

            if success_3 and err_3 then
                return true
            end
        end

        if u5
            and game:GetEngineFeature("LuobuModerationStatus")
            and PolicyService.IsLuobuServer == Enum.TriStateBoolean.True then
            local err_2, success_2

            for i2, i3 in ipairs(u19) do
                success_2, err_2 = pcall(a1.IsInGroup, a1, i3)

                if success_2 and err_2 then
                    return true
                end
            end
        end

        return false
    end

    local function PlayerAdded(a1) -- Line: 97; upvalues: ShouldAddFreeCam (val), AddFreeCamera (val)
        if ShouldAddFreeCam(a1) then
            AddFreeCamera(a1)
        end
    end

    Players.PlayerAdded:Connect(PlayerAdded)

    for i, v in ipairs(Players:GetPlayers()) do
        coroutine.wrap(PlayerAdded)(v)
    end
end