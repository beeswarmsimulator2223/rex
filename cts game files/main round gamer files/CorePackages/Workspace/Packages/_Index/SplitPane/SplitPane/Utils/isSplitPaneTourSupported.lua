-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.isSplitPaneTourSupported
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local SharedFlags = require(Parent.SharedFlags)
local SplitPaneVariant = require(script.Parent.SplitPaneVariant)
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local FFlagEnableSplitPaneAvatarOverlay = SharedFlags.FFlagEnableSplitPaneAvatarOverlay
local FFlagSplitPaneEducationalTour = SharedFlags.FFlagSplitPaneEducationalTour

return function()
    -- Line: 16
    -- upvalues: FFlagEnableSplitPane (val), FFlagEnableSplitPaneAvatarOverlay (val)
    -- upvalues: FFlagSplitPaneEducationalTour (val), SplitPaneVariant (val)
    return FFlagEnableSplitPane
        and FFlagEnableSplitPaneAvatarOverlay
            and FFlagSplitPaneEducationalTour and SplitPaneVariant.isEducationModalEnabled()
end