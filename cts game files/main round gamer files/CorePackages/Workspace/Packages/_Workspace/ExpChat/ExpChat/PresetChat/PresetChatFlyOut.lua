-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetChatFlyOut
-- Decompile time: 7.62 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagExpChatPresetTrayDismissAnalytics = require(ExpChat.Flags.FFlagExpChatPresetTrayDismissAnalytics)
local Config = require(ExpChat.Config)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local PresetChatButton = require(script.Parent.PresetChatButton)
local PresetChatContainer = require(script.Parent.PresetChatContainer)
local setIsPresetTrayOpen = require(script.Parent.Thunks.setIsPresetTrayOpen)
local FFlagExpChatPresetChatGamepadEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatGamepadEnabled)
local FFlagExpChatPresetFullWidthButtonFixes = require(ExpChat.Flags.FFlagExpChatPresetFullWidthButtonFixes)
local FlyOutWidth = Config.PresetTray.FlyOutWidth
local FlyOutHeight = Config.PresetTray.FlyOutHeight

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: GetPresetChatStore (val), SignalsReact (val), React (val), setIsPresetTrayOpen (val)
    -- upvalues: FFlagExpChatPresetChatGamepadEnabled (val), UserInputService (val), GuiService (val)
    -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (val), Foundation (val), PresetChatButton (val)
    -- upvalues: FFlagExpChatPresetFullWidthButtonFixes (val), FlyOutWidth (val), FlyOutHeight (val)
    -- upvalues: PresetChatContainer (val)
    -- types: a1: table
    local u3 = GetPresetChatStore(false)
    local u7 = SignalsReact.useSignalState(u3.getIsTrayOpen)
    local v1 = {u3}
    local v2 = React.useCallback(
        function() -- Line: 40; upvalues: setIsPresetTrayOpen (upval), u3 (val)
            setIsPresetTrayOpen(u3, false)
        end,
        v1
    )
    local v3 = {u7, u3}

    React.useEffect(
        function()
            -- Line: 44
            -- upvalues: u7 (val), FFlagExpChatPresetChatGamepadEnabled (upval), UserInputService (upval)
            -- upvalues: setIsPresetTrayOpen (upval), u3 (val), GuiService (upval)
            -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (upval)
            if not u7 then
                return
            end

            local u9 = nil

            if FFlagExpChatPresetChatGamepadEnabled then
                u9 = UserInputService.InputBegan:Connect(function(a1, a2)
                    -- Line: 51
                    -- upvalues: setIsPresetTrayOpen (upval), u3 (upval)
                    if a1.KeyCode == Enum.KeyCode.Escape
                        or a1.KeyCode == Enum.KeyCode.ButtonB then
                        setIsPresetTrayOpen(u3, false)
                    end
                end)
            end

            local u15 = GuiService.MenuOpened:Connect(function()
                -- Line: 58
                -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (upval), setIsPresetTrayOpen (upval), u3 (upval)
                if FFlagExpChatPresetTrayDismissAnalytics then
                    setIsPresetTrayOpen(u3, false)
                    return
                end

                u3.setIsTrayOpen(false)
            end)

            return function() -- Line: 66; upvalues: u9 (ref), u15 (val)
                if u9 then
                    u9:Disconnect()
                end

                u15:Disconnect()
            end
        end,
        v3
    )

    local createElement = React.createElement
    local Root = Foundation.Popover.Root
    local v4 = {
        Anchor = React.createElement(
            Foundation.Popover.Anchor,
            nil,
            {
                AnchorWrapper = React.createElement(
                    Foundation.View,
                    {
                        tag = "size-0-full auto-x",
                        padding = if not a1.addTopPadding then nil else {top = UDim.new(0, 6)},
                        layout = {
                            FillDirection = Enum.FillDirection.Vertical,
                            VerticalAlignment = Enum.VerticalAlignment.Bottom,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        },
                    },
                    {
                        Button = React.createElement(
                            PresetChatButton,
                            {
                                fullWidth = a1.fullWidthButton,
                                size = a1.buttonSize,
                                isCircular = a1.buttonIsCircular,
                                targetTextChannel = a1.textChannel,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local Content = Foundation.Popover.Content
    local v5 = {hasArrow = false}
    local v6 = {offset = 7}
    local Bottom = if not FFlagExpChatPresetFullWidthButtonFixes then
        Foundation.Enums.PopoverSide.Right
    else
        if not a1.fullWidthButton then
            Foundation.Enums.PopoverSide.Right
        else
            Foundation.Enums.PopoverSide.Bottom
    v6.position = Bottom
    v5.side = v6
    v6 = {position = Foundation.Enums.PopoverAlign.Start}
    v6.offset = if not FFlagExpChatPresetFullWidthButtonFixes then
        3
    else
        if not a1.fullWidthButton then 3 else 0
    v5.align = v6
    v5.radius = Foundation.Enums.Radius.Medium
    v5.onPressedOutside = v2
    v4.Content = createElement_5(
        Content,
        v5,
        {
            ContentWrapper = React.createElement(
                Foundation.View,
                {Size = UDim2.fromOffset(FlyOutWidth, FlyOutHeight)},
                {
                    Container = React.createElement(
                        PresetChatContainer,
                        {
                            compact = true,
                            textChannel = a1.textChannel,
                            onSendChat = a1.onSendChat,
                            onSendGlobalChat = a1.onSendGlobalChat,
                        }
                    ),
                }
            ),
        }
    )

    return createElement(
        Root,
        {isOpen = u7},
        v4
    )
end)