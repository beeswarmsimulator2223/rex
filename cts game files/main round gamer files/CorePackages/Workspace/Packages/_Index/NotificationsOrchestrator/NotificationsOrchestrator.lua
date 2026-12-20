-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator
-- Decompile time: 1.75 ms

require(script.Types)

local SlotId = require(script.Enums.SlotId)
local SlotGroup = require(script.Enums.SlotGroup)
local SlotGroupBySlotId = require(script.Config.SlotGroupBySlotId)
local SlotGroupConfigByGroupId = require(script.Config.SlotGroupConfigByGroupId)
local SlotConfigBySlotId = require(script.Config.SlotConfigBySlotId)
local GetNotificationsStore = require(script.Stores.GetNotificationsStore)
local FFlagEnableNotificationsOrchestratorUnifiedLogging = require(script.Flags.FFlagEnableNotificationsOrchestratorUnifiedLogging)

return {
    SlotId = SlotId,
    SlotGroup = SlotGroup,
    SlotGroupBySlotId = SlotGroupBySlotId,
    GlobalSlotGroupConfig = SlotGroupConfigByGroupId.GlobalSlotGroupConfig,
    SlotGroupConfigByGroupId = SlotGroupConfigByGroupId.SlotGroupConfigByGroupId,
    getSlotGroupConfig = SlotGroupConfigByGroupId.getSlotGroupConfig,
    GlobalSlotConfig = SlotConfigBySlotId.GlobalSlotConfig,
    SlotConfigBySlotId = SlotConfigBySlotId.SlotConfigBySlotId,
    getSlotConfig = SlotConfigBySlotId.getSlotConfig,
    GetNotificationsStore = GetNotificationsStore,
    submit = function(a1) -- Line: 44; upvalues: GetNotificationsStore (val)
        return GetNotificationsStore(false).submit(a1)
    end,
    revoke = function(a1) -- Line: 48; upvalues: GetNotificationsStore (val)
        GetNotificationsStore(false).revoke(a1)
    end,
    report = function(a1, a2, a3) -- Line: 52; upvalues: GetNotificationsStore (val)
        GetNotificationsStore(false).report(a1, a2, a3)
    end,
    getActiveForSlot = function(a1) -- Line: 56; upvalues: GetNotificationsStore (val)
        return GetNotificationsStore(false).getActiveForSlot(a1)
    end,
    setInExperienceShopOpen = function(a1) -- Line: 60; upvalues: GetNotificationsStore (val); types: a1: boolean
        GetNotificationsStore(false).setInExperienceShopOpen(a1)
    end,
    Flags = {
        FFlagEnableNotificationsOrchestratorUnifiedLogging = FFlagEnableNotificationsOrchestratorUnifiedLogging,
    },
    ["jest.config"] = script["jest.config"],
}