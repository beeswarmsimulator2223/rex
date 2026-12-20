-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.getGlobalWelcomeMessageKey
-- Decompile time: 0.56 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local ExpChatGlobalTabDefaultExperimentation = (require(Parent.SocialExperiments)).ExpChatGlobalTabDefaultExperimentation
local u10 = nil

return function() -- Line: 23; upvalues: u10 (ref), ExpChatGlobalTabDefaultExperimentation (val)
    if u10 == nil then
        u10 = ExpChatGlobalTabDefaultExperimentation.getGlobalWelcomeMessageKey()
    end

    return u10
end