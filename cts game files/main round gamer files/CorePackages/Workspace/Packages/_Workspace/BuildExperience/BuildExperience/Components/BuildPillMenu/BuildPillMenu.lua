-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.BuildPillMenu
-- Decompile time: 4.49 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local BuildOverflowMenuButton = require(script.Parent.BuildOverflowMenuButton)
local StopPlaytestButton = require(script.Parent.StopPlaytestButton)
local GetBuildOverflowMenuStore = require(BuildExperience.Stores.GetBuildOverflowMenuStore)

require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)

local PublishStatus = require(BuildExperience.Chat.PublishStatus)
local leaveExperience = require(BuildExperience.utils.leaveExperience)
local FFlagBuildExperienceMenuImprovements = require(BuildExperience.Flags.FFlagBuildExperienceMenuImprovements)
local FFlagBuildExperienceInExperienceEntryTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceInExperienceEntryTelemetry)
local getInExperienceEventIds = require(BuildExperience.Telemetry.getInExperienceEventIds)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(a1)
    -- Line: 56
    -- upvalues: GetBuildOverflowMenuStore (val), PublishStatus (val), React (val), View (val)
    -- upvalues: FFlagBuildExperienceMenuImprovements (val), StopPlaytestButton (val)
    -- upvalues: FFlagBuildExperienceInExperienceEntryTelemetry (val), sendBuildExperienceEvent (val)
    -- upvalues: getInExperienceEventIds (val), leaveExperience (val), BuildOverflowMenuButton (val), IconName (val)
    -- types: a1: table
    local store = a1.store or GetBuildOverflowMenuStore()
    local v1 = PublishStatus.usePublishStatus(a1.target)

    return React.createElement(
        React.Fragment,
        nil,
        {
            Pill = React.createElement(
                View,
                {
                    tag = "row align-y-center gap-xsmall size-0-1100 auto-x padding-x-xsmall radius-circle clip bg-over-media-0",
                    Position = a1.position,
                    AnchorPoint = a1.anchorPoint,
                    LayoutOrder = a1.layoutOrder,
                    testId = a1.testId,
                },
                {
                    StopPlaytest = if not FFlagBuildExperienceMenuImprovements then
                        nil
                    else
                        React.createElement(
                            StopPlaytestButton,
                            {
                                layoutOrder = 0,
                                onActivated = function()
                                    -- Line: 103
                                    -- upvalues: FFlagBuildExperienceInExperienceEntryTelemetry (upval)
                                    -- upvalues: sendBuildExperienceEvent (upval), a1 (val)
                                    -- upvalues: getInExperienceEventIds (upval), leaveExperience (upval)
                                    if FFlagBuildExperienceInExperienceEntryTelemetry then
                                        local v1 = sendBuildExperienceEvent
                                        local v2 = {
                                            universeId = a1.target.universeId,
                                            placeId = a1.target.placeId,
                                        }
                                        local sessionId = a1.target.sessionId
                                            or getInExperienceEventIds().conversationId
                                        v2.conversationId = sessionId

                                        v1(
                                            "PLAYTEST_STOP_CLICK",
                                            v2,
                                            {context = "in_experience_pill"}
                                        )
                                    end

                                    leaveExperience()
                                end,
                            }
                        ),
                    Overflow = React.createElement(
                        BuildOverflowMenuButton,
                        {
                            layoutOrder = 3,
                            icon = IconName.ThreeDotsHorizontal,
                            store = store,
                            target = a1.target,
                            hasPublishedTurn = v1.hasPublishedTurn,
                            hasPublishedVersion = v1.hasPublishedVersion,
                            onAction = React.useCallback(
                                function(a1_2) -- Line: 61; upvalues: a1 (val)
                                    if a1_2.type == "openPage" then
                                        if not a1.onOpenPage then
                                            return
                                        end

                                        a1.onOpenPage(a1_2.page)

                                        return
                                    end

                                    if a1_2.type == "openInvitePicker" then
                                        if not a1.onOpenInvitePicker then
                                            return
                                        end

                                        a1.onOpenInvitePicker()

                                        return
                                    end

                                    if a1_2.type ~= "openInviteManagement" then
                                        if a1.onAction then
                                            a1.onAction(a1_2)
                                        end

                                        return
                                    end

                                    if not a1.onOpenPlaytestManagement then
                                        return
                                    end

                                    a1.onOpenPlaytestManagement()
                                end,
                                {
                                    a1.onAction,
                                    a1.onOpenPage,
                                    a1.onOpenInvitePicker,
                                    a1.onOpenPlaytestManagement,
                                }
                            ),
                            onOpenCreatorCreditPage = a1.onOpenCreatorCreditPage,
                        }
                    ),
                }
            ),
        }
    )
end