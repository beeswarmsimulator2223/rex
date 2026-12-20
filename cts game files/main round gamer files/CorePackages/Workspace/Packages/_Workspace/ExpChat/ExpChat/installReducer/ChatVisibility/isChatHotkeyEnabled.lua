-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatVisibility.isChatHotkeyEnabled
-- Decompile time: 3.45 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ChatInputBarConfigurationEnabled = require(Actions.ChatInputBarConfigurationEnabled)
local SetCoreGuiEnabledChanged = require(Actions.SetCoreGuiEnabledChanged)
local ClientAppLoaded = ExpChatShared.Actions.ClientAppLoaded
local DevTextBoxEnabledChanged = require(Actions.DevTextBoxEnabledChanged)
local FFlagExpChatFixDevTextBoxReset = require(ExpChat.Flags.FFlagExpChatFixDevTextBoxReset)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ChatInputBarConfigurationEnabled.name] = function(a1, a2)
    -- Line: 30
    -- upvalues: FFlagExpChatFixDevTextBoxReset (val), Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {
            _propertyEnabled = a2.enabled,
            value = if not FFlagExpChatFixDevTextBoxReset then
                a1._coreGuiEnabled and not a1._devTextBoxEnabled and a2.enabled
            else
                a1._coreGuiEnabled and (a2.enabled or a1._devTextBoxEnabled),
        }
    )
end

v1[SetCoreGuiEnabledChanged.name] = function(a1, a2)
    -- Line: 41
    -- upvalues: FFlagExpChatFixDevTextBoxReset (val), Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {
            _coreGuiEnabled = a2.enabled,
            value = if not FFlagExpChatFixDevTextBoxReset then
                a1._propertyEnabled and not a1._devTextBoxEnabled and a2.enabled
            else
                a2.enabled and (a1._propertyEnabled or a1._devTextBoxEnabled),
        }
    )
end

v1[DevTextBoxEnabledChanged.name] = function(a1, a2)
    -- Line: 52
    -- upvalues: FFlagExpChatFixDevTextBoxReset (val), Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {
            _devTextBoxEnabled = a2.enabled,
            value = if not FFlagExpChatFixDevTextBoxReset then
                a1._coreGuiEnabled and a2.enabled
            else
                a1._coreGuiEnabled and (a1._propertyEnabled or a2.enabled),
        }
    )
end

v1[ClientAppLoaded.name] = function(a1, a2) -- Line: 63; upvalues: Dictionary (val); types: a1: table
    return Dictionary.join(
        a1,
        {
            _coreGuiEnabled = a2.isChatCoreGuiEnabled,
            value = if a1._propertyEnabled then
                a2.isChatCoreGuiEnabled
            else
                a1._devTextBoxEnabled and a2.isChatCoreGuiEnabled,
        }
    )
end

return createReducer(
    {_propertyEnabled = true, _coreGuiEnabled = true, _devTextBoxEnabled = false, value = true},
    v1
)