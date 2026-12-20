-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Utility.SessionUtility
-- Decompile time: 2.12 ms

local SessionService = game:GetService("SessionService")
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local GetFFlagEnableARFlowSession = require(Parent.Flags.GetFFlagEnableARFlowSession)
local SendAnalytics = require(Parent.Utility.SendAnalytics)

return {
    startAbuseReportSession = function(a1)
        -- Line: 12
        -- upvalues: GetFFlagEnableARFlowSession (val), SessionService (val), Constants (val), SendAnalytics (val)
        if GetFFlagEnableARFlowSession() then
            if not SessionService:SessionExists(Constants.Session.StructuralIdentifier.AbuseReport) then
                SessionService:SetSession(Constants.Session.StructuralIdentifier.Level1, Constants.Session.StructuralIdentifier.AbuseReport, Constants.Session.StructuralIdentifier.AbuseReport)
            end

            SessionService:SetMetadata(Constants.Session.StructuralIdentifier.AbuseReport, Constants.Session.Metadata.EntryPoint, a1)
            SessionService:SetMetadata(Constants.Session.StructuralIdentifier.AbuseReport, Constants.Session.Metadata.DeleteOnGameLeave, "True")

            SendAnalytics(
                Constants.Analytics.ReportFlowOpened,
                Constants.Analytics.ReportFlowOpened,
                {source = a1}
            )
        end
    end,
    endAbuseReportSession = function() -- Line: 43; upvalues: GetFFlagEnableARFlowSession (val), SessionService (val), Constants (val)
        if GetFFlagEnableARFlowSession()
            and SessionService:SessionExists(Constants.Session.StructuralIdentifier.AbuseReport) then
            SessionService:RemoveSession(Constants.Session.StructuralIdentifier.AbuseReport)
        end
    end,
}