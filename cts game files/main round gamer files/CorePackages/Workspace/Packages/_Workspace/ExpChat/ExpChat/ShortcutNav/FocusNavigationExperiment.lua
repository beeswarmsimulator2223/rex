-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ShortcutNav.FocusNavigationExperiment
-- Decompile time: 1.48 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local v1 = game:DefineFastFlag("ExpChatFocusNavigation", false)
local v2 = game:DefineFastFlag("ExpChatFocusNavigationIxpEnabled", false)
local v3 = game:DefineFastFlag("ExpChatFocusNavigationBackupIxpEnabled", false)
local u33 = game:DefineFastString("ExpChatFocusNavigationIxpLayer", "ExperienceChat.FocusNavigation")

return {
    isTabNavEnabled = v1,
    isExposureLoggingEnabled = v2,
    isBackupExposureLoggingEnabled = v3,
    logExposure = function() -- Line: 27; upvalues: IXPServiceWrapper (val), u33 (val)
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u33)
    end,
}