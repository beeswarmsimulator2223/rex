-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Hooks.useCTAProps
-- Decompile time: 4.09 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)

local React = require(VirtualEvents.Parent.React)
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization

require(VirtualEvents.Parent.VirtualEventsState)

return function(a1, a2, a3, a4)
    -- Line: 33
    -- upvalues: useLocalization (val), React (val)
    -- types: a3: boolean, a4: table
    local u6 = useLocalization({
        notifyMe = "Feature.VirtualEvents.NotifyMe",
        unfollowEvent = "Feature.VirtualEvents.UnfollowEvent",
        join = "Feature.VirtualEvents.Join",
        goHome = "Feature.VirtualEvents.GoHome",
    })
    local v1 = {a1, a2, a4}
    local u14 = React.useMemo(
        function() -- Line: 46; upvalues: a1 (val), a2 (val), u6 (val), a4 (val), a3 (val)
            if a1.eventStatus ~= "cancelled" and a1.eventStatus ~= "moderated" then
                if a2 ~= "Upcoming" and a2 ~= "UpcomingImminent" then
                    if a2 ~= "Ongoing" and a2 ~= "ElapsedImminent" then
                        return nil
                    end

                    return {variant = "Emphasis", text = u6.join, onActivated = a4.onJoinEvent}
                end

                if a1.userRsvpStatus == "going" then
                    return {
                        variant = "Standard",
                        text = u6.unfollowEvent,
                        onActivated = a4.onRsvpChanged,
                    }
                end

                return {
                    text = u6.notifyMe,
                    variant = if not a3 then "Standard" else "Emphasis",
                    onActivated = a4.onRsvpChanged,
                }
            end

            return {variant = "Standard", text = u6.goHome, onActivated = a4.onClose}
        end,
        v1
    )
    local v2 = {a1, a2, a4}
    local u22 = React.useMemo(
        function() -- Line: 84; upvalues: a1 (val), a2 (val), a4 (val)
            if a1.eventStatus ~= "cancelled"
                and a1.eventStatus ~= "moderated"
                and a2 ~= "Elapsed" then
                return {
                    icon = "icons/actions/shareArrowOff",
                    variant = "Standard",
                    onActivated = a4.onShare,
                }
            end

            return nil
        end,
        v2
    )

    return (React.useMemo(
        function() -- Line: 101; upvalues: u14 (val), u22 (val)
            return {button = u14, icon = u22}
        end,
        {u14, u22}
    ))
end