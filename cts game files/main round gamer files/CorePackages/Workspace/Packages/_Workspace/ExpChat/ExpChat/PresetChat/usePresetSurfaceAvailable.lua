-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.usePresetSurfaceAvailable
-- Decompile time: 1.23 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local SignalsReact = require(Parent.SignalsReact)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local FFlagExpChatUniverseChatPresetEnabled = require(ExpChat.Flags.FFlagExpChatUniverseChatPresetEnabled)
local Constants = require(ExpChat.PresetChat.Constants)

return function(a1)
    -- Line: 26
    -- upvalues: GetPresetChatStore (val), SignalsReact (val), Constants (val)
    -- upvalues: FFlagExpChatUniverseChatPresetEnabled (val)
    -- types: a1: userdata?
    local v1 = GetPresetChatStore(false)
    local v2 = SignalsReact.useSignalState(v1.getIsEnabled)
    local v3 = SignalsReact.useSignalState(v1.getAccessLevel)

    if v2 and v3 == Constants.AccessLevel.Enabled then
        if a1 == nil and not FFlagExpChatUniverseChatPresetEnabled then
            return false
        end

        return true
    end

    return false
end