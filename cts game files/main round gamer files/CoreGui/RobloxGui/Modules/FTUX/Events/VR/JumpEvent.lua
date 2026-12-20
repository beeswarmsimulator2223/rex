-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.JumpEvent
-- Decompile time: 2.58 ms

local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")

require(script.Parent.Parent.EventType)

local v1 = {Name = "FirstPersonToggleEvent"}
local u17 = false
local u18 = nil

local function onJumpInput(a1, a2, a3) -- Line: 16; upvalues: u17 (ref)
    if a1 == "JumpAction" and a2 == Enum.UserInputState.Begin then
        u17 = true
    end

    return Enum.ContextActionResult.Pass
end

function startJumpEventListener() -- Line: 26; upvalues: ContextActionService (val), onJumpInput (val)
    ContextActionService:BindCoreAction("JumpAction", onJumpInput, false, Enum.KeyCode.Space)
end

function stopJumpEventListener() -- Line: 30; upvalues: ContextActionService (val)
    ContextActionService:UnbindAction("JumpAction")
end

function v1.StartEvent(a1) -- Line: 34; upvalues: u17 (ref), u18 (ref), RunService (val)
    startJumpEventListener()

    u18 = RunService.RenderStepped:Connect(function(a1_2) -- Line: 39; upvalues: u17 (upval), a1 (val), u18 (upval)
        if u17 then
            stopJumpEventListener()
            a1()

            if u18 then
                u18:Disconnect()

                u18 = nil
            end
        end
    end)
end

function v1.StopEvent() -- Line: 58; upvalues: u18 (ref)
    if u18 then
        u18:Disconnect()

        u18 = nil
    end

    stopJumpEventListener()
end

return v1