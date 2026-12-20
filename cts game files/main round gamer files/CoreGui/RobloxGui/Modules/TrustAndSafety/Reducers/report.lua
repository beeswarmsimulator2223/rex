-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Reducers.report
-- Decompile time: 6.54 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local OpenReportMenu = require(Parent.Actions.OpenReportMenu)
local CloseReportMenu = require(Parent.Actions.CloseReportMenu)

require(Parent.Actions.OpenReportDialog)
require(Parent.Actions.OpenCategoryMenu)

local SelectReportCategory = require(Parent.Actions.SelectReportCategory)
local OpenReportSentDialog = require(Parent.Actions.OpenReportSentDialog)

require(Parent.Actions.CloseReportSentDialog)

local SelectReportListing = require(Parent.Actions.SelectReportListing)
local SetVoiceReportingFlow = require(Parent.Actions.SetVoiceReportingFlow)
local BeginReportFlow = require(Parent.Actions.BeginReportFlow)
local EndReportFlow = require(Parent.Actions.EndReportFlow)
local NavigateBack = require(Parent.Actions.NavigateBack)
local Constants = require(Parent.Resources.Constants)
local createReducer = Rodux.createReducer
local v1 = {
    voiceReportingFlowEnabled = true,
    beginningTimestamp = 0,
    currentPage = Constants.Page.None,
    history = {},
    reportType = Constants.ReportType.Any,
    beginningReportType = Constants.ReportType.Any,
    reportCategory = Constants.Category.None,
    sortedUserIds = {},
}
local v2 = {}

v2[EndReportFlow.name] = function(a1, a2) -- Line: 34; upvalues: Cryo (val), Constants (val)
    return Cryo.Dictionary.join(
        a1,
        {
            history = {},
            currentPage = Constants.Page.None,
            targetPlayer = Cryo.None,
            reportType = Constants.ReportType.Any,
        }
    )
end

v2[BeginReportFlow.name] = function(a1, a2) -- Line: 42; upvalues: Constants (val), Cryo (val)
    local v1
    local v2 = {
        reportCategory = Constants.Category.None,
        beginningTimestamp = workspace:GetServerTimeNow(),
        sortedUserIds = {},
        history = {Constants.Page.None},
    }

    if a2.reportType == Constants.ReportType.Place then
        return Cryo.Dictionary.join(
            a1,
            v2,
            {
                reportType = a2.reportType,
                beginningReportType = a2.reportType,
                currentPage = Constants.Page.ReportForm,
                targetPlayer = Cryo.None,
            }
        )
    end

    if a2.reportType == Constants.ReportType.Player then
        local join_2 = Cryo.Dictionary.join
        v1 = {
            reportType = a2.reportType,
            beginningReportType = a2.reportType,
            targetPlayer = a2.targetPlayer,
        }
        local Category = if not a1.voiceReportingFlowEnabled then
            Constants.Page.ReportForm
        else
            Constants.Page.Category
        v1.currentPage = Category

        return join_2(a1, v2, v1)
    end

    local join_3 = Cryo.Dictionary.join
    v1 = {
        reportType = Constants.ReportType.Any,
        beginningReportType = Constants.ReportType.Any,
        targetPlayer = Cryo.None,
    }
    local Category_2 = if not a1.voiceReportingFlowEnabled then
        Constants.Page.Listing
    else
        Constants.Page.Category
    v1.currentPage = Category_2

    return join_3(a1, v2, v1)
end

v2[NavigateBack.name] = function(a1, a2) -- Line: 76; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {
            history = Cryo.List.removeIndex(a1.history, #a1.history),
            currentPage = a1.history[#a1.history] or a1.currentPage,
        }
    )
end

v2[SelectReportCategory.name] = function(a1, a2) -- Line: 85; upvalues: Constants (val), Cryo (val)
    local v1 = a2.reportCategory == Constants.Category.Experience
    local v2 = a1.beginningReportType == Constants.ReportType.Player
    local Listing = Constants.Page.Listing
    local reportType = a1.reportType

    if v1 or v2 then
        Listing = Constants.Page.ReportForm

        if v1 then
            reportType = Constants.ReportType.Place
        end
    end

    return Cryo.Dictionary.join(
        a1,
        {
            history = Cryo.List.join(
                a1.history,
                {a1.currentPage}
            ),
            currentPage = Listing,
            reportType = reportType,
            reportCategory = a2.reportCategory,
        }
    )
end

v2[SelectReportListing.name] = function(a1, a2) -- Line: 109; upvalues: Cryo (val), Constants (val)
    local v1 = Cryo.List.join(
        a1.history,
        {a1.currentPage}
    )
    local join_2 = Cryo.Dictionary.join
    local v2 = {
        sortedUserIds = Cryo.List.join(
            a2.sortedUserIds or {},
            {}
        ),
        history = v1,
        currentPage = Constants.Page.ReportForm,
        reportType = a2.reportType,
    }
    local targetPlayer = a2.targetPlayer or Cryo.None
    v2.targetPlayer = targetPlayer

    return join_2(a1, v2)
end

v2[OpenReportMenu.name] = function(a1, a2) -- Line: 120; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {isReportMenuOpen = true}
    )
end

v2[CloseReportMenu.name] = function(a1, a2) -- Line: 125; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {isReportMenuOpen = false}
    )
end

v2[OpenReportSentDialog.name] = function(a1, a2) -- Line: 130; upvalues: Cryo (val), Constants (val)
    local join = Cryo.Dictionary.join
    local v1 = {currentPage = Constants.Page.ReportSent, reportType = a2.reportType}
    local targetPlayer = a2.targetPlayer or Cryo.None
    v1.targetPlayer = targetPlayer

    return join(a1, v1)
end

v2[SetVoiceReportingFlow.name] = function(a1, a2) -- Line: 137; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {voiceReportingFlowEnabled = a2.enable}
    )
end

return createReducer(v1, v2)