-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.AlertActions.AlertConstants
-- Decompile time: 0.91 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Icon = require(Parent.BuilderIcons).Icon
local AlertSeverity = require(Foundation.Enums.AlertSeverity)

require(Foundation.Enums.ButtonVariant)

local v1 = {}
v1[AlertSeverity.Info] = Icon.CircleI
v1[AlertSeverity.Warning] = Icon.TriangleExclamation
v1[AlertSeverity.Success] = Icon.CircleCheck
v1[AlertSeverity.Error] = Icon.CircleX

return {MAX_ACTION_COUNT = 3, SEVERITY_TO_ICON = v1}