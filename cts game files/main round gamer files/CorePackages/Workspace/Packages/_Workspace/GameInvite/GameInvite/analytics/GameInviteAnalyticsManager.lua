-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.analytics.GameInviteAnalyticsManager
-- Decompile time: 2.27 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GameInvite = script:FindFirstAncestor("GameInvite")
local GameInviteAnalytics = require(GameInvite.analytics.GameInviteAnalytics)
local Parent = GameInvite.Parent
local EventStream = (require(Parent.Analytics)).AnalyticsReporters.EventStream
local Diag = (require(Parent.Analytics)).AnalyticsReporters.Diag

return (((GameInviteAnalytics.new()):withEventStream((EventStream.new(RbxAnalyticsService)))):withDiag((Diag.new(RbxAnalyticsService))))