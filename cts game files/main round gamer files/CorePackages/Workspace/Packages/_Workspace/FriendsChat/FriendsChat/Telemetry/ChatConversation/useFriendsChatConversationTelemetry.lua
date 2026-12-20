-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatConversation.useFriendsChatConversationTelemetry
-- Decompile time: 2.99 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local ChatConversationTelemetryEvents = require(Parent.AppChat.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(Parent.AppChat.ChatConversationTelemetryLayer)
local ConversationExitType = require(Parent.AppChat.ConversationExitType)
local useTelemetry = require(Parent.AppChat.useTelemetry)
local FFlagFriendsChatScreenExitLoadedMessageCount = require(FriendsChat.Flags.FFlagFriendsChatScreenExitLoadedMessageCount)

return function(a1)
    -- Line: 37
    -- upvalues: useTelemetry (val), ChatConversationTelemetryLayer (val), React (val)
    -- upvalues: ChatConversationTelemetryEvents (val), ConversationExitType (val)
    -- upvalues: FFlagFriendsChatScreenExitLoadedMessageCount (val)
    -- types: a1: table
    local emit = useTelemetry(ChatConversationTelemetryLayer.Context).emit
    local u9 = React.useRef(emit)
    u9.current = emit
    local u13 = React.useRef(a1.getLoadedMessageCount)
    u13.current = a1.getLoadedMessageCount
    local v1 = {a1.conversationId}

    React.useEffect(
        function() -- Line: 54; upvalues: u9 (val), ChatConversationTelemetryEvents (upval), u13 (val)
            u9.current(
                ChatConversationTelemetryEvents.ScreenRendered,
                {loadedMessageCount = u13.current()}
            )
        end,
        v1
    )

    React.useEffect(
        function()
            -- Line: 64
            -- upvalues: u9 (val), ChatConversationTelemetryEvents (upval), ConversationExitType (upval)
            -- upvalues: FFlagFriendsChatScreenExitLoadedMessageCount (upval), u13 (val)
            return function()
                -- Line: 65
                -- upvalues: u9 (upval), ChatConversationTelemetryEvents (upval), ConversationExitType (upval)
                -- upvalues: FFlagFriendsChatScreenExitLoadedMessageCount (upval), u13 (upval)
                u9.current(
                    ChatConversationTelemetryEvents.ScreenExit,
                    {
                        conversationExitType = ConversationExitType.Default,
                        loadedMessageCount = if not FFlagFriendsChatScreenExitLoadedMessageCount then nil else u13.current(),
                    }
                )
            end
        end,
        {}
    )

    return {
        fireInfoButtonClicked = React.useCallback(
            function() -- Line: 78; upvalues: u9 (val), ChatConversationTelemetryEvents (upval)
                u9.current(
                    ChatConversationTelemetryEvents.ConversationInfoBtnClicked,
                    {}
                )
            end,
            {}
        ),
    }
end