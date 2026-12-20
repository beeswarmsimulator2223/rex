-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Models.ScreenItem
-- Decompile time: 0.57 ms

return {
    Priority = {Default = 1, Overlay = 2, Elevated = 3, Immediate = 4},
    new = function(a1, a2, a3) -- Line: 10
        return {id = a1, priority = a2, createdAt = tick(), data = a3}
    end,
}