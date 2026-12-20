-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Analytics.fireReportStats
-- Decompile time: 0.47 ms

return function(a1) -- Line: 1
    return function(a1_2, a2) -- Line: 2; upvalues: a1 (val)
        a1.diagImpl:reportStats(a1.eventList[a1_2].name, a2.loadingTime)
    end
end