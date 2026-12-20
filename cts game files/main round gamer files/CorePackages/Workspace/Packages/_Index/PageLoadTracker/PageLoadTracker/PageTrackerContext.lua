-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker.PageTrackerContext
-- Decompile time: 0.47 ms

local Parent = (script:FindFirstAncestor("PageLoadTracker")).Parent
local React = require(Parent.React)

require(script.Parent.createPageTracker)

return React.createContext(nil)