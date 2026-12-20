-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.createDefaultChatPlatformValue
-- Decompile time: 1.79 ms

local Parent = script:FindFirstAncestor("ExpChatIntegration").Parent
local Signals = require(Parent.Signals)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(Parent.SharedFlags).FFlagFriendsChatSuggestedUsersXSmallRows

require(script.Parent.ChatPlatformTypes)

local u18 = {ChatWindowBackgroundTransparency = 0.3, ChatWindowMaxWidth = 600, ChatWindowMaxHeight = 400}
u18.ChatWindowBackgroundColor3 = Color3.fromRGB(34, 34, 34)
local u24 = {}

function u24.getBackgroundColor(a1) -- Line: 35
    return a1.BackgroundColor3
end

function u24.getBackgroundTransparency(a1) -- Line: 38
    return a1.BackgroundTransparency
end

local u27 = {}

function u27.setTextboxFocus() -- Line: 44
end

function u27.clearTextboxFocus() -- Line: 45
end

function u27.setDictationActive() -- Line: 46
end

function u27.clearDictationActive() -- Line: 47
end

return function()
    -- Line: 50
    -- upvalues: FFlagFriendsChatSuggestedUsersXSmallRows (val), Signals (val), u18 (val), u24 (val), u27 (val)
    return {
        getChatWindowWidth = if not FFlagFriendsChatSuggestedUsersXSmallRows then nil else Signals.createSignal(nil),
        getChatInputBarSettings = Signals.createSignal({}),
        chatWindowSettings = u18,
        getInterpolators = Signals.createSignal(u24),
        getTransparencyStore = function(a1) -- Line: 58; upvalues: u27 (upval); types: a1: boolean
            return u27
        end,
    }
end