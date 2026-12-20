-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppEvents.RobloxAppEvents
-- Decompile time: 0.34 ms

local Parent = script.Parent
local Signal = require(Parent.AppCommonLib).Signal

return {ReloadPage = Signal.new(), ReportMutedError = Signal.new()}