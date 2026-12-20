-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.getDeviceBottomInset
-- Decompile time: 2.60 ms

local GuiService = game:GetService("GuiService")
return function() -- Line: 4; upvalues: GuiService (val)
    local success_2, v1
    local success, err = pcall(function() -- Line: 5; upvalues: GuiService (upval)
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
        return GuiService:GetInsetArea(Enum.ScreenInsets.None).Max.Y
            - InsetArea.Max.Y
    end)

    if success and typeof(err) == "number" then
        return (math.max(0, err))
    end

    success_2, _, v1 = pcall(function() -- Line: 13; upvalues: GuiService (upval)
        return GuiService:GetGuiInset()
    end)

    if success_2 and typeof(v1) == "Vector2" then
        return (math.max(0, v1.Y))
    end

    return 0
end