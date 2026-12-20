-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Utils.toGuiSpace
-- Decompile time: 0.49 ms

local GuiService = game:GetService("GuiService")
return function(a1, a2) -- Line: 5; upvalues: GuiService (val); types: a1: userdata, a2: userdata
    local v1 = a2:FindFirstAncestorWhichIsA("ScreenGui")

    if v1 ~= nil and v1.IgnoreGuiInset then
        return a1 + GuiService:GetGuiInset()
    end

    return a1
end