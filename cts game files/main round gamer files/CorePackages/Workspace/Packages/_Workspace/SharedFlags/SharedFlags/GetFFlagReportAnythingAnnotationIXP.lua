-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagReportAnythingAnnotationIXP
-- Decompile time: 4.70 ms

game:DefineFastFlag("ReportAnythingAnnotationIXP", false)
return function() -- Line: 3
    return game:GetEngineFeature("ReportAnythingScreenshotOrientation")
        and game:GetFastFlag("ReportAnythingAnnotationIXP")
end