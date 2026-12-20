-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ClientSettings.reducer
-- Decompile time: 1.18 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ClientSettingsLoaded = require(Actions.ClientSettingsLoaded)
local ClientSettingsChanged = require(Actions.ClientSettingsChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ClientSettingsLoaded.name] = function(a1, a2) -- Line: 18; upvalues: Dictionary (val)
    return Dictionary.join(a1, a2.value)
end

v1[ClientSettingsChanged.name] = function(a1, a2) -- Line: 22; upvalues: Dictionary (val)
    local join = Dictionary.join
    local v1 = {}
    v1[a2.property] = a2.value

    return join(a1, v1)
end

return createReducer(
    {preferredTransparency = 1},
    v1
)