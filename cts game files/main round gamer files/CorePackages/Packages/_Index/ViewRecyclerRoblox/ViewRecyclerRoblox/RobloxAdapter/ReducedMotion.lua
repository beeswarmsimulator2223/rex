-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.ReducedMotion
-- Decompile time: 0.47 ms

local GuiService = game:GetService("GuiService")
return {
    isEnabled = function() -- Line: 8; upvalues: GuiService (val)
        return GuiService.ReducedMotionEnabled
    end,
}