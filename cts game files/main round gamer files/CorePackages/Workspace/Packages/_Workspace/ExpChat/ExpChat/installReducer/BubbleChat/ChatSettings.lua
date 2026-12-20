-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.BubbleChat.ChatSettings
-- Decompile time: 2.53 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ConfigurationObjectsLoaded = require(Actions.ConfigurationObjectsLoaded)
local BubbleChatSettingsChanged = require(Actions.BubbleChatSettingsChanged)
local BubbleChatChildSettingChanged = require(Actions.BubbleChatChildSettingChanged)
local BubbleChatChildRemoved = require(Actions.BubbleChatChildRemoved)
local DefaultSettings = require(script.Parent.DefaultSettings)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ConfigurationObjectsLoaded.name] = function(a1, a2) -- Line: 16; upvalues: Dictionary (val)
    return Dictionary.join(a1, a2.bubbleChatSettings)
end

v1[BubbleChatSettingsChanged.name] = function(a1, a2) -- Line: 20; upvalues: Dictionary (val)
    local join = Dictionary.join
    local v1 = {}
    v1[a2.property] = a2.value

    return join(a1, v1)
end

v1[BubbleChatChildSettingChanged.name] = function(a1, a2) -- Line: 26; upvalues: Dictionary (val)
    local join = Dictionary.join
    local v1 = {}
    local childName = a2.childName
    local join_2 = Dictionary.join
    local v2 = a1[a2.childName]
    local v3 = {}
    v3[a2.property] = a2.value
    v1[childName] = (join_2(v2, v3))

    return join(a1, v1)
end

v1[BubbleChatChildRemoved.name] = function(a1, a2) -- Line: 34; upvalues: Dictionary (val)
    return Dictionary.removeKey(a1, a2.childName)
end

return createReducer(DefaultSettings, v1)