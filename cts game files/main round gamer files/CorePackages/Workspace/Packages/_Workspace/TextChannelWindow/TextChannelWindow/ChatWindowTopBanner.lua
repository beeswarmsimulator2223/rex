-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.ChatWindowTopBanner
-- Decompile time: 11.96 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local React = require(Parent.React)
local useEventConnection = require(Parent.ReactUtils).useEventConnection
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local ChatLineReporting = require(Parent.ChatLineReporting)
local ChatLineReportRoot = ChatLineReporting.ChatLineReportRoot
local Constants = ChatLineReporting.Constants
local useInExperienceLocalization = require(Parent.ChatUIPrimitives).Hooks.useInExperienceLocalization
local useDismissOnEscapeOrMenu = require(Parent.ChatUIPrimitives).Hooks.useDismissOnEscapeOrMenu
local ReportMenuFocusRoot = require(script.Parent.ReportMenuFocusRoot)
local FFlagExpChatTCWMemoizeTopBannerView = require(script.Parent.Flags.FFlagExpChatTCWMemoizeTopBannerView)
local u47 = {
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
}
local View = Foundation.View
local Icon = Foundation.Icon
local Menu = Foundation.Menu
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign

local function mapMessagesForReport(a1, a2) -- Line: 68; types: a1: table, a2: userdata?
    local v1 = table.create(#a1)

    for i, j in a1 do
        if j.messageType == "user" then
            table.insert(
                v1,
                {
                    userId = j.senderUserId,
                    text = j.content,
                    textChannel = a2,
                    messageId = j.messageId,
                    prefixText = j.prefixText,
                }
            )
        end
    end

    return v1
end

local function TopBannerView(a1)
    -- Line: 84
    -- upvalues: useDismissOnEscapeOrMenu (val), React (val), Constants (val), Menu (val), InputSize (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val), u47 (val), View (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val)
    local isOpen = false

    if a1.focusNavEnabled == true then
        isOpen = a1.isOpen
    end

    useDismissOnEscapeOrMenu(isOpen, a1.onPressedOutside)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, Constants.TopBannerSize),
            ZIndex = a1.ZIndex,
        },
        {
            Menu = React.createElement(
                Menu,
                {
                    isOpen = a1.isOpen,
                    items = a1.items,
                    size = InputSize.Medium,
                    side = PopoverSide.Right,
                    align = PopoverAlign.Start,
                    onPressedOutside = a1.onPressedOutside,
                    Position = UDim2.new(1, Constants.IconButtonPositionXOffset, 0, 0),
                    ref = if not a1.focusNavEnabled then nil else a1.menuContentRef,
                    selectionGroup = if not a1.focusNavEnabled then nil else u47,
                },
                {
                    Button = React.createElement(
                        View,
                        {
                            tag = "align-x-center align-y-center radius-medium",
                            Size = UDim2.fromOffset(Constants.IconButtonSize, Constants.IconButtonSize),
                            onActivated = a1.onTriggerActivated,
                            ref = if not a1.focusNavEnabled then nil else a1.triggerRef,
                        },
                        {
                            icon = React.createElement(
                                Icon,
                                {
                                    name = IconName.ThreeDotsHorizontal,
                                    size = IconSize.Large,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

local u70 = if not FFlagExpChatTCWMemoizeTopBannerView then
    TopBannerView
else
    React.memo(TopBannerView)

local function TopBannerFocusNav(a1) -- Line: 122; upvalues: React (val), u70 (val), ReportMenuFocusRoot (val)
    local isOpen = a1.isOpen
    local onOpenChanged = a1.onOpenChanged
    local v1 = {isOpen, onOpenChanged}

    React.useEffect(
        function() -- Line: 125; upvalues: onOpenChanged (val), isOpen (val)
            if onOpenChanged then
                onOpenChanged(isOpen)
            end
        end,
        v1
    )

    return React.createElement(
        ReportMenuFocusRoot,
        {
            isOpen = a1.isOpen,
            render = React.useCallback(
                function(a1_2) -- Line: 132; upvalues: React (upval), u70 (upval), a1 (val)
                    return React.createElement(
                        u70,
                        {
                            ZIndex = a1.ZIndex,
                            isOpen = a1.isOpen,
                            items = a1.items,
                            onTriggerActivated = a1.onTriggerActivated,
                            onPressedOutside = a1.onPressedOutside,
                            focusNavEnabled = a1.focusNavEnabled,
                            menuContentRef = a1_2.containerRef,
                            triggerRef = a1_2.triggerRef,
                        }
                    )
                end,
                {
                    a1.ZIndex,
                    a1.isOpen,
                    a1.items,
                    a1.onTriggerActivated,
                    a1.onPressedOutside,
                    a1.focusNavEnabled,
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 160
    -- upvalues: useInExperienceLocalization (val), React (val), useEventConnection (val), GuiService (val)
    -- upvalues: ChatLineReportRoot (val), mapMessagesForReport (val), IconName (val), TopBannerFocusNav (val)
    -- types: a1: table
    local v1 = useInExperienceLocalization()
    local u6, u7 = React.useState(false)

    useEventConnection(
        GuiService:GetPropertyChangedSignal("MenuIsOpen"),
        function() -- Line: 164; upvalues: GuiService (upval), u7 (val)
            if GuiService.MenuIsOpen then
                u7(false)
            end
        end
    )

    local u18 = v1("Feature.ReportAbuse.Action.EnterChatLineReporting")
    local v2 = {u6}
    local v3 = React.useCallback(
        function() -- Line: 172; upvalues: u7 (val), u6 (val)
            u7(not u6)
        end,
        v2
    )
    local v4 = React.useCallback(
        function() -- Line: 176; upvalues: u7 (val)
            u7(false)
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.messagesSignal, a1.targetChannel}
    local u36 = useCallback_3(
        function()
            -- Line: 180
            -- upvalues: a1 (val), ChatLineReportRoot (upval), mapMessagesForReport (upval), u7 (val)
            local v1 = if not a1.messagesSignal then {} else a1.messagesSignal(false)
            ChatLineReportRoot.initialize((mapMessagesForReport(v1, a1.targetChannel)))
            u7(false)
        end,
        v5
    )

    return React.createElement(
        TopBannerFocusNav,
        {
            ZIndex = a1.ZIndex,
            isOpen = u6,
            items = React.useMemo(
                function() -- Line: 186; upvalues: IconName (upval), u18 (val), u36 (val)
                    return {
                        {
                            id = "report",
                            icon = IconName.SpeechBubbleExclamation,
                            text = u18,
                            onActivated = u36,
                        },
                    }
                end,
                {u18, u36}
            ),
            onTriggerActivated = v3,
            onPressedOutside = v4,
            focusNavEnabled = a1.focusNavEnabled,
            onOpenChanged = a1.onOpenChanged,
        }
    )
end)