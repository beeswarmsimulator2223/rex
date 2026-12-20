-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SkinColor.getGuiInputPosition
-- Decompile time: 0.55 ms

local GuiService = game:GetService("GuiService")
return function(a1, a2) -- Line: 9; upvalues: GuiService (val); types: a1: userdata, a2: userdata
    local v1 = a2:FindFirstAncestorWhichIsA("ScreenGui")

    if v1 ~= nil and v1.IgnoreGuiInset then
        return a1
            + GuiService:GetInsetArea(if v1.ScreenInsets ~= Enum.ScreenInsets.DeviceSafeInsets then Enum.ScreenInsets.None else Enum.ScreenInsets.DeviceSafeInsets).Min
    end

    return a1
end