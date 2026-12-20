-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.FirstPersonToggleEvent
-- Decompile time: 1.26 ms

local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")

require(script.Parent.Parent.EventType)

local v1 = {Name = "FirstPersonToggleEvent"}
local u17 = false
local u18 = nil

local function onFirstPersonToggleInput(a1, a2, a3) -- Line: 16; upvalues: u17 (ref)
    if a1 == "FirstPersonToggleAction" and a2 == Enum.UserInputState.Begin then
        u17 = true
    end

    return Enum.ContextActionResult.Pass
end

function startFirstPersonToggleListener()
    -- Line: 26
    -- upvalues: ContextActionService (val), onFirstPersonToggleInput (val)
    ContextActionService:BindCoreAction("FirstPersonToggleAction", onFirstPersonToggleInput, false, Enum.KeyCode.ButtonR3)
end

function stopFirstPersonToggleListener() -- Line: 35; upvalues: ContextActionService (val)
    ContextActionService:UnbindAction("FirstPersonToggleAction")
end

function v1.StartEvent(a1) -- Line: 39; upvalues: u17 (ref), u18 (ref), RunService (val)
    startFirstPersonToggleListener()

    u18 = RunService.RenderStepped:Connect(function(a1_2) -- Line: 44; upvalues: u17 (upval), a1 (val), u18 (upval)
        if u17 then
            stopFirstPersonToggleListener()
            task.wait(0.2)
            a1()

            if u18 then
                u18:Disconnect()

                u18 = nil
            end
        end
    end)
end

function v1.StopEvent() -- Line: 64; upvalues: u18 (ref)
    if u18 then
        u18:Disconnect()
    end

    stopFirstPersonToggleListener()
end

return v1