-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isGlobalMessagePrefixEnabled
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local ExpChatGlobalTabDefaultExperimentation = (require(Parent.SocialExperiments)).ExpChatGlobalTabDefaultExperimentation
local u10 = nil

return function() -- Line: 21; upvalues: u10 (ref), ExpChatGlobalTabDefaultExperimentation (val)
    if u10 == nil then
        u10 = ExpChatGlobalTabDefaultExperimentation.getIsGlobalMessagePrefixEnabled()
    end

    return u10
end