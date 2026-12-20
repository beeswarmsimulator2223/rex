-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator.Config.SlotGroupBySlotId
-- Decompile time: 0.68 ms

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
local SlotId = require(NotificationsOrchestrator.Enums.SlotId)
local SlotGroup = require(NotificationsOrchestrator.Enums.SlotGroup)
local v1 = {}
v1[SlotId.EducationTooltipOnHamburger] = SlotGroup.PopUps
v1[SlotId.EducationTooltipOnShopIcon] = SlotGroup.PopUps

return v1