-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenTooltipAction
-- Decompile time: 8.29 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local Responsive = require(Parent.Responsive)
local GetInputModeStore = Responsive.GetInputModeStore
local OpenInfoPeekView = require(Parent.DiscoveryRouting).OpenInfoPeekView
local OpenCloseOnlyInteractiveAlert = require(Parent.DiscoveryRouting).OpenCloseOnlyInteractiveAlert
local SduiResponsiveHelpers = require(Parent.SduiCoreSystem).SduiResponsiveHelpers

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: SduiResponsiveHelpers (val), GetInputModeStore (val), Responsive (val), OpenInfoPeekView (val)
    -- upvalues: OpenCloseOnlyInteractiveAlert (val), CloseCentralOverlay (val)
    local dispatch = a3.dependencies.dispatch
    local v1 = SduiResponsiveHelpers.isPortraitOrientation()
    local v2 = GetInputModeStore(false).getLastInputType(false)
    local tooltipInfoText = a1 and a1.actionParams and a1.actionParams.tooltipInfoText or ""
    local tooltipTitle = a1 and a1.actionParams and a1.actionParams.tooltipTitle or ""

    if v2 == Responsive.Input.Touch and v1 then
        dispatch(OpenInfoPeekView(tooltipTitle, tooltipInfoText))
        return
    end

    dispatch(
        OpenCloseOnlyInteractiveAlert(
            tooltipTitle,
            tooltipInfoText,
            function() -- Line: 34; upvalues: dispatch (val), CloseCentralOverlay (upval)
                return dispatch(CloseCentralOverlay())
            end
        )
    )
end