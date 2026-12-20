-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.InputPriority
-- Decompile time: 1.58 ms

local GamepadService = game:GetService("GamepadService")
local u5 = {}

function u5.pointerHeld() -- Line: 5; upvalues: GamepadService (val)
    local v1 = true

    if shared.lAltPressed ~= true then
        v1 = GamepadService.GamepadCursorEnabled == true
    end

    return v1
end

function u5.enabled() -- Line: 9
    local InputPriority = shared.InputPriority
    local v1 = false

    if typeof(InputPriority) == "Instance" then
        v1 = InputPriority.Value == true
    end

    return v1
end

function u5.active() -- Line: 14; upvalues: u5 (val)
    if not _G.settingsshowing and not shared.customiselive then
        return u5.enabled() and u5.pointerHeld()
    end

    return true
end

function u5.ghost() -- Line: 22
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local v1 = false

    if LocalPlayer ~= nil then
        v1 = LocalPlayer:GetAttribute("QGhost") == true
    end

    return v1
end

shared.vehicleInputBlocked = u5.active

return u5