-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer.report
-- Decompile time: 2.15 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Rodux = InGameMenuDependencies.Rodux
local Cryo = InGameMenuDependencies.Cryo
local Parent = script.Parent.Parent
local OpenReportDialog = require(Parent.Actions.OpenReportDialog)
local CloseReportDialog = require(Parent.Actions.CloseReportDialog)
local OpenReportSentDialog = require(Parent.Actions.OpenReportSentDialog)
local CloseReportSentDialog = require(Parent.Actions.CloseReportSentDialog)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local createReducer = Rodux.createReducer
local v1 = {}

v1[OpenReportDialog.name] = function(a1, a2) -- Line: 21
    return {
        dialogOpen = true,
        reportSentOpen = a1.reportSentOpen,
        userId = a2.userId,
        userName = a2.userName,
    }
end

v1[SetCurrentPage.name] = function(a1, a2) -- Line: 31; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {dialogOpen = false}
    )
end

v1[CloseReportDialog.name] = function(a1, a2) -- Line: 36; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {dialogOpen = false}
    )
end

v1[OpenReportSentDialog.name] = function(a1, a2) -- Line: 41; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {reportSentOpen = true}
    )
end

v1[CloseReportSentDialog.name] = function(a1, a2) -- Line: 46; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {reportSentOpen = false}
    )
end

return createReducer(
    {dialogOpen = false, reportSentOpen = false},
    v1
)