-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.showSaveAvatarTimeoutFeatureRestriction
-- Decompile time: 0.76 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local CorePackages = game:GetService("CorePackages")
local showAvatarChangeFeatureRestriction = (require(CorePackages.Workspace.Packages.AvatarExperienceCommon)).Utils.showAvatarChangeFeatureRestriction

return function(a1)
    -- Line: 16
    -- upvalues: AvatarEditorService (val), showAvatarChangeFeatureRestriction (val)
    -- types: a1: userdata?
    (a1 or AvatarEditorService):SignalSaveAvatarPermissionDenied()
    showAvatarChangeFeatureRestriction()
end