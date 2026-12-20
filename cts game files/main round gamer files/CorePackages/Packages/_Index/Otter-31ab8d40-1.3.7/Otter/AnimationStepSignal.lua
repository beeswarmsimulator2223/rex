-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-1.3.7"].Otter.AnimationStepSignal
-- Decompile time: 1.86 ms

local RunService = game:GetService("RunService")
local u5 = {}
local u6 = {}

function u6.Connect(a1, a2) -- Line: 8; upvalues: u5 (val); types: a2: function
    u5[a2] = true
    return {
        Disconnect = function() -- Line: 11; upvalues: u5 (upval), a2 (val)
            u5[a2] = nil
        end,
    }
end

function u6.Fire(a1, a2) -- Line: 16; upvalues: u5 (val); types: a2: number
    for i, j in u5 do
        i(a2)
    end
end

return {
    Connect = function(a1, a2) -- Line: 24; upvalues: u6 (val), RunService (val)
        if _G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ then
            return u6:Connect(a2)
        end

        return RunService.RenderStepped:Connect(a2)
    end,
    Fire = function(a1, a2) -- Line: 31; upvalues: u6 (val); types: a2: number?
        if _G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ then
            u6:Fire(a2 or 0.016666666666666666)
            return
        end

        error("Cannot manually fire real animation step signal")
    end,
}