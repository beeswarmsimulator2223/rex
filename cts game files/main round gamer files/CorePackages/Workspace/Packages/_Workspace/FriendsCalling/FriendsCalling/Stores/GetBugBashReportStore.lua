-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Stores.GetBugBashReportStore
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("FriendsCalling")).Parent
local Signals = require(Parent.Signals)
local createBugBashReportStore = require(script.createBugBashReportStore)

return Signals.createComputed(function() -- Line: 9; upvalues: createBugBashReportStore (val)
    return createBugBashReportStore()
end)