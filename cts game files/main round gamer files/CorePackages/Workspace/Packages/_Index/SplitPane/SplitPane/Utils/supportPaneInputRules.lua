-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.supportPaneInputRules
-- Decompile time: 1.21 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local AppSplitView = require(Parent.AppSplitView)
local Responsive = require(Parent.Responsive)
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local SupportPaneMode = AppSplitView.Enums.SupportPaneMode

return {
    resolveOpenedMode = function(a1) -- Line: 15; upvalues: Responsive (val), SupportPaneMode (val)
        if a1 == Responsive.Input.Directional then
            return SupportPaneMode.Expanded
        end

        return SupportPaneMode.Normal
    end,
    resolveInputChangedMode = function(a1) -- Line: 23; upvalues: Responsive (val), SupportPaneMode (val), SplitPaneStore (val)
        if a1 == Responsive.Input.Directional then
            return SupportPaneMode.Expanded
        end

        return SplitPaneStore.getStore().getSupportPaneMode()
    end,
    expandSupportPaneIfCollapsed = function() -- Line: 32; upvalues: SplitPaneStore (val), SupportPaneMode (val), Responsive (val)
        local v1 = SplitPaneStore.getStore()

        if (v1.getSupportPaneModeIfActive(false)) == SupportPaneMode.Collapsed then
            v1.setTemporarySupportPaneMode(if (Responsive.GetInputModeStore(false).getPreferredInputType(false)) ~= Responsive.Input.Directional then SupportPaneMode.Normal else SupportPaneMode.Expanded)
        end
    end,
}