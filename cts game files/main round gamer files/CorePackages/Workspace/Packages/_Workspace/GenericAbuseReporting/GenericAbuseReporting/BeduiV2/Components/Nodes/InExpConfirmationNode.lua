-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.InExpConfirmationNode
-- Decompile time: 32.73 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local BlockingUtility = require(Parent.BlockingUtility)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local flaggedMutedError = require(Parent.RobloxAppLoggers).flaggedMutedError
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local View = Foundation.View
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local arTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation)
local Footer = require(GenericAbuseReporting.BeduiV2.Components.Footer)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local TextLink = require(GenericAbuseReporting.BeduiV2.Components.TextLink)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useInExpFocusNavigationRefs = require(GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useInExpFocusNavigationRefs)
local useInExpOpenLink = require(GenericAbuseReporting.BeduiV2.Hooks.useInExpOpenLink)
local userBlock = require(GenericAbuseReporting.BeduiV2.Api.userBlock)
local userMute = require(GenericAbuseReporting.BeduiV2.Api.userMute)
local voiceSpeakingSignals = require(GenericAbuseReporting.BeduiV2.Utils.Signals.voiceSpeakingSignals)
local blockUser = userBlock.blockUser
local isBlockedUser = userBlock.isBlockedUser
local isUserMuted = userMute.isUserMuted
local muteUser = userMute.muteUser
local TelemetryEventType = analyticsService.TelemetryEventType
local formatErrorDetailForAnalytics = analyticsService.formatErrorDetailForAnalytics
local useAbuseReportAnalytics = AbuseReportAnalyticsContext.useAbuseReportAnalytics
local useArTranslation = arTranslation.useArTranslation
local useLayoutSlots = LayoutSlots.useLayoutSlots
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)

local function computeInitialMuteState(a1) -- Line: 86; upvalues: isUserMuted (val)
    if a1 and a1.userId then
        local v1 = tonumber(a1.userId) or 0

        if v1 ~= 0 and not isUserMuted(v1) then
            return "Visible"
        end

        return "Hidden"
    end

    return "Hidden"
end

local function useBlockMuteActions(a1, a2, a3)
    -- Line: 97
    -- upvalues: useArTranslation (val), React (val), voiceSpeakingSignals (val), isUserMuted (val)
    -- upvalues: useAbuseReportAnalytics (val), useRoactService (val), RoactNetworking (val), isBlockedUser (val)
    -- upvalues: TelemetryEventType (val), FFlagAbuseReportImproveErrorEvents (val), formatErrorDetailForAnalytics (val)
    -- upvalues: Dash (val), LocalPlayer (val), muteUser (val), Players (val), BlockingUtility (val), blockUser (val)
    -- upvalues: flaggedMutedError (val), ButtonVariant (val)
    -- types: a3: function
    local translateIntoString = useArTranslation().translateIntoString
    local u10 = React.useContext(voiceSpeakingSignals.VoiceChatServiceManagerContext)
    local Hidden, Hidden_2 = React.useState("Hidden")
    local u19, u20 = React.useState(function() -- Line: 108; upvalues: a2 (val), isUserMuted (upval)
        if a2 and a2.userId then
            local v1 = tonumber(a2.userId) or 0

            if v1 ~= 0 and not isUserMuted(v1) then
                return "Visible"
            end

            return "Hidden"
        end

        return "Hidden"
    end)
    local v1, u25 = React.useState(false)
    local sendEvent = useAbuseReportAnalytics().sendEvent
    local u31 = useRoactService(RoactNetworking)
    local useEffect = React.useEffect
    local v2 = {if not a1 then nil else a1.userId, u31, sendEvent}

    useEffect(
        function()
            -- Line: 116
            -- upvalues: a1 (val), isBlockedUser (upval), u31 (val), Hidden_2 (val), u25 (val), sendEvent (val)
            -- upvalues: TelemetryEventType (upval), FFlagAbuseReportImproveErrorEvents (upval)
            -- upvalues: formatErrorDetailForAnalytics (upval), Dash (upval)
            if a1 and a1.userId then
                ((isBlockedUser(u31, a1.userId)):andThen(function(a1)
                    -- Line: 119
                    -- upvalues: Hidden_2 (upval), u25 (upval)
                    Hidden_2(if not a1.responseBody then "Visible" else "Hidden")
                    u25(true)
                end)):catch(function(a1)
                    -- Line: 124
                    -- upvalues: sendEvent (upval), TelemetryEventType (upval)
                    -- upvalues: FFlagAbuseReportImproveErrorEvents (upval), formatErrorDetailForAnalytics (upval)
                    -- upvalues: Dash (upval), u25 (upval)
                    sendEvent({
                        sub_event_type = TelemetryEventType.Error,
                        error_detail = if not FFlagAbuseReportImproveErrorEvents then
                            {
                                error_message = "isBlockedUser: " .. Dash.pretty(
                                    a1,
                                    {depth = 10}
                                ),
                            }
                        else
                            formatErrorDetailForAnalytics(
                                "isBlockedUser failed",
                                a1,
                                {includeResponseBody = true}
                            ),
                    })

                    u25(true)
                end)

                sendEvent({sub_event_type = TelemetryEventType.IsUserBlockAvailable})
            end
        end,
        v2
    )

    local u50 = React.useRef(false)
    local v3 = {u19, sendEvent}

    React.useEffect(
        function() -- Line: 151; upvalues: u19 (val), u50 (val), sendEvent (val), TelemetryEventType (upval)
            if u19 == "Visible" and not u50.current then
                u50.current = true
                sendEvent({sub_event_type = TelemetryEventType.IsUserMuteAvailable})
            end
        end,
        v3
    )

    v3 = {a2, sendEvent, a3, u10}
    local u71 = React.useCallback(
        function()
            -- Line: 158
            -- upvalues: a2 (val), LocalPlayer (upval), u20 (val), muteUser (upval), u10 (val), sendEvent (val)
            -- upvalues: TelemetryEventType (upval), a3 (val), FFlagAbuseReportImproveErrorEvents (upval)
            if a2 and a2.userId then
                local v1 = tonumber(a2.userId)

                if v1 and LocalPlayer then
                    u20("Loading")

                    if muteUser(v1, LocalPlayer, u10) then
                        sendEvent({sub_event_type = TelemetryEventType.DidMuteUser})
                        a3({didBlockUser = false, didMuteUser = true})

                        return
                    end

                    sendEvent({
                        sub_event_type = TelemetryEventType.Error,
                        error_detail = if not FFlagAbuseReportImproveErrorEvents then
                            {error_message = ("muteUser failed for userId: %*"):format(v1)}
                        else
                            {
                                error_message = "muteUser failed",
                                error_metadata = {target_user_id = tostring(v1)},
                            },
                    })

                    a3({didBlockUser = false, didMuteUser = false})
                end
            end
        end,
        v3
    )
    local v4 = {sendEvent}
    local u77 = React.useCallback(
        function(a1)
            -- Line: 191
            -- upvalues: sendEvent (val), TelemetryEventType (upval), Players (upval), BlockingUtility (upval)
            -- upvalues: FFlagAbuseReportImproveErrorEvents (upval)
            -- types: a1: number
            if a1 and a1 ~= 0 then
                local PlayerByUserId = Players:GetPlayerByUserId(a1)

                if PlayerByUserId and not BlockingUtility:AddPlayerToBlockList(PlayerByUserId) then
                    sendEvent({
                        sub_event_type = TelemetryEventType.Error,
                        error_detail = if not FFlagAbuseReportImproveErrorEvents then
                            {
                                error_message = ("AddPlayerToBlockList failed for userId: %*"):format(a1),
                            }
                        else
                            {
                                error_message = "AddPlayerToBlockList failed",
                                error_metadata = {target_user_id = tostring(a1)},
                            },
                    })
                end

                return
            end

            sendEvent({
                sub_event_type = TelemetryEventType.Error,
                error_detail = {error_message = "AddPlayerToBlockList invalid userId"},
            })
        end,
        v4
    )
    local v5 = {a1, a3, u77, u31, sendEvent}
    local u89 = React.useCallback(
        function()
            -- Line: 218
            -- upvalues: a1 (val), FFlagAbuseReportImproveErrorEvents (upval), Hidden_2 (val), blockUser (upval)
            -- upvalues: u31 (val), u77 (val), flaggedMutedError (upval), a3 (val), sendEvent (val)
            -- upvalues: TelemetryEventType (upval), formatErrorDetailForAnalytics (upval)
            if a1 and a1.userId then
                if not FFlagAbuseReportImproveErrorEvents then
                    Hidden_2("Loading")

                    ;((blockUser(u31, a1.userId)):andThen(function()
                        -- Line: 255
                        -- upvalues: sendEvent (upval), TelemetryEventType (upval), a1 (upval), u77 (upval), a3 (upval)
                        sendEvent({sub_event_type = TelemetryEventType.DidBlockUser})

                        local v1 = tonumber(a1.userId)

                        if v1 then
                            u77(v1)
                        end

                        a3({didBlockUser = true, didMuteUser = false})
                    end)):catch(function()
                        -- Line: 263
                        -- upvalues: Hidden_2 (upval), sendEvent (upval), TelemetryEventType (upval), a1 (upval)
                        Hidden_2("Error")

                        sendEvent({
                            sub_event_type = TelemetryEventType.Error,
                            error_detail = {
                                error_message = ("blockUser failed for userId: %*"):format(a1.userId),
                            },
                        })
                    end)

                    return
                end

                Hidden_2("Loading")

                ;(blockUser(u31, a1.userId)):andThen(
                    function()
                        -- Line: 225
                        -- upvalues: Hidden_2 (upval), a1 (upval), u77 (upval), flaggedMutedError (upval), a3 (upval)
                        Hidden_2("Hidden")

                        local u6 = tonumber(a1.userId)

                        if u6 then
                            local success, err = pcall(function() -- Line: 229; upvalues: u77 (upval), u6 (val)
                                u77(u6)
                                return nil
                            end)

                            if not success then
                                flaggedMutedError("AbuseReportInExpLocalBlockError", (tostring(err)))
                            end
                        end

                        a3({didBlockUser = true, didMuteUser = false})
                    end,
                    function(a1)
                        -- Line: 238
                        -- upvalues: Hidden_2 (upval), sendEvent (upval), TelemetryEventType (upval)
                        -- upvalues: formatErrorDetailForAnalytics (upval)
                        Hidden_2("Error")

                        sendEvent({
                            sub_event_type = TelemetryEventType.Error,
                            error_detail = formatErrorDetailForAnalytics(
                                "blockUser failed",
                                a1,
                                {includeResponseBody = true}
                            ),
                        })
                    end
                )

                sendEvent({sub_event_type = TelemetryEventType.DidBlockUser})
            end
        end,
        v5
    )
    local u92 = true

    if a1 ~= nil then
        u92 = v1
    end

    local v6 = {a1, a2, u89, u71, translateIntoString, Hidden, u19, u92}
    local v7 = {
        actions = React.useMemo(
            function()
                -- Line: 277
                -- upvalues: u92 (val), a1 (val), Hidden (val), translateIntoString (val), ButtonVariant (upval)
                -- upvalues: u89 (val), a2 (val), u19 (val), u71 (val)
                local v1 = {}

                if not u92 then
                    return v1
                end

                if a1 and Hidden ~= "Hidden" then
                    table.insert(
                        v1,
                        {
                            text = translateIntoString(a1.label),
                            variant = ButtonVariant.Alert,
                            onActivated = u89,
                            isLoading = Hidden == "Loading",
                        }
                    )
                end

                if a2 and u19 ~= "Hidden" then
                    table.insert(
                        v1,
                        {
                            text = translateIntoString(a2.label),
                            variant = ButtonVariant.Alert,
                            onActivated = u71,
                            isLoading = u19 == "Loading",
                        }
                    )
                end

                return v1
            end,
            v6
        ),
        blockState = Hidden,
        muteState = u19,
    }
    v6 = true

    if a1 == nil then
        v6 = a2 ~= nil
    end

    v7.hasActions = v6
    v7.hasLoadedActions = u92

    return v7
end

local function useDelayedTrue(a1) -- Line: 322; upvalues: React (val); types: a1: number
    local v1, u5 = React.useState(false)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 324; upvalues: a1 (val), u5 (val)
            local u3 = task.delay(
                a1,
                function() -- Line: 325; upvalues: u5 (upval)
                    u5(true)
                end
            )
            return function() -- Line: 328; upvalues: u3 (val)
                task.cancel(u3)
            end
        end,
        v2
    )

    return v1
end

return React.memo(function(a1)
    -- Line: 340
    -- upvalues: useArTranslation (val), useInExpOpenLink (val), useAbuseReportAnalytics (val)
    -- upvalues: useBlockMuteActions (val), useDelayedTrue (val), useLayoutSlots (val), React (val)
    -- upvalues: TelemetryEventType (val), useInExpFocusNavigationRefs (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: Dialog (val), DialogSize (val), View (val), TextWithTranslation (val), TextLink (val), Footer (val)
    -- upvalues: Orientation (val)
    -- types: a1: table
    local v1
    local translateIntoString = useArTranslation().translateIntoString
    local u5 = useInExpOpenLink()
    local sendEvent = useAbuseReportAnalytics().sendEvent
    local v2 = useBlockMuteActions(a1.blockToggle, a1.muteToggle, a1.onNext)
    local actions = v2.actions
    local blockState = v2.blockState
    local muteState = v2.muteState
    local hasActions = v2.hasActions
    local hasLoadedActions = v2.hasLoadedActions
    local v3 = useDelayedTrue(0.6)
    local isStoryMode = a1.isStoryMode

    if not isStoryMode then
        isStoryMode = v3

        if not isStoryMode then
            isStoryMode = not hasActions

            if not isStoryMode then
                isStoryMode = hasLoadedActions
            end
        end
    end

    local Layout = useLayoutSlots().Layout
    local useEffect = React.useEffect
    local v4 = {a1.helpline and a1.helpline.href, isStoryMode}

    useEffect(
        function() -- Line: 364; upvalues: sendEvent (val), isStoryMode (val), a1 (val), TelemetryEventType (upval)
            if sendEvent and isStoryMode and a1.helpline and a1.helpline.href then
                sendEvent({sub_event_type = TelemetryEventType.HelplineShown})
            end
        end,
        v4
    )

    local useCallback = React.useCallback
    v4 = {a1.helpline, u5}
    local v5 = useCallback(
        function() -- Line: 372; upvalues: a1 (val), u5 (val), sendEvent (val), TelemetryEventType (upval)
            if a1.helpline and a1.helpline.href then
                u5(a1.helpline.href)

                if sendEvent then
                    sendEvent({sub_event_type = TelemetryEventType.HelplineOpened})
                end
            end
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {a1.onNext}
    local v7 = useCallback_2(
        function() -- Line: 381; upvalues: a1 (val)
            a1.onNext({didBlockUser = false, didMuteUser = false})
        end,
        v6
    )
    v4 = useInExpFocusNavigationRefs(FocusNavigableSurfaceIdentifierEnum.CentralOverlay, v7)
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v8 = {
        Content = React.createElement(
            Layout,
            {}
        ),
    }

    if not isStoryMode then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local Root = Dialog.Root
        local v9 = {ref = v4, size = DialogSize.Small}
        v9.hasBackdrop = not a1.isStoryMode
        v9.disablePortal = not not a1.isStoryMode
        v9.onClose = v7
        local v10 = {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = translateIntoString(a1.title)}
            ),
        }
        local createElement_4 = React.createElement
        local Content = Dialog.Content
        local v11 = {}
        local createElement_5 = React.createElement
        local v12 = {
            Message = React.createElement(
                TextWithTranslation,
                {
                    tag = "size-full-0 auto-y text-body-medium",
                    layoutOrder = 2,
                    input = a1.message,
                }
            ),
        }
        local helpline_2 = a1.helpline
            and React.createElement(
                View,
                {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 3},
                {
                    Heading = React.createElement(
                        TextWithTranslation,
                        {
                            tag = "size-full-0 auto-y text-body-medium",
                            layoutOrder = 1,
                            input = a1.helpline.heading,
                        }
                    ),
                    Link = React.createElement(
                        TextLink,
                        {
                            tag = "auto-xy text-body-medium text-wrap text-align-x-left radius-small content-emphasis",
                            layoutOrder = 2,
                            text = translateIntoString(a1.helpline.buttonText),
                            onActivated = v5,
                        }
                    ),
                }
            )
        v12.Helpline = helpline_2
        v12.ErrorMessage = if blockState == "Error" then
            React.createElement(
                TextWithTranslation,
                {
                    tag = "size-full-0 auto-y text-body-medium content-system-alert",
                    layoutOrder = 4,
                    input = if blockState ~= "Error" then
                        if muteState ~= "Error" then
                            ""
                        else
                            if not a1.muteToggle then "" else a1.muteToggle.errorLabel
                    else
                        if not a1.blockToggle then
                            if muteState ~= "Error" then
                                ""
                            else
                                if not a1.muteToggle then "" else a1.muteToggle.errorLabel
                        else
                            a1.blockToggle.errorLabel,
                }
            )
        else
            if muteState ~= "Error" then
                nil
            else
                React.createElement(
                    TextWithTranslation,
                    {
                        tag = "size-full-0 auto-y text-body-medium content-system-alert",
                        layoutOrder = 4,
                        input = if blockState ~= "Error" then
                            if muteState ~= "Error" then
                                ""
                            else
                                if not a1.muteToggle then "" else a1.muteToggle.errorLabel
                        else
                            if not a1.blockToggle then
                                if muteState ~= "Error" then
                                    ""
                                else
                                    if not a1.muteToggle then "" else a1.muteToggle.errorLabel
                            else
                                a1.blockToggle.errorLabel,
                    }
                )
        local footerItems = a1.footerItems
            and React.createElement(
                Footer,
                {
                    additionalTag = "padding-top-medium",
                    layoutOrder = 5,
                    footerItems = a1.footerItems,
                }
            )
        v12.Footer = footerItems
        v11.DialogContentView = createElement_5(
            View,
            {tag = "col gap-small size-full-0 auto-y"},
            v12
        )
        v10.DialogContent = createElement_4(
            Content,
            {LayoutOrder = 2},
            v11
        )
        v10.DialogActions = React.createElement(
            Dialog.Actions,
            {LayoutOrder = 4, actions = actions, orientation = Orientation.Vertical}
        )
        v1 = createElement_2(Root, v9, v10)
    end

    v8.ConfirmationDialog = v1

    return createElement(Fragment, nil, v8)
end)