-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Analytics.logInputTypeChanged
-- Decompile time: 0.22 ms

return function(a1, a2, a3) -- Line: 1; types: a2: string
    a1:sendEventDeferred(a2, "inputTypeChanged", a3)
end