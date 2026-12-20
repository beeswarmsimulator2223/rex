-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Constants.InlineSurveyPresets
-- Decompile time: 1.92 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
require(OnPlatformSurveys.Enums.InlineSurveyPreset)

local Surface = require(OnPlatformSurveys.Enums.Surface)
local u13 = {}
u13.NoInviteInContent = {hasInvite = false, surveySurface = Surface.InContent}
u13.NoInviteModal = {hasInvite = false, surveySurface = Surface.Modal}
u13.ModalInviteToModalSurvey = {hasInvite = true, inviteSurface = Surface.Modal, surveySurface = Surface.Modal}
u13.InContentInviteToModalSurvey = {hasInvite = true, inviteSurface = Surface.InContent, surveySurface = Surface.Modal}

return {
    DEFAULT_PRESET = "NoInviteModal",
    getPresentationConfig = function(a1) -- Line: 29; upvalues: u13 (val)
        return u13[a1 or "NoInviteModal"] or u13.NoInviteModal
    end,
}