-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Analytics.sendButtonClickEvent
-- Decompile time: 0.54 ms

return function(a1, a2, a3, a4) -- Line: 1; types: a2: string, a3: string, a4: string
    a1.sendEventDeferred(
        a2,
        "buttonClick",
        {origin = a3, btn = a4}
    )
end