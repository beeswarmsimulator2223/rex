-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.AttendanceChip
-- Decompile time: 17.93 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Players = game:GetService("Players")

require(VirtualEvents.Parent.GraphQLServer)

local Foundation = require(VirtualEvents.Parent.Foundation)
local React = require(VirtualEvents.Parent.React)
local EventSocialProof = require(VirtualEvents.Components.EventSocialProof)
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local formatNumberWithShortUnits = require(VirtualEvents.Common.formatNumberWithShortUnits)

require(VirtualEvents.Parent.VirtualEventsState)

local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), useLocalization (val), React (val), View (val), EventSocialProof (val), Players (val)
    -- upvalues: Text (val), formatNumberWithShortUnits (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        interested = "Feature.VirtualEvents.AttendanceBeforeEvent",
        attendingNow = "Feature.VirtualEvents.AttendanceDuringEvent",
    })
    local experienceDetails = a1.virtualEvent.experienceDetails
    local rsvpCounters = a1.virtualEvent.rsvpCounters
    local v3 = a1.eventStatus == "Ongoing"
    local useMemo = React.useMemo
    local v4 = {a1.virtualEvent}
    local v5 = useMemo(
        function() -- Line: 32; upvalues: a1 (val)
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
        v4
    )

    if v3 and experienceDetails and experienceDetails.playing == 0 then
        return nil
    end

    if not v3 and rsvpCounters and rsvpCounters.going == 0 then
        return nil
    end

    return React.createElement(
        View,
        {
            backgroundStyle = v1.Inverse.Surface.Surface_300,
            tag = {
                ["row gap-xsmall size-0-700 auto-x align-y-center align-x-center clip radius-circle"] = true,
            },
        },
        {
            Padding = React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 12)}
            ),
            EventSocialProof = React.createElement(
                EventSocialProof,
                {
                    userIds = v5,
                    desiredFirstUserId = if not Players.LocalPlayer then
                        nil
                    else
                        tostring(Players.LocalPlayer.UserId),
                }
            ),
            AttendanceCount = React.createElement(
                Text,
                {
                    tag = "auto-x size-0-full shrink text-caption-large text-truncate-end",
                    Text = ("%s %s"):format(formatNumberWithShortUnits(if not v3 then if not rsvpCounters then 0 else if not rsvpCounters.going then 0 else rsvpCounters.going else if not experienceDetails then 0 else if not experienceDetails.playing then 0 else experienceDetails.playing), if not v3 then v2.interested else v2.attendingNow),
                    textStyle = v1.Inverse.Content.Emphasis,
                    fontStyle = v1.Typography.TitleSmall,
                }
            ),
        }
    )
end