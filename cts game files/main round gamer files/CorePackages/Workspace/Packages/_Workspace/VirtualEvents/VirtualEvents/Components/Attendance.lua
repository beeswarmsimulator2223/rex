-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.Attendance
-- Decompile time: 4.49 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Players = game:GetService("Players")

require(VirtualEvents.Parent.GraphQLServer)

local React = require(VirtualEvents.Parent.React)
local AttendanceCount = require(VirtualEvents.Components.AttendanceCount)
local FacePile = require(VirtualEvents.Components.FacePile)

require(VirtualEvents.Parent.VirtualEventsState)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), AttendanceCount (val), FacePile (val), Players (val)
    -- types: a1: table
    local experienceDetails = a1.virtualEvent.experienceDetails
    local rsvpCounters = a1.virtualEvent.rsvpCounters
    local useMemo = React.useMemo
    local v1 = {a1.virtualEvent}
    local v2 = useMemo(
        function() -- Line: 20; upvalues: a1 (val)
            local v1 = {}

            if a1.virtualEvent.rsvps then
                for i, j in a1.virtualEvent.rsvps do
                    if j.rsvpStatus == "going" then
                        table.insert(v1, (tostring(j.userId)))
                    end
                end
            end

            return v1
        end,
        v1
    )

    if a1.eventStatus == "Ongoing" and experienceDetails and experienceDetails.playing == 0 then
        return nil
    end

    if a1.eventStatus ~= "Ongoing" and rsvpCounters and rsvpCounters.going == 0 then
        return nil
    end

    local createElement = React.createElement
    local v3 = {
        Layout = React.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8)}
        ),
    }
    local createElement_3 = React.createElement
    local v4 = {layoutOrder = 1, eventStatus = a1.eventStatus}
    v4.interested = if not rsvpCounters then
        0
    else
        if not rsvpCounters.going then 0 else rsvpCounters.going
    v4.attending = if not experienceDetails then
        0
    else
        if not experienceDetails.playing then 0 else experienceDetails.playing
    v3.AttendanceCount = createElement_3(AttendanceCount, v4)
    v3.FacePile = React.createElement(
        FacePile,
        {
            layoutOrder = 2,
            userIds = v2,
            desiredFirstUserId = if not Players.LocalPlayer then nil else tostring(Players.LocalPlayer.UserId),
        }
    )

    return createElement("Folder", nil, v3)
end