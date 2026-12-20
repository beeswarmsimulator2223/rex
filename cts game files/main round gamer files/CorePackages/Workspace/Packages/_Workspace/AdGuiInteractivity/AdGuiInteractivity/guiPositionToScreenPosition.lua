-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.guiPositionToScreenPosition
-- Decompile time: 2.82 ms

local GuiService = game:GetService("GuiService")
local u5 = {}
u5[Enum.NormalId.Front] = CFrame.identity
u5[Enum.NormalId.Left] = (CFrame.fromEulerAngles(0, 1.5707963267948966, 0))
u5[Enum.NormalId.Back] = (CFrame.fromEulerAngles(0, 3.141592653589793, 0))
u5[Enum.NormalId.Right] = (CFrame.fromEulerAngles(0, -1.5707963267948966, 0))
u5[Enum.NormalId.Top] = (CFrame.fromEulerAnglesYXZ(1.5707963267948966, -1.5707963267948966, 0))
u5[Enum.NormalId.Bottom] = (CFrame.fromEulerAnglesYXZ(-1.5707963267948966, -1.5707963267948966, 0))

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: GuiService (val), u5 (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local v1 = a2 / a1.AbsoluteSize

    if a1:IsA("ScreenGui") then
        return a2
    end

    if a1:IsA("BillboardGui") then
        local ScreenSpaceBounds = a1:GetScreenSpaceBounds()

        if not ScreenSpaceBounds then
            return nil
        end

        return ScreenSpaceBounds.Min
            + v1 * Vector2.new(ScreenSpaceBounds.Width, ScreenSpaceBounds.Height)
            + GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
    end

    if not a1:IsA("SurfaceGui") then
        return nil
    end

    local Adornee = a1.Adornee or a1.Parent

    if Adornee and Adornee:IsA("BasePart") then
        local v2 = u5[a1.Face]
        local v3, v4 = a3:WorldToScreenPoint(Adornee.CFrame * v2 * ((((v2:Inverse()) * Adornee.Size):Abs()) * (Vector3.new(0.5 - v1.X, 0.5 - v1.Y, -0.5))))

        if not v4 then
            return nil
        end

        return Vector2.new(v3.X, v3.Y)
    end

    return nil
end