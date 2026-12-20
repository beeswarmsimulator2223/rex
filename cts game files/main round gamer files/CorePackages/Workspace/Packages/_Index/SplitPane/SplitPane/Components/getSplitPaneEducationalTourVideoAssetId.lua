-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.getSplitPaneEducationalTourVideoAssetId
-- Decompile time: 0.41 ms

require(script.Parent.SplitPaneEducationalTourSteps)
return function(a1, a2, a3) -- Line: 6; types: a2: boolean, a3: boolean
    if a3 then
        if a2 and a1.collapsedGamepadVideoAssetId ~= nil then
            return a1.collapsedGamepadVideoAssetId
        end

        if a1.collapsedVideoAssetId ~= nil then
            return a1.collapsedVideoAssetId
        end
    end

    if a2 and a1.gamepadVideoAssetId ~= nil then
        return a1.gamepadVideoAssetId
    end

    return a1.videoAssetId
end