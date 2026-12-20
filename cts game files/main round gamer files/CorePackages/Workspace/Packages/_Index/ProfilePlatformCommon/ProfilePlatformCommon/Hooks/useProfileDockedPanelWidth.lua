-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfilePlatformCommon.ProfilePlatformCommon.Hooks.useProfileDockedPanelWidth
-- Decompile time: 1.31 ms

local Parent = script:FindFirstAncestor("ProfilePlatformCommon").Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local useSignalState = require(Parent.SignalsReact).useSignalState
local useProfileCardWidth = require(script.Parent.useProfileCardWidth)
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local SplitPane = if not FFlagEnableSplitPane then nil else require(Parent.SplitPane)

return function(a1)
    -- Line: 15
    -- upvalues: useSelector (val), FFlagEnableSplitPane (val), SplitPane (val), useSignalState (val)
    -- upvalues: useProfileCardWidth (val), FormFactor (val)
    -- types: a1: boolean?
    local v1 = useSelector(function(a1) -- Line: 16
        return a1.FormFactor
    end)
    local v2 = false

    if FFlagEnableSplitPane then
        local v3 = useSignalState(SplitPane.SplitPaneStore.getStore().getSupportPaneModeIfActive)
        local v4 = false

        if v3 ~= nil then
            v4 = SplitPane.SplitPaneVariant.getProfileSplitPaneEligibility(v3) ~= nil
        end

        v2 = v4
    end

    local v5 = useProfileCardWidth()

    if a1 and v1 == FormFactor.WIDE and not v2 then
        return v5
    end

    return nil
end