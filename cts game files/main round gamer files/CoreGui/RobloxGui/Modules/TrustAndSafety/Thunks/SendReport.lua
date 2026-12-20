-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Thunks.SendReport
-- Decompile time: 3.88 ms

game:GetService("Players")

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
require(RobloxGui.Modules.VoiceChat.ReportAbuseLogic)

local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local ShowToast = require(Parent.Actions.ShowToast)
local OpenReportSentDialog = require(Parent.Actions.OpenReportSentDialog)
local EndReportFlow = require(Parent.Actions.EndReportFlow)
local ReportManager = require(Parent.Utility.ReportManager)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 15
    -- upvalues: Constants (val), ReportManager (val), OpenReportSentDialog (val), ShowToast (val), EndReportFlow (val)
    return function(a1_2)
        -- Line: 16
        -- upvalues: a1 (val), Constants (upval), ReportManager (upval), a5 (val), a2 (val), a3 (val), a4 (val)
        -- upvalues: OpenReportSentDialog (upval), ShowToast (upval), a6 (val), a7 (val), EndReportFlow (upval)
        local v1 = a1_2:getState()

        if a1 == Constants.ReportType.Player then
            ReportManager.submitUserAbuseReport(
                {
                    reportCategory = a5,
                    abusingPlayer = a2,
                    reason = a3,
                    comment = a4,
                    beginningTimestamp = v1.report.beginningTimestamp,
                    sortedUserIds = v1.report.sortedUserIds,
                },
                function() -- Line: 26; upvalues: a1_2 (val), OpenReportSentDialog (upval), a1 (upval), a2 (upval)
                    a1_2:dispatch((OpenReportSentDialog(a1, a2)))
                end
            )
            return
        end

        if a1 == Constants.ReportType.Place then
            ReportManager.submitPlaceAbuseReport(
                {
                    placeId = game.PlaceId,
                    placeName = v1.placeInfo.name,
                    placeDescription = v1.placeInfo.description,
                    reason = a3,
                    comment = a4,
                },
                function() -- Line: 36; upvalues: a1_2 (val), ShowToast (upval), a6 (upval), a7 (upval)
                    a1_2:dispatch((ShowToast(a6, a7)))
                end
            )

            a1_2:dispatch((EndReportFlow()))
        end
    end
end