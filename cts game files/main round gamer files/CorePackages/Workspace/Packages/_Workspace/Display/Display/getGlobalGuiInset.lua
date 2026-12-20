-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Display.Display.getGlobalGuiInset
-- Decompile time: 0.57 ms

local GuiService = game:GetService("GuiService")
return function() -- Line: 10; upvalues: GuiService (val)
    local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
    return {
        top = GuiInset.Y,
        left = GuiInset.X,
        bottom = GuiInset_2.Y,
        right = GuiInset_2.X,
    }
end