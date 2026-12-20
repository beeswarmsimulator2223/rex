-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.DisplayOptions
-- Decompile time: 7.60 ms

local CorePackages = game:GetService("CorePackages")
local VRService = game:GetService("VRService")
local GuiService = game:GetService("GuiService")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent_2 = script.Parent.Parent
local Actions = script.Parent.Parent.Actions
local SetPlayerListVisibility = require(Actions.SetPlayerListVisibility)
local SetPlayerListEnabled = require(Actions.SetPlayerListEnabled)
local SetTempHideKey = require(Actions.SetTempHideKey)
local SetPerformanceStatsVisible = require(Actions.SetPerformanceStatsVisible)
local SetSmallTouchDevice = require(Actions.SetSmallTouchDevice)
local SetTenFootInterface = require(Actions.SetTenFootInterface)
local SetInspectMenuEnabled = require(Actions.SetInspectMenuEnabled)
local SetIsUsingGamepad = require(Actions.SetIsUsingGamepad)
local SetHasPermissionToVoiceChat = require(Actions.SetHasPermissionToVoiceChat)
local SetMinimized = require(Actions.SetMinimized)
local SetSubjectToChinaPolicies = require(Actions.SetSubjectToChinaPolicies)
local FFlagPlayerListPersistVisibility = require(Parent_2.Flags.FFlagPlayerListPersistVisibility)
local GameSettings = if not FFlagPlayerListPersistVisibility then nil else UserSettings().GameSettings
local v1 = {
    isMinimized = false,
    setVisible = false,
    isVisible = true,
    isSmallTouchDevice = false,
    performanceStatsVisible = false,
    playerlistCoreGuiEnabled = true,
    isTenFootInterface = false,
    isUsingGamepad = false,
    hasPermissionToVoiceChat = false,
    subjectToChinaPolicies = true,
    vrEnabled = VRService.VREnabled,
    inspectMenuEnabled = GuiService:GetInspectMenuEnabled(),
    tempHideKeys = {},
}

local function updateIsVisible(a1) -- Line: 44; upvalues: Cryo (val)
    a1.isVisible = a1.setVisible

    if not a1.isTenFootInterface then
        a1.isVisible = a1.isVisible
    end

    local isVisible = a1.isVisible and Cryo.isEmpty(a1.tempHideKeys)
    a1.isVisible = isVisible

    return a1
end

local createReducer = Rodux.createReducer
local v2 = {}

v2[SetPlayerListVisibility.name] = function(a1, a2)
    -- Line: 57
    -- upvalues: FFlagPlayerListPersistVisibility (val), GameSettings (val), Cryo (val)
    if FFlagPlayerListPersistVisibility and not a1.isSmallTouchDevice and not a1.isTenFootInterface then
        GameSettings.PlayerListVisible = a2.isVisible
    end

    local v1 = Cryo.Dictionary.join(
        a1,
        {setVisible = a2.isVisible}
    )
    v1.isVisible = v1.setVisible

    if not v1.isTenFootInterface then
        v1.isVisible = v1.isVisible
    end

    local isVisible = v1.isVisible and Cryo.isEmpty(v1.tempHideKeys)
    v1.isVisible = isVisible

    return v1
end

v2[SetPlayerListEnabled.name] = function(a1, a2) -- Line: 69; upvalues: Cryo (val)
    local v1 = nil

    if not a2.isEnabled then
        v1 = false
    end

    local v2 = Cryo.Dictionary.join(
        a1,
        {playerlistCoreGuiEnabled = a2.isEnabled, setVisible = v1}
    )
    v2.isVisible = v2.setVisible

    if not v2.isTenFootInterface then
        v2.isVisible = v2.isVisible
    end

    local isVisible = v2.isVisible and Cryo.isEmpty(v2.tempHideKeys)
    v2.isVisible = isVisible

    return v2
end

v2[SetTempHideKey.name] = function(a1, a2) -- Line: 81; upvalues: Cryo (val)
    local tempHideValue = a2.tempHideValue

    if tempHideValue == nil then
        tempHideValue = Cryo.None
    end

    local v1 = Cryo.Dictionary.join(
        a1,
        {
            tempHideKeys = Cryo.Dictionary.join(
                a1.tempHideKeys,
                {[a2.tempHideKey] = tempHideValue}
            ),
        }
    )
    v1.isVisible = v1.setVisible

    if not v1.isTenFootInterface then
        v1.isVisible = v1.isVisible
    end

    local isVisible = v1.isVisible and Cryo.isEmpty(v1.tempHideKeys)
    v1.isVisible = isVisible

    return v1
end

v2[SetPerformanceStatsVisible.name] = function(a1, a2) -- Line: 93; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {performanceStatsVisible = a2.isVisible}
    )
end

v2[SetSmallTouchDevice.name] = function(a1, a2) -- Line: 99; upvalues: Cryo (val)
    local v1 = Cryo.Dictionary.join(
        a1,
        {isSmallTouchDevice = a2.isSmallTouchDevice}
    )
    v1.isVisible = v1.setVisible

    if not v1.isTenFootInterface then
        v1.isVisible = v1.isVisible
    end

    local isVisible = v1.isVisible and Cryo.isEmpty(v1.tempHideKeys)
    v1.isVisible = isVisible

    return v1
end

v2[SetTenFootInterface.name] = function(a1, a2) -- Line: 105; upvalues: Cryo (val)
    local setVisible = a1.setVisible

    if a2.isTenFootInterface then
        setVisible = false
    end

    local v1 = Cryo.Dictionary.join(
        a1,
        {isTenFootInterface = a2.isTenFootInterface, setVisible = setVisible}
    )
    v1.isVisible = v1.setVisible

    if not v1.isTenFootInterface then
        v1.isVisible = v1.isVisible
    end

    local isVisible = v1.isVisible and Cryo.isEmpty(v1.tempHideKeys)
    v1.isVisible = isVisible

    return v1
end

v2[SetInspectMenuEnabled.name] = function(a1, a2) -- Line: 116; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {inspectMenuEnabled = a2.enabled}
    )
end

v2[SetIsUsingGamepad.name] = function(a1, a2) -- Line: 122; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {isUsingGamepad = a2.isUsingGamepad}
    )
end

v2[SetHasPermissionToVoiceChat.name] = function(a1, a2) -- Line: 128; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {hasPermissionToVoiceChat = a2.hasPermissionToVoiceChat}
    )
end

v2[SetMinimized.name] = function(a1, a2) -- Line: 134; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {isMinimized = a2.isMinimized}
    )
end

v2[SetSubjectToChinaPolicies.name] = function(a1, a2) -- Line: 140; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {subjectToChinaPolicies = a2.subjectToChinaPolicies}
    )
end

return (createReducer(v1, v2))