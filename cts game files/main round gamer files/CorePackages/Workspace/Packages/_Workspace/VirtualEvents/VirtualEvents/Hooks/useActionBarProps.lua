-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Hooks.useActionBarProps
-- Decompile time: 9.42 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local getEventCtaButtonState = require(VirtualEvents.Common.getEventCtaButtonState)

require(VirtualEvents.Parent.GraphQLServer)

local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization

require(VirtualEvents.Parent.VirtualEventsState)

local usePlayButtonState = (require(VirtualEvents.Parent.GamePlayButton)).usePlayButtonState
local RoactNetworking = require(VirtualEvents.Parent.RoactServiceTags).RoactNetworking
local useRoactService = (require(VirtualEvents.Parent.RobloxAppHooks)).useRoactService
local Images = UIBlox.App.ImageSet.Images
local ButtonType = UIBlox.App.Button.Enum.ButtonType

return function(a1, a2, a3, a4)
    -- Line: 65
    -- upvalues: useLocalization (val), useRoactService (val), RoactNetworking (val), usePlayButtonState (val)
    -- upvalues: getEventCtaButtonState (val), React (val), ButtonType (val), Images (val)
    -- types: a3: table
    local u6 = useLocalization({
        notifyMe = "Feature.VirtualEvents.NotifyMe",
        unfollowEvent = "Feature.VirtualEvents.UnfollowEvent",
        joinEvent = "Feature.VirtualEvents.JoinEvent",
        goHome = "Feature.VirtualEvents.GoHome",
    })
    local v1 = getEventCtaButtonState((usePlayButtonState(useRoactService(RoactNetworking), (tostring(a1.universeId)))))
    local isJoinEventDisabled = v1.isJoinEventDisabled
    local isRsvpDisabled = v1.isRsvpDisabled
    local v2 = {a1, a2, a3, a4, isRsvpDisabled, isJoinEventDisabled}
    local u31 = React.useMemo(
        function()
            -- Line: 85
            -- upvalues: a1 (val), a2 (val), ButtonType (upval), u6 (val), Images (upval), a3 (val), a4 (val)
            -- upvalues: isRsvpDisabled (val), isJoinEventDisabled (val)
            if a1.eventStatus ~= "cancelled" and a1.eventStatus ~= "moderated" then
                if a2 ~= "Upcoming" and a2 ~= "UpcomingImminent" then
                    if a2 ~= "Ongoing" and a2 ~= "ElapsedImminent" then
                        return nil
                    end

                    return {
                        props = {
                            buttonType = ButtonType.PrimaryContextual,
                            text = u6.joinEvent,
                            onActivated = a3.onJoinEvent,
                            buttonRef = a4,
                            isDisabled = isJoinEventDisabled,
                        },
                    }
                end

                if a1.userRsvpStatus == "going" then
                    return {
                        props = {
                            buttonType = ButtonType.Secondary,
                            text = u6.unfollowEvent,
                            icon = Images["icons/actions/favoriteOn"],
                            onActivated = a3.onRsvpChanged,
                            buttonRef = a4,
                            isDisabled = isRsvpDisabled,
                        },
                    }
                end

                return {
                    props = {
                        buttonType = ButtonType.PrimarySystem,
                        text = u6.notifyMe,
                        icon = Images["icons/actions/favoriteOff"],
                        onActivated = a3.onRsvpChanged,
                        buttonRef = a4,
                        isDisabled = isRsvpDisabled,
                    },
                }
            end

            return {
                props = {
                    buttonType = ButtonType.Secondary,
                    text = u6.goHome,
                    onActivated = a3.onClose,
                    buttonRef = a4,
                },
            }
        end,
        v2
    )
    local v3 = {a1, a2, a3}
    local u39 = React.useMemo(
        function() -- Line: 145; upvalues: a1 (val), a2 (val), Images (upval), a3 (val)
            if a1.eventStatus ~= "cancelled"
                and a1.eventStatus ~= "moderated"
                and a2 ~= "Elapsed" then
                return {
                    props = {
                        userInteractionEnabled = true,
                        anchorPoint = Vector2.new(0.5, 0.5),
                        position = UDim2.fromScale(0.5, 0.5),
                        icon = Images["icons/actions/share"],
                        onActivated = a3.onShare,
                    },
                }
            end

            return nil
        end,
        v3
    )

    return (React.useMemo(
        function() -- Line: 165; upvalues: u31 (val), u39 (val)
            return {button = u31, icons = {u39}}
        end,
        {u31, u39}
    ))
end