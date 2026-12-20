-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.getSplitPaneEducationalTourInputLayout
-- Decompile time: 0.61 ms

return function(a1, a2, a3) -- Line: 9; types: a1: boolean, a2: boolean, a3: number
    return {
        isGamepadVideo = a1 and not a2,
        isGamepadPlacement = a1 and (not a2 or a3 == 3),
    }
end