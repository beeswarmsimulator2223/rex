-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.ControlScrubber
-- Decompile time: 4.03 ms

local LoadSlices = require(script.Parent.LoadSlices)
local UserInputService = game:GetService("UserInputService")
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local Mouse = game:GetService("Players").LocalPlayer:GetMouse()
local u24 = {}

function computePercentX(a1, a2, a3) -- Line: 13
    local X = a1.X
    local v1 = X + a2.X

    return (a3 - X) / (v1 - X)
end

function u24.jumpTo(a1) -- Line: 19; upvalues: Mouse (val), LoadSlices (val), ExperienceStateRecordingService (val)
    local v1 = computePercentX(a1.ScrubberLoadProgress.AbsolutePosition, a1.ScrubberLoadProgress.AbsoluteSize, Mouse.X)

    if not (v1 < 0) and not (v1 > 1) then
        ExperienceStateRecordingService:SetPlaybackPercentage(v1)
        return
    end

    LoadSlices.loadNoncontiguousSlice(a1, (computePercentX(a1.ScrubberButton.AbsolutePosition, a1.ScrubberButton.AbsoluteSize, Mouse.X)))
end

function u24.setupControl(a1) -- Line: 39; upvalues: UserInputService (val), u24 (val)
    a1.ScrubberButton.MouseMoved:Connect(function()
        -- Line: 40
        -- upvalues: UserInputService (upval), u24 (upval), a1 (val)
        if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            return
        end

        u24.jumpTo(a1)
    end)

    a1.ScrubberButton.MouseButton1Down:Connect(function() -- Line: 48; upvalues: u24 (upval), a1 (val)
        u24.jumpTo(a1)
    end)
end

return u24