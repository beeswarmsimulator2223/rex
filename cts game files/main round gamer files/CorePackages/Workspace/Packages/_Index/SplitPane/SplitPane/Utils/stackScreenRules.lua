-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.stackScreenRules
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
require(Parent.Navigation)

local SharedFlags = require(Parent.SharedFlags)
local isSupportPaneScreen = require(script.Parent.isSupportPaneScreen)

require(script.Parent.Parent.Hooks.useSplitLayoutStatus)

local FFlagEnableSplitPaneStackFallbackFix = SharedFlags.FFlagEnableSplitPaneStackFallbackFix
local FFlagSplitPaneIneligibleStackFallback = SharedFlags.FFlagSplitPaneIneligibleStackFallback

return {
    isLiftableOverlayScreen = function(a1) -- Line: 19
        local options = a1.descriptor.options

        if options ~= nil and options.transparent and not options.overlayEnabled then
            return options.splitPaneEligibility == nil
        end

        return false
    end,
    getTopEligibleIndex = function(a1) -- Line: 27; types: a1: table
        local options

        for i = #a1, 1, -1 do
            options = a1[i].descriptor.options

            if options ~= nil and options.splitPaneEligibility ~= nil then
                return i
            end
        end

        return 0
    end,
    isScreenSkippedByStack = function(a1, a2)
        -- Line: 40
        -- upvalues: isSupportPaneScreen (val), FFlagEnableSplitPaneStackFallbackFix (val)
        -- upvalues: FFlagSplitPaneIneligibleStackFallback (val)
        if a2 ~= nil and not a2.isSplitLayoutEnabled and isSupportPaneScreen(a1) then
            if FFlagEnableSplitPaneStackFallbackFix and not a2.wasSplitPaneAvailable then
                return false
            end

            return not (FFlagSplitPaneIneligibleStackFallback and not a2.isSplitEnabled)
        end

        return false
    end,
}