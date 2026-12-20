-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isGlobalBubbleChatEnabled
-- Decompile time: 1.26 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local ExpChatGlobalTabDefaultExperimentation = (require(Parent.SocialExperiments)).ExpChatGlobalTabDefaultExperimentation
local u10 = nil

return function() -- Line: 22; upvalues: u10 (ref), ExpChatGlobalTabDefaultExperimentation (val)
    if u10 == nil then
        u10 = ExpChatGlobalTabDefaultExperimentation.getIsGlobalBubbleChatEnabled()
    end

    return u10
end