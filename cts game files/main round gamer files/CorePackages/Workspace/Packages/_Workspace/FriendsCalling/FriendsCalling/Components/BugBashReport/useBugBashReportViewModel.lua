-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.BugBashReport.useBugBashReportViewModel
-- Decompile time: 8.19 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagFriendsCallingBugBashReportInChat = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReportInChat)
local GetBugBashReportStore = if not FFlagFriendsCallingBugBashReportInChat then
    nil
else
    require(FriendsCalling.Stores.GetBugBashReportStore)
local GetRecentCallsStore = require(FriendsCalling.Stores.GetRecentCallsStore)
local Logger = require(FriendsCalling.Logger)
local getBugBashParticipants = require(FriendsCalling.Utils.getBugBashParticipants)
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)
local submitBugBashReport = require(FriendsCalling.Utils.submitBugBashReport)

require(script.Parent.BugBashReportView)

local useSignalState = SignalsReact.useSignalState
local u53 = {caller = "Caller", callee = "Callee"}

return function(a1)
    -- Line: 37
    -- upvalues: useSignalState (val), GetRecentCallsStore (val), React (val)
    -- upvalues: FFlagFriendsCallingBugBashReportInChat (val), GetBugBashReportStore (val), getLocalUserId (val)
    -- upvalues: getBugBashParticipants (val), u53 (val), Players (val), submitBugBashReport (val), Logger (val)
    -- types: a1: table
    local v1
    local v2 = useSignalState(GetRecentCallsStore(false).getRecentCalls)
    local v3, u162 = React.useState(false)
    local u165 = if not FFlagFriendsCallingBugBashReportInChat then
        nil
    else
        if not GetBugBashReportStore then nil else GetBugBashReportStore(false)
    local v4 = if not FFlagFriendsCallingBugBashReportInChat then
        false
    else
        if not u165 then false else useSignalState(u165.getIsOpen)
    local u171, u174 = React.useState("")
    local u176, u150 = React.useState({})
    local v5, u183 = React.useState(nil)
    local v6, u189 = React.useState(nil)
    local u191 = getLocalUserId()
    local u193 = {}

    for i, j in v2 do
        if j.localUserId == u191 then
            table.insert(u193, j)
        end
    end

    local u195 = getBugBashParticipants(u193, u191)
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for k, n in u195, v8, v9 do
        local userId = n.userId
        v1 = u53[n.role]

        if n.status ~= "" then
            v1 = ("%* · %*"):format(v1, n.status)
        end

        table.insert(
            v7,
            {
                userId = userId,
                label = n.name,
                hint = ("%* · %*"):format(v1, n.callId),
                isChecked = u176[userId] == true,
                onToggled = function() -- Line: 75; upvalues: u150 (val), userId (val)
                    u150(function(a1) -- Line: 76; upvalues: userId (upval)
                        local v1 = table.clone(a1)

                        if a1[userId] then
                            v1[userId] = nil
                            return v1
                        end

                        v1[userId] = true

                        return v1
                    end)
                end,
            }
        )
    end

    local v10 = React.useCallback(
        function() -- Line: 89; upvalues: u183 (val), u189 (val), u162 (val)
            u183(nil)
            u189(nil)
            u162(true)
        end,
        {}
    )
    local v11 = {u165}
    v8 = React.useCallback(
        function()
            -- Line: 95
            -- upvalues: FFlagFriendsCallingBugBashReportInChat (upval), u165 (val), u183 (val), u189 (val), u162 (val)
            if FFlagFriendsCallingBugBashReportInChat and u165 then
                u183(nil)
                u189(nil)
                u165.close()

                return
            end

            u162(false)
        end,
        v11
    )

    return {
        displayOrder = a1.displayOrder,
        isAutoFocusRoot = a1.isInExperience,
        isOpen = if not FFlagFriendsCallingBugBashReportInChat then v3 else v4,
        onOpen = v10,
        onClose = v8,
        description = u171,
        onDescriptionChanged = u174,
        recentCallCount = #u193,
        participants = v7,
        onSubmit = function()
            -- Line: 106
            -- upvalues: u195 (val), u176 (val), Players (upval), a1 (val), submitBugBashReport (upval), u171 (val)
            -- upvalues: u191 (val), u193 (val), Logger (upval), u183 (val), u189 (val), u174 (val), u150 (val)
            local v1 = {}

            for i, j in u195 do
                if u176[j.userId] then
                    table.insert(v1, j.userId)
                end
            end

            local LocalPlayer = Players.LocalPlayer
            local logReporterService = a1.logReporterService or game:GetService("LogReporterService")
            local v2 = {
                description = u171,
                userId = u191,
                username = if not LocalPlayer then nil else LocalPlayer.Name,
                isInExperience = a1.isInExperience,
                recentCalls = u193,
                reportedUserIds = v1,
            }
            local success, err = pcall(submitBugBashReport, logReporterService, v2)

            if not success then
                Logger:warning("{} - bug bash report failed: {}", script.Name, (tostring(err)))
                u189("Couldn't send the report. Try again.")

                return
            end

            Logger:info("{} - submitted bug bash report {}: {}", script.Name, err.reportId, err.logUrl)
            u183(err.reportId)
            u189(nil)
            u174("")
            u150({})
        end,
        submittedReportId = v5,
        errorText = v6,
    }
end