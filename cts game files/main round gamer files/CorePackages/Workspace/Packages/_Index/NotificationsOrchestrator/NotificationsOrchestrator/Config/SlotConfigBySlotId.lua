-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator.Config.SlotConfigBySlotId
-- Decompile time: 0.63 ms

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
require(NotificationsOrchestrator.Enums.SlotId)
require(NotificationsOrchestrator.Types)

local u12 = {
    lifecycle = {
        frequency = {maxImpressions = 10, window = "session", cooldownSeconds = 60},
        visibility = {delayMs = 0, autoDismissAfterMs = 0},
    },
}
local u16 = {}

return {
    GlobalSlotConfig = u12,
    SlotConfigBySlotId = u16,
    getSlotConfig = function(a1) -- Line: 30; upvalues: u16 (val), u12 (val)
        return u16[a1] or u12
    end,
}