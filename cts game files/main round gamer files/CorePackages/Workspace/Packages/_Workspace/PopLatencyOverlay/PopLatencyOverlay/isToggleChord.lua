-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay.isToggleChord
-- Decompile time: 1.78 ms

local UserInputService = game:GetService("UserInputService")
return function(a1, a2) -- Line: 7; upvalues: UserInputService (val); types: a1: userdata, a2: userdata?
    local v1 = a2 or UserInputService

    if a1.KeyCode ~= Enum.KeyCode.L then
        return false
    end

    local v2 = v1:IsKeyDown(Enum.KeyCode.LeftShift)
        or v1:IsKeyDown(Enum.KeyCode.RightShift)
    local v3 = v1:IsKeyDown(Enum.KeyCode.LeftMeta)
        or v1:IsKeyDown(Enum.KeyCode.RightMeta)
            or v1:IsKeyDown(Enum.KeyCode.LeftControl)
                or v1:IsKeyDown(Enum.KeyCode.RightControl)

    return v2 and v3
end