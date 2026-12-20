-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatVisibility.isChatInputBarEnabled
-- Decompile time: 3.89 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ChatInputBarConfigurationEnabled = require(Actions.ChatInputBarConfigurationEnabled)
local ChatTopBarButtonActivated = require(Actions.ChatTopBarButtonActivated)
local SetCoreGuiEnabledChanged = require(Actions.SetCoreGuiEnabledChanged)
local ClientAppLoaded = ExpChatShared.Actions.ClientAppLoaded
local DevTextBoxEnabledChanged = require(Actions.DevTextBoxEnabledChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ChatInputBarConfigurationEnabled.name] = function(a1, a2)
    -- Line: 31
    -- upvalues: Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {
            _propertyEnabled = a2.enabled,
            value = a1._topBarVisibility
                and a1._coreGuiEnabled and not a1._devTextBoxEnabled and a2.enabled,
        }
    )
end

v1[ChatTopBarButtonActivated.name] = function(a1, a2) -- Line: 43; upvalues: Dictionary (val); types: a1: table
    return Dictionary.join(
        a1,
        {
            _topBarVisibility = a2.isVisible,
            value = a1._propertyEnabled
                and a1._coreGuiEnabled and not a1._devTextBoxEnabled and a2.isVisible,
        }
    )
end

v1[SetCoreGuiEnabledChanged.name] = function(a1, a2) -- Line: 55; upvalues: Dictionary (val); types: a1: table
    return Dictionary.join(
        a1,
        {
            _coreGuiEnabled = a2.enabled,
            value = a1._propertyEnabled
                and a1._topBarVisibility and not a1._devTextBoxEnabled and a2.enabled,
        }
    )
end

v1[DevTextBoxEnabledChanged.name] = function(a1, a2) -- Line: 67; upvalues: Dictionary (val); types: a1: table
    local join = Dictionary.join
    local v1 = {_devTextBoxEnabled = a2.enabled}
    local _propertyEnabled = a1._propertyEnabled
        and a1._topBarVisibility and a1._coreGuiEnabled and not a2.enabled
    v1.value = _propertyEnabled

    return join(a1, v1)
end

v1[ClientAppLoaded.name] = function(a1, a2) -- Line: 74; upvalues: Dictionary (val); types: a1: table
    return Dictionary.join(
        a1,
        {
            _coreGuiEnabled = a2.isChatCoreGuiEnabled,
            value = a1._propertyEnabled
                and a1._topBarVisibility
                    and not a1._devTextBoxEnabled and a2.isChatCoreGuiEnabled,
        }
    )
end

return createReducer(
    {
        _propertyEnabled = true,
        _coreGuiEnabled = true,
        _topBarVisibility = true,
        _devTextBoxEnabled = false,
        value = true,
    },
    v1
)