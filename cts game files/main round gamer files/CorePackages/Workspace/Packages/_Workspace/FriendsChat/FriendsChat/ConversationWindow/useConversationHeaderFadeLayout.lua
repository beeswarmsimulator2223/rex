-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useConversationHeaderFadeLayout
-- Decompile time: 5.16 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local React = require(Parent.React)
local ConversationHeaderFadeLayout = require(script.Parent.ConversationHeaderFadeLayout)
local getMessageFadeSequence = require(script.Parent.getMessageFadeSequence)

return function(a1)
    -- Line: 40
    -- upvalues: React (val), ConversationHeaderFadeLayout (val), getMessageFadeSequence (val)
    -- types: a1: table
    local transparencyValue = a1.transparencyValue
    local conversationId = a1.conversationId
    local u6, u7 = React.useBinding(0)
    local u11, u12 = React.useBinding(0)
    local u16, u17 = React.useBinding(0)
    local v1 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u7 (val); types: a1: userdata
            u7(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v2 = React.useCallback(
        function(a1) -- Line: 51; upvalues: u17 (val); types: a1: userdata
            u17(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v3 = React.useCallback(
        function(a1, a2) -- Line: 54; upvalues: u12 (val); types: a1: userdata, a2: number
            u12((math.clamp(a1.Y, 0, a2)))
        end,
        {}
    )
    local v4 = {u6}
    local v5 = React.useMemo(
        function() -- Line: 58; upvalues: ConversationHeaderFadeLayout (upval), u6 (val)
            return ConversationHeaderFadeLayout.getHeaderOverlapPadding(u6)
        end,
        v4
    )
    local v6 = {u6, transparencyValue}
    local u45 = React.useMemo(
        function() -- Line: 61; upvalues: ConversationHeaderFadeLayout (upval), u6 (val), transparencyValue (val)
            return ConversationHeaderFadeLayout.getHeaderVisibleHeight(u6, transparencyValue)
        end,
        v6
    )
    local v7 = {u6, u45, u11}
    v4 = React.useMemo(
        function() -- Line: 64; upvalues: ConversationHeaderFadeLayout (upval), u6 (val), u45 (val), u11 (val)
            return ConversationHeaderFadeLayout.getContentTopPadding(u6, u45, u11)
        end,
        v7
    )
    local v8 = {u6, u45, u16}
    v6 = React.useMemo(
        function()
            -- Line: 67
            -- upvalues: React (upval), u6 (val), u45 (val), u16 (val), getMessageFadeSequence (upval)
            return (React.joinBindings({headerHeight = u6, headerVisibleHeight = u45, viewportHeight = u16})):map(function(a1)
                -- Line: 72
                -- upvalues: getMessageFadeSequence (upval)
                -- types: a1: table
                return getMessageFadeSequence(a1.headerHeight, a1.viewportHeight, if not (0 < a1.headerHeight) then 0 else a1.headerVisibleHeight / a1.headerHeight)
            end)
        end,
        v8
    )
    local v9 = {transparencyValue}
    v7 = React.useMemo(
        function() -- Line: 79; upvalues: ConversationHeaderFadeLayout (upval), transparencyValue (val)
            return ConversationHeaderFadeLayout.getHeaderInteractable(transparencyValue)
        end,
        v9
    )
    local v10 = {conversationId}

    React.useEffect(
        function() -- Line: 85; upvalues: u12 (val)
            u12(0)
        end,
        v10
    )

    return {
        onHeaderAbsoluteSizeChanged = v1,
        onMessageViewportAbsoluteSizeChanged = v2,
        onMessageCanvasPositionChanged = v3,
        headerHeight = u6,
        headerLayoutPadding = v5,
        headerVisibleHeight = u45,
        contentTopPadding = v4,
        messageFadeSequence = v6,
        headerInteractable = v7,
    }
end