-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ExpChatFriendsTabFewFriendsUserExperimentation
-- Decompile time: 3.45 ms

local IXPService = game:GetService("IXPService")
local u10 = game:DefineFastString("ExpChatFriendsTabFewFriendsUserExperimentLayer", "ExperienceChat.FriendsTab.FewFriendsUser")
local u11 = false

return {
    logExposure = function() -- Line: 12; upvalues: u11 (ref), IXPService (val), u10 (val)
        if u11 then
            return
        end

        u11 = true
        pcall(function() -- Line: 20; upvalues: IXPService (upval), u10 (upval)
            IXPService:LogFlagLinkedUserLayerExposure(u10)
        end)
    end,
}