-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.InExpBugReportPolicyWatcher
-- Decompile time: 0.98 ms

local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local GetAppPolicyStore = (require(CorePackages.Workspace.Packages.UniversalAppPolicy)).GetAppPolicyStore

return {
    disposer = Signals.createEffect(function(a1) -- Line: 8; upvalues: GetAppPolicyStore (val)
        if GetAppPolicyStore(false).getAppPolicy(a1).getEnableInAppFeedbackAbuseReport() then
            local success, err = pcall(require, script.Parent.InExpBugReport)

            if not success then
                warn("Failure to Start CoreScript module InExpBugReport.\n" .. err)
            end
        end
    end),
}