-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitPaneEducationalTourSteps
-- Decompile time: 0.33 ms

local SplitPaneEducationalTourVideoAssetIds = require(script.Parent.Parent.Flags.SplitPaneEducationalTourVideoAssetIds)
return {
    {
        videoAssetId = SplitPaneEducationalTourVideoAssetIds.step1Video,
        gamepadVideoAssetId = SplitPaneEducationalTourVideoAssetIds.step1GamepadVideo,
        collapsedVideoAssetId = SplitPaneEducationalTourVideoAssetIds.step1CollapsedVideo,
        collapsedGamepadVideoAssetId = SplitPaneEducationalTourVideoAssetIds.step1CollapsedGamepadVideo,
    },
    {
        videoAssetId = SplitPaneEducationalTourVideoAssetIds.step2Video,
        gamepadVideoAssetId = SplitPaneEducationalTourVideoAssetIds.step2GamepadVideo,
    },
    {
        isFinal = true,
        videoAssetId = SplitPaneEducationalTourVideoAssetIds.step3Video,
        gamepadVideoAssetId = SplitPaneEducationalTourVideoAssetIds.step3GamepadVideo,
    },
}