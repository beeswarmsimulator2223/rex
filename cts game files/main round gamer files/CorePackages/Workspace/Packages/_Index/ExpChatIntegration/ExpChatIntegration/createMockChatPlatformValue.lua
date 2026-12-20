-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.createMockChatPlatformValue
-- Decompile time: 1.33 ms

local Parent = script:FindFirstAncestor("ExpChatIntegration").Parent
local Signals = require(Parent.Signals)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(Parent.SharedFlags).FFlagFriendsChatSuggestedUsersXSmallRows

require(script.Parent.ChatPlatformTypes)

local createDefaultChatPlatformValue = require(script.Parent.createDefaultChatPlatformValue)

return function(a1)
    -- Line: 32
    -- upvalues: createDefaultChatPlatformValue (val), Signals (val), FFlagFriendsChatSuggestedUsersXSmallRows (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local v2 = createDefaultChatPlatformValue()
    local getChatInputBarSettings = v2.getChatInputBarSettings

    if v1.chatInputBarSettings ~= nil then
        getChatInputBarSettings = Signals.createSignal(v1.chatInputBarSettings)
    end

    local getInterpolators = v2.getInterpolators

    if v1.interpolators ~= nil then
        getInterpolators = Signals.createSignal(v1.interpolators)
    end

    local getTransparencyStore = v2.getTransparencyStore
    local transparencyStore = v1.transparencyStore

    if transparencyStore ~= nil then
        function getTransparencyStore(a1) -- Line: 49; upvalues: transparencyStore (val); types: a1: boolean
            return transparencyStore
        end
    end

    local v3 = {
        getChatWindowWidth = if not FFlagFriendsChatSuggestedUsersXSmallRows then
            nil
        else
            v1.getChatWindowWidth or v2.getChatWindowWidth,
        getChatInputBarSettings = getChatInputBarSettings,
    }
    local chatWindowSettings = v1.chatWindowSettings or v2.chatWindowSettings
    v3.chatWindowSettings = chatWindowSettings
    v3.getInterpolators = getInterpolators
    v3.getTransparencyStore = getTransparencyStore

    return v3
end