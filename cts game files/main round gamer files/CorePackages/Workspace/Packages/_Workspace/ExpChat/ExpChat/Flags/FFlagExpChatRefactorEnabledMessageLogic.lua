-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagExpChatRefactorEnabledMessageLogic
-- Decompile time: 0.75 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
return require(Parent.SharedFlags).FFlagAllowAmpV2FeatureAccessCall
    and game:DefineFastFlag("ExpChatRefactorEnabledMessageLogic", false)