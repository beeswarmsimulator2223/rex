-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ScheduledSquadsListButton
-- Decompile time: 3.74 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)
local DomLocators = require(AppChat.Utils.DomLocators)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local ScheduledSquadActionEnum = require(Parent.Squads.Enums).ScheduledSquadActionEnum
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local IconButton = Foundation.IconButton
local ScheduledSquadsListSheet = (require(Parent.Squads.Components)).ScheduledSquadsListSheet

return function(a1)
    -- Line: 32
    -- upvalues: useCurrentSquadId (val), React (val), SquadExternalContractContext (val), EventNames (val)
    -- upvalues: ScheduledSquadActionEnum (val), IconButton (val), Foundation (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), DomLocators (val), ScheduledSquadsListSheet (val)
    -- types: a1: table
    local u2 = useCurrentSquadId()
    local u6 = React.useContext(SquadExternalContractContext)
    local v1, u11 = React.useState(false)

    return React.createElement(
        React.Fragment,
        nil,
        {
            ScheduledSquadsListButton = React.createElement(
                IconButton,
                {
                    icon = Foundation.Enums.IconName.Calendar,
                    LayoutOrder = a1.layoutOrder,
                    onActivated = React.useCallback(
                        function()
                            -- Line: 38
                            -- upvalues: u6 (val), EventNames (upval), ScheduledSquadActionEnum (upval), a1 (val)
                            -- upvalues: u2 (val), u11 (val)
                            u6.fireSquadAnalytics(
                                EventNames.ScheduledSquadAction,
                                {
                                    actionType = ScheduledSquadActionEnum.ViewSubscribedScheduledSquadsList,
                                    source = a1.source,
                                    squadId = u2,
                                    squadLocation = u6.squadLocation,
                                }
                            )

                            u11(true)
                        end,
                        {u2, u11, u6.fireSquadAnalytics, u6.squadLocation}
                    ),
                    testId = if not FFlagDebugAppChatEnableDomLocators then
                        nil
                    else
                        DomLocators.chatLandingTopBarIconButton("scheduledSquads"),
                }
            ),
            ScheduledSquadsListSheet = React.createElement(
                ScheduledSquadsListSheet,
                {
                    isOpen = v1,
                    onClose = React.useCallback(
                        function() -- Line: 54; upvalues: u11 (val)
                            u11(false)
                        end,
                        {u11}
                    ),
                }
            ),
        }
    )
end