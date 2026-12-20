-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.getScreenPositionFromGuiObjectInput
-- Decompile time: 1.87 ms

local AdGuiInteractivity = script:FindFirstAncestor("AdGuiInteractivity")
local guiPositionToScreenPosition = require(AdGuiInteractivity.guiPositionToScreenPosition)

return function(a1, a2) -- Line: 5; upvalues: guiPositionToScreenPosition (val); types: a1: userdata, a2: userdata
    local CurrentCamera = game.Workspace.CurrentCamera

    if not CurrentCamera then
        return Vector2.zero
    end

    local v1 = a1:FindFirstAncestorWhichIsA("LayerCollector")
    local v2 = CurrentCamera.ViewportSize / 2

    if not v1 then
        return v2
    end

    local v3 = Vector2.new(a2.Position.X, a2.Position.Y)

    if v3 == Vector2.zero then
        v3 = a1.AbsolutePosition + a1.AbsoluteSize / 2
    end

    return guiPositionToScreenPosition(v1, v3, CurrentCamera) or v2
end