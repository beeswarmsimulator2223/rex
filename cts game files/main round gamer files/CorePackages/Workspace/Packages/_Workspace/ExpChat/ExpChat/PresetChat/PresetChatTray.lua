-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetChatTray
-- Decompile time: 12.42 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Otter = require(Parent.Otter)
local SignalsReact = require(Parent.SignalsReact)
local FFlagExpChatPresetTrayDismissAnalytics = require(ExpChat.Flags.FFlagExpChatPresetTrayDismissAnalytics)
local Config = require(ExpChat.Config)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local PresetChatContainer = require(script.Parent.PresetChatContainer)
local useAutoTrayHeight = require(script.Parent.useAutoTrayHeight)
local setIsPresetTrayOpen = require(script.Parent.Thunks.setIsPresetTrayOpen)
local CompactWidthThreshold = Config.PresetTray.CompactWidthThreshold
local SlideSpring = Config.PresetTray.SlideSpring

local function isCompactMode() -- Line: 31; upvalues: CompactWidthThreshold (val)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        return CurrentCamera.ViewportSize.X < CompactWidthThreshold
    end

    return false
end

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: GetPresetChatStore (val), SignalsReact (val), CompactWidthThreshold (val), Foundation (val)
    -- upvalues: useAutoTrayHeight (val), React (val), GuiService (val), setIsPresetTrayOpen (val), Otter (val)
    -- upvalues: SlideSpring (val), UserInputService (val), FFlagExpChatPresetTrayDismissAnalytics (val), Config (val)
    -- upvalues: PresetChatContainer (val)
    -- types: a1: table
    local u3 = GetPresetChatStore(false)
    local u7 = SignalsReact.useSignalState(u3.getIsTrayOpen)
    local CurrentCamera = workspace.CurrentCamera
    local v1 = if not CurrentCamera then
        false
    else
        CurrentCamera.ViewportSize.X < CompactWidthThreshold
    local v2 = Foundation.Hooks.useTokens()
    local u21, u22 = useAutoTrayHeight()
    local v3, u27 = React.useState(false)
    local v4, u32 = React.useBinding(1)
    local u36 = React.useRef(nil)
    local v5, u41 = React.useState(0)
    local v6, u46 = React.useState(0)
    local v7, u53 = React.useState(GuiService.TopbarInset.Height)
    local u59 = u21 + math.max(0, v5 - v6 - v7)

    React.useEffect(
        function() -- Line: 57; upvalues: GuiService (upval), u53 (val)
            local u8 = (GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(function()
                -- Line: 58
                -- upvalues: u53 (upval), GuiService (upval)
                u53(GuiService.TopbarInset.Height)
            end)
            return function() -- Line: 61; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local v8, u69 = React.useState(false)
    local v9 = React.useCallback(
        function(a1) -- Line: 68; upvalues: u41 (val), u69 (val); types: a1: userdata
            u41(a1.AbsoluteSize.Y)
            u69(a1.AbsoluteSize.X < a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v10 = {u22}
    local v11 = React.useCallback(
        function(a1) -- Line: 73; upvalues: u46 (val), u22 (val); types: a1: userdata
            u46(a1.AbsoluteSize.Y)
            u22(a1)
        end,
        v10
    )
    local v12 = {u3}
    local v13 = React.useCallback(
        function() -- Line: 78; upvalues: setIsPresetTrayOpen (upval), u3 (val)
            setIsPresetTrayOpen(u3, false)
        end,
        v12
    )
    local v14 = {u7}

    React.useEffect(
        function()
            -- Line: 82
            -- upvalues: u7 (val), u27 (val), u36 (val), Otter (upval), u32 (val), SlideSpring (upval)
            if not u7 then
                if u36.current then
                    local v1 = SlideSpring
                    u36.current:setGoal((Otter.spring(1, v1)))

                    u36.current:onComplete(function() -- Line: 97; upvalues: u27 (upval)
                        u27(false)
                    end)
                end

                return
            end

            u27(true)

            if u36.current then
                u36.current:destroy()
            end

            local v2 = Otter.createSingleMotor(1)
            u36.current = v2

            v2:onStep(function(a1) -- Line: 90; upvalues: u32 (upval)
                u32(a1)
            end)

            local v3 = SlideSpring
            v2:setGoal((Otter.spring(0, v3)))
        end,
        v14
    )

    React.useEffect(
        function() -- Line: 104; upvalues: u36 (val)
            return function() -- Line: 105; upvalues: u36 (upval)
                if u36.current then
                    u36.current:destroy()

                    u36.current = nil
                end
            end
        end,
        {}
    )

    v14 = {u7, u3, setIsPresetTrayOpen}
    React.useEffect(
        function()
            -- Line: 113
            -- upvalues: u7 (val), UserInputService (upval), setIsPresetTrayOpen (upval), u3 (val), GuiService (upval)
            -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (upval)
            if not u7 then
                return
            end

            local u6 = UserInputService.InputBegan:Connect(function(a1, a2)
                -- Line: 118
                -- upvalues: setIsPresetTrayOpen (upval), u3 (upval)
                if a1.KeyCode == Enum.KeyCode.Escape
                    or a1.KeyCode == Enum.KeyCode.ButtonB then
                    setIsPresetTrayOpen(u3, false)
                end
            end)
            local u12 = GuiService.MenuOpened:Connect(function()
                -- Line: 124
                -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (upval), setIsPresetTrayOpen (upval), u3 (upval)
                if FFlagExpChatPresetTrayDismissAnalytics then
                    setIsPresetTrayOpen(u3, false)
                    return
                end

                u3.setIsTrayOpen(false)
            end)

            return function() -- Line: 132; upvalues: u6 (val), u12 (val)
                u6:Disconnect()
                u12:Disconnect()
            end
        end,
        v14
    )

    if not v3 then
        return nil
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            OuterScreenGui = React.createElement(
                "ScreenGui",
                {
                    DisplayOrder = 9,
                    ScreenInsets = Enum.ScreenInsets.None,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                },
                {
                    SizeTracker = React.createElement(
                        "Frame",
                        {
                            Size = UDim2.fromScale(1, 1),
                            BackgroundTransparency = 1,
                            [React.Change.AbsoluteSize] = v9,
                        }
                    ),
                    FullFrame = if v8 then
                        nil
                    else
                        React.createElement(
                            Foundation.View,
                            {
                                tag = "bg-surface-200",
                                AnchorPoint = Vector2.new(0, 1),
                                Position = v4:map(function(a1) -- Line: 156; upvalues: u59 (val)
                                    return UDim2.new(0, 0, 1, (math.round(a1 * u59)))
                                end),
                                Size = UDim2.new(1, 0, 0, u59),
                            }
                        ),
                }
            ),
            InnerScreenGui = React.createElement(
                "ScreenGui",
                {
                    DisplayOrder = 10,
                    ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                },
                {
                    Backdrop = React.createElement(
                        "TextButton",
                        {
                            AutoButtonColor = false,
                            BackgroundTransparency = 1,
                            Position = UDim2.fromScale(0, 0),
                            Size = UDim2.fromScale(1, 1),
                            Text = "",
                            ZIndex = 1,
                            [React.Event.Activated] = v13,
                            [React.Change.AbsoluteSize] = v11,
                        }
                    ),
                    Tray = React.createElement(
                        Foundation.View,
                        {
                            tag = "stroke-standard stroke-default bg-surface-200",
                            ClipsDescendants = true,
                            ZIndex = 1,
                            AnchorPoint = Vector2.new(0, 1),
                            Position = v4:map(function(a1) -- Line: 181; upvalues: u21 (val)
                                return UDim2.new(0, 0, 1, (math.round(a1 * u21)))
                            end),
                            Size = UDim2.new(1, 0, 0, u21),
                        },
                        {
                            Handle = React.createElement(
                                Foundation.View,
                                {
                                    ZIndex = 2,
                                    tag = "bg-divider radius-full",
                                    Size = UDim2.new(0, Config.PresetTray.HandleWidth, 0, v2.Padding.XSmall),
                                    AnchorPoint = Vector2.new(0.5, 0),
                                    Position = UDim2.new(0.5, 0, 0, v2.Padding.XSmall),
                                }
                            ),
                            Content = React.createElement(
                                Foundation.View,
                                {
                                    tag = "auto-xy",
                                    Size = UDim2.fromScale(1, 1),
                                    Position = UDim2.fromScale(0, 0),
                                },
                                {
                                    Container = React.createElement(
                                        PresetChatContainer,
                                        {
                                            shouldShowKeyboardButton = true,
                                            textChannel = a1.textChannel,
                                            compact = v1,
                                            onSendChat = a1.onSendChat,
                                            onSendGlobalChat = a1.onSendGlobalChat,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)