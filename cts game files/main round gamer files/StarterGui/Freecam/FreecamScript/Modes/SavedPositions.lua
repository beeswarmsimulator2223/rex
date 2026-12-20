-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.SavedPositions
-- Decompile time: 2.33 ms

local UserInputService = game:GetService("UserInputService")
local u5 = {}
local u6 = {
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
    Enum.KeyCode.Five,
    Enum.KeyCode.Six,
    Enum.KeyCode.Seven,
    Enum.KeyCode.Eight,
    Enum.KeyCode.Nine,
    Enum.KeyCode.Zero,
}
local u17 = {}

function u5.GetSaveKeys() -- Line: 13; upvalues: u6 (val)
    return u6
end

function u5.Save(a1, a2, a3, a4) -- Line: 17; upvalues: u17 (ref)
    local v1 = u17
    local v2 = {
        CFrame = a2.CFrame,
        Focus = a2.Focus,
        FieldOfView = a2.FieldOfView,
        CameraRoll = a3.cameraRoll,
        NavSpeed = a3.navSpeed,
        CurrentNodeIndex = a3.currentNodeIndex,
        PathProgress = a3.pathProgress,
    }
    v2.wasPresetPos = a4.Parent == nil
    local Position_2 = a4.Parent and a4.WorldCFrame:PointToObjectSpace(a2.CFrame.Position)
        or a2.CFrame.Position
    v2.Offset = Position_2
    v1[a1] = v2
end

function u5.Load(a1, a2, a3) -- Line: 33; upvalues: u17 (ref)
    local v1 = u17[a1]

    if not v1 then
        return
    end

    a2.pendingLoad = v1

    if a3.Parent then
        a2.positionOffset = a3.WorldCFrame:PointToObjectSpace(v1.Offset)
    end
end

function u5.HandleInput(a1, a2, a3, a4) -- Line: 42; upvalues: u6 (val), UserInputService (val), u5 (val)
    if not table.find(u6, a1) then
        return false
    end

    if not UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
        u5.Load(a1, a3, a4)
    else
        u5.Save(a1, a2, a3, a4)
    end

    return true
end

function u5.Clear() -- Line: 52; upvalues: u17 (ref)
    u17 = {}
end

return u5