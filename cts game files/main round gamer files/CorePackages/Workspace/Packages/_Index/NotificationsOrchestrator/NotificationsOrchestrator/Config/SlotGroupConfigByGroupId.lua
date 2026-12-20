-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator.Config.SlotGroupConfigByGroupId
-- Decompile time: 0.50 ms

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
require(NotificationsOrchestrator.Enums.SlotGroup)
require(NotificationsOrchestrator.Types)

local u12 = {capacity = 1, frequency = {maxImpressions = 10, window = "session", cooldownSeconds = 60}}
local u14 = {}

return {
    GlobalSlotGroupConfig = u12,
    SlotGroupConfigByGroupId = u14,
    getSlotGroupConfig = function(a1) -- Line: 25; upvalues: u14 (val), u12 (val)
        return u14[a1] or u12
    end,
}