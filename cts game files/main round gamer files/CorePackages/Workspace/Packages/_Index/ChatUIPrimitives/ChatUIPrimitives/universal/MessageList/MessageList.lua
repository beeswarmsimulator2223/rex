-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.MessageList
-- Decompile time: 4.06 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local Sizing = require(script.Parent.Parent.Sizing)
local HeaderItem = require(script.Parent.HeaderItem)
local MessageListClock = require(script.Parent.MessageListClock)
local MessageListView = require(script.Parent.MessageListView)
local MessageRenderedContext = require(script.Parent.MessageRenderedContext)
local ObservingUserContext = require(script.Parent.ObservingUserContext)
local TranslationSettingContext = require(script.Parent.TranslationSettingContext)
local InlineAvatarsContext = require(script.Parent.InlineAvatarsContext)
local Display = require(script.Parent.Display)
local FFlagExpChatMessageListFinishIntervals = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals)
local FFlagExpChatMessageListInlineMetrics = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local FFlagExpChatMessageListTranslationAndRephrase = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)
local useMessageListViewModel = require(script.Parent.useMessageListViewModel)

local function MessageListContent(a1)
    -- Line: 27
    -- upvalues: useMessageListViewModel (val), FFlagExpChatMessageListInlineMetrics (val), Display (val), React (val)
    -- upvalues: Sizing (val), MessageListClock (val), HeaderItem (val), Foundation (val), Responsive (val)
    -- upvalues: FFlagExpChatMessageListFinishIntervals (val), MessageRenderedContext (val), MessageListView (val)
    -- upvalues: ObservingUserContext (val), FFlagExpChatMessageListTranslationAndRephrase (val)
    -- upvalues: TranslationSettingContext (val)
    local v1 = useMessageListViewModel(a1)
    local observingUserId = if a1.observingUserId ~= "" then a1.observingUserId else nil
    local displayMode = if not FFlagExpChatMessageListInlineMetrics then
        a1.displayMode
    else
        Display.getMode(a1.display, a1.displayMode)
    local v2 = React.createElement(
        Sizing.Context.Provider,
        {value = v1.sizing},
        {
            Clock = React.createElement(
                MessageListClock,
                {enabled = displayMode == "discussion"},
                {
                    Header = React.createElement(
                        HeaderItem.Context.Provider,
                        {value = a1.header},
                        {
                            Frame = React.createElement(
                                Foundation.View,
                                {Size = UDim2.fromScale(1, 1)},
                                {
                                    ResponsiveContainer = React.createElement(Responsive.ResponsiveContainerFrame),
                                    MessageListView = if not v1.isMeasured then
                                        nil
                                    else
                                        if not FFlagExpChatMessageListFinishIntervals then
                                            React.createElement(
                                                MessageListView,
                                                {listProps = v1.listProps}
                                            )
                                        else
                                            React.createElement(
                                                MessageRenderedContext.Provider,
                                                {value = a1.onMessageRendered},
                                                {List = React.createElement(
                                                    MessageListView,
                                                    {listProps = v1.listProps}
                                                )}
                                            ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )

    return React.createElement(
        ObservingUserContext.Context.Provider,
        {value = observingUserId},
        {
            Content = if not FFlagExpChatMessageListTranslationAndRephrase then
                v2
            else
                React.createElement(
                    TranslationSettingContext.Context.Provider,
                    {value = a1.isTranslationSettingEnabled == true},
                    {Sizing = v2}
                ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 79
    -- upvalues: React (val), MessageListContent (val), FFlagExpChatMessageListInlineMetrics (val)
    -- upvalues: InlineAvatarsContext (val), Display (val), Responsive (val)
    local v1 = React.createElement(MessageListContent, a1)

    if FFlagExpChatMessageListInlineMetrics then
        v1 = React.createElement(
            InlineAvatarsContext.Provider,
            {value = Display.shouldShowInlineAvatars(a1.display)},
            {Content = v1}
        )
    end

    return React.createElement(
        Responsive.ResponsiveProvider,
        nil,
        {Content = v1}
    )
end)