-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Thunks.OpenDynamicAbuseReport
-- Decompile time: 1.21 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
require(GenericAbuseReporting.Enums.AbuseVector)

return function(a1) -- Line: 41; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2) -- Line: 42; upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val)
        a1_2:dispatch((SetCentralOverlay(CentralOverlayType.DynamicAbuseReport, a1)))
    end
end