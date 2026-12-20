-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatVisibility.isChannelBarEnabled
-- Decompile time: 3.79 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ChannelTabsConfigurationEnabled = require(Actions.ChannelTabsConfigurationEnabled)
local ChatTopBarButtonActivated = require(Actions.ChatTopBarButtonActivated)
local SetCoreGuiEnabledChanged = require(Actions.SetCoreGuiEnabledChanged)
local ClientAppLoaded = ExpChatShared.Actions.ClientAppLoaded
local createReducer = Rodux.createReducer
local v1 = {}

v1[ChannelTabsConfigurationEnabled.name] = function(a1, a2)
    -- Line: 29
    -- upvalues: Dictionary (val)
    -- types: a1: table
    local join = Dictionary.join
    local v1 = {_propertyEnabled = a2.enabled}
    local _topBarVisibility = a1._topBarVisibility and a1._coreGuiEnabled and a2.enabled
    v1.value = _topBarVisibility

    return join(a1, v1)
end

v1[ChatTopBarButtonActivated.name] = function(a1, a2) -- Line: 36; upvalues: Dictionary (val); types: a1: table
    local join = Dictionary.join
    local v1 = {_topBarVisibility = a2.isVisible}
    local _propertyEnabled = a1._propertyEnabled and a1._coreGuiEnabled and a2.isVisible
    v1.value = _propertyEnabled

    return join(a1, v1)
end

v1[SetCoreGuiEnabledChanged.name] = function(a1, a2) -- Line: 43; upvalues: Dictionary (val); types: a1: table
    local join = Dictionary.join
    local v1 = {_coreGuiEnabled = a2.enabled}
    local _propertyEnabled = a1._propertyEnabled and a1._topBarVisibility and a2.enabled
    v1.value = _propertyEnabled

    return join(a1, v1)
end

v1[ClientAppLoaded.name] = function(a1, a2) -- Line: 50; upvalues: Dictionary (val); types: a1: table
    local join = Dictionary.join
    local v1 = {_coreGuiEnabled = a2.isChatCoreGuiEnabled}
    local _propertyEnabled = a1._propertyEnabled
        and a1._topBarVisibility and a2.isChatCoreGuiEnabled
    v1.value = _propertyEnabled

    return join(a1, v1)
end

return createReducer(
    {_propertyEnabled = false, _coreGuiEnabled = true, _topBarVisibility = true, value = false},
    v1
)