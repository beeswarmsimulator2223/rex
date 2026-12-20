-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isGlobalTabFirst
-- Decompile time: 0.72 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local ExpChatShared = require(Parent.ExpChatShared)
local ExpChatGlobalTabDefaultExperimentation = (require(Parent.SocialExperiments)).ExpChatGlobalTabDefaultExperimentation
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local u15 = nil

return function()
    -- Line: 24
    -- upvalues: u15 (ref), GetFFlagTextChatEnableUniverseChatTabs (val), ExpChatGlobalTabDefaultExperimentation (val)
    if u15 == nil then
        u15 = GetFFlagTextChatEnableUniverseChatTabs()
            and ExpChatGlobalTabDefaultExperimentation.getIsGlobalTabDefault()
    end

    return u15
end