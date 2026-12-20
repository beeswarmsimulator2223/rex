-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Thunks.SendReport
-- Decompile time: 1.72 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Parent_2 = script.Parent.Parent
local OpenReportSentDialog = require(Parent_2.Actions.OpenReportSentDialog)

return function(a1, a2, a3) -- Line: 7; upvalues: Players (val), OpenReportSentDialog (val), RunService (val)
    return function(a1_2)
        -- Line: 8
        -- upvalues: a3 (val), Players (upval), a1 (val), a2 (val), OpenReportSentDialog (upval), RunService (upval)
        if a3 ~= nil then
            local PlayerByUserId = Players:GetPlayerByUserId(a3)

            if not PlayerByUserId then
                return
            end

            coroutine.wrap(function()
                -- Line: 12
                -- upvalues: Players (upval), PlayerByUserId (val), a1 (upval), a2 (upval), a1_2 (val)
                -- upvalues: OpenReportSentDialog (upval)
                Players:ReportAbuse(PlayerByUserId, a1, a2)
                a1_2:dispatch((OpenReportSentDialog()))
            end)()

            return
        end

        local v1 = a1_2:getState()
        local name = v1.gameInfo.name
        local description = v1.gameInfo.description

        if name ~= "" then
            local u27 = string.format("User Report: \n    %s \nPlace Title: \n    %s \nPlaceId: \n    %s \nPlace Description: \n    %s \n", a2, name, tostring(game.PlaceId), description)
            coroutine.wrap(function()
                -- Line: 31
                -- upvalues: RunService (upval), Players (upval), a1 (upval), u27 (val), a1_2 (val)
                -- upvalues: OpenReportSentDialog (upval)
                if not RunService:IsStudio() then
                    Players:ReportAbuse(nil, a1, u27)
                end

                a1_2:dispatch((OpenReportSentDialog()))
            end)()
        end
    end
end