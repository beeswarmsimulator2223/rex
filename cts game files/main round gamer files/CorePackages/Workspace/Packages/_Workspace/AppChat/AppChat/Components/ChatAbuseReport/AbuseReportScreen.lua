-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatAbuseReport.AbuseReportScreen
-- Decompile time: 4.06 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Frame = require(AppChat.Components.Common.Frame)
local ChatAbuseReport = require(script.Parent.ChatAbuseReport)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

return function(a1)
    -- Line: 15
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), Frame (val)
    -- upvalues: ChatAbuseReport (val), AppFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    local navigation = a1.navigation
    return React.createElement(
        AppFocusRoot,
        {
            isIsolated = true,
            isAutoFocusRoot = true,
            isFocusable = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            customEventHandlers = React.useMemo(
                function()
                    -- Line: 20
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), navigation (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 23; upvalues: navigation (upval)
                            navigation.pop()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                {navigation}
            ),
        },
        {
            (React.createElement(
                Frame,
                {
                    horizontalAlignment = Enum.HorizontalAlignment.Center,
                    verticalAlignment = Enum.VerticalAlignment.Center,
                    Size = UDim2.new(1, 0, 1, 0),
                },
                {
                    constraint = React.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(800, 450)}
                    ),
                    padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 12),
                            PaddingBottom = UDim.new(0, 12),
                            PaddingLeft = UDim.new(0, 12),
                            PaddingRight = UDim.new(0, 12),
                        }
                    ),
                    abuseReportFlow = React.createElement(
                        ChatAbuseReport,
                        {
                            conversationId = navigation.getParam("conversationId", nil),
                            participantId = navigation.getParam("participantId", nil),
                            onAbandon = navigation.pop,
                            onComplete = navigation.pop,
                        }
                    ),
                }
            )),
        }
    )
end