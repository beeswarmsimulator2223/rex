-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.IXP.TnSIXPWrapper
-- Decompile time: 0.68 ms

local CorePackages = game:GetService("CorePackages")
local default = require(CorePackages.Workspace.Packages.TrustAndSafetyIxp).TrustAndSafetyIXPManager.default

return {
    getReportAnythingAvatarEnabled = function() -- Line: 9; upvalues: default (val)
        return default:getReportAnythingAvatarEnabled()
    end,
    getReportAnythingExperienceEnabled = function() -- Line: 12; upvalues: default (val)
        return default:getReportAnythingExperienceEnabled()
    end,
}