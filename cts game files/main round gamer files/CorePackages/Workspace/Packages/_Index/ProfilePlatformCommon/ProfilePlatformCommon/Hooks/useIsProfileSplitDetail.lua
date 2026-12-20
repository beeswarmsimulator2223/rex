-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfilePlatformCommon.ProfilePlatformCommon.Hooks.useIsProfileSplitDetail
-- Decompile time: 0.69 ms

local Parent = script:FindFirstAncestor("ProfilePlatformCommon").Parent
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local SplitPane = if not FFlagEnableSplitPane then nil else require(Parent.SplitPane)

return function() -- Line: 9; upvalues: FFlagEnableSplitPane (val), SplitPane (val), useSignalState (val)
    if not FFlagEnableSplitPane then
        return false
    end

    local v1 = useSignalState(SplitPane.SplitPaneStore.getStore().getSupportPaneModeIfActive)
    local v2 = false

    if v1 ~= nil then
        v2 = SplitPane.SplitPaneVariant.getProfileSplitPaneEligibility(v1) ~= nil
    end

    return v2
end