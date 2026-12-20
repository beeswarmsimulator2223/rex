-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChannelBar.UI.ChannelBar.ChannelBar
-- Decompile time: 46.65 ms

local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Config = require(ExpChat.Config)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local SignalsReact = require(Parent.SignalsReact)
local createEffect = require(Parent.Signals).createEffect
local ExpChatShared = require(Parent.ExpChatShared)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local Analytics = ExpChatShared.Analytics
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local useInterpolatedClientSettings = require(ExpChat.ClientSettings.useInterpolatedClientSettings)
local u69 = require(ExpChat.Stores.GetFocusNavigationStore)(false)
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local FFlagExpChatTabShortcutNav = require(Parent.SharedFlags).FFlagExpChatTabShortcutNav
local ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local FFlagExpChatPerfTrackerTabName = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatPerfTrackerTabName
local FFlagGlobalTextChatAddPlaySessionField = require(ExpChat.Flags.FFlagGlobalTextChatAddPlaySessionField)
local FFlagExpChatStickyTabs = require(Parent.SharedFlags).FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsLogExposure = require(ExpChat.Flags.FFlagExpChatStickyTabsLogExposure)
local GetChatLayoutStore = require(ExpChat.Stores.GetChatLayoutStore)
local FFlagExpChatMemoizeChannelBar = require(ExpChat.Flags.FFlagExpChatMemoizeChannelBar)
local ChannelTab = require(script.Parent.Parent.ChannelTab)
local logStickyTabsExposure = require(ExpChat.StickyTabs.logStickyTabsExposure)
local u130 = Cryo.List.join(
    Analytics.DefaultStandardizedFields,
    {Enum.TelemetryStandardizedField.AddPlaceInstanceId},
    if not FFlagGlobalTextChatAddPlaySessionField then
        {}
    else
        {Enum.TelemetryStandardizedField.AddPlaySessionId}
)
local u132 = Images["icons/navigation/cycleDown"]
local u137 = Color3.fromRGB(255, 255, 255)
local u142 = Color3.fromRGB(100, 100, 100)
local u148 = game:DefineFastInt("ExpChatTabNavFocusPollDelayFrames", 3)
local u154 = game:DefineFastInt("ExpChatTabNavFocusPollFrames", 4)

local function countAllChannelTabs(a1) -- Line: 93
    local v1 = 0

    for k in pairs(a1) do
        v1 = v1 + 1
    end

    return v1
end

local function setTransparency(a1, a2) -- Line: 101
    return a2:map(function(a1_2) -- Line: 102; upvalues: a1 (val)
        if a1 == nil then
            return 1
        end

        return a1 + a1_2 * (1 - a1)
    end)
end

return function(a1)
    -- Line: 107
    -- upvalues: Config (val), React (val), SignalsReact (val), GetChatLayoutStore (val), u69 (val)
    -- upvalues: ReactFocusNavigation (val), useSelectionCursor (val), CursorKind (val)
    -- upvalues: FFlagExpChatTabShortcutNav (val), FFlagExpChatMemoizeChannelBar (val), setTransparency (val)
    -- upvalues: UserInputService (val), createEffect (val), FFlagExpChatUseChannelTabsStore (val), u148 (val)
    -- upvalues: RunService (val), u154 (val), ExpChatPerfTracker (val), FFlagExpChatPerfTrackerTabName (val)
    -- upvalues: Analytics (val), u130 (val), FFlagExpChatStickyTabs (val), FFlagExpChatStickyTabsLogExposure (val)
    -- upvalues: logStickyTabsExposure (val), ChannelTab (val), TextChatService (val)
    -- upvalues: useInterpolatedClientSettings (val), u142 (val), ImageSetLabel (val), u132 (val), u137 (val)
    -- types: a1: table
    local createElement_19, selectedTabName, tabIndex, type, u1055, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local v11 = 0

    for k in pairs(a1.allChannelTabs) do
        v11 = v11 + 1
    end

    local v12 = Config.ChatWindowSize.Y.Scale * a1.chatWindowSettings.HeightScale
        * Config.ChatWindowMaxWidth
    local v13, u1156 = React.useState(false)
    local u1164, u1177 = React.useState(false)
    local v14 = SignalsReact.useSignalState(GetChatLayoutStore(false).getChatWindowWidth)
    local v15, u1200 = React.useState(1024)
    local v16, v17 = React.useState(false)
    local u1239 = v17
    local u60 = SignalsReact.useSignalState(u69.getChatInputBarFocused)
    local u1253 = React.useRef(nil)
    local u67 = ReactFocusNavigation.useFocusGuiObject()
    local v18 = useSelectionCursor(CursorKind.Invisible)
    local v19 = useSelectionCursor(CursorKind.RoundedSlot)
    local u84 = nil
    local v20 = nil

    if FFlagExpChatTabShortcutNav then
        local v21, v22 = React.useState(nil)
        u84 = v21
        v20 = v22
    end

    local u1331 = if not FFlagExpChatTabShortcutNav then nil else React.useRef({})
    local u100 = nil
    local u101 = nil

    if FFlagExpChatTabShortcutNav then
        v1, v2 = React.useState(nil)
        u100 = v1
        u101 = v2
    end

    v1 = v14 or v15

    if v1 < v11 * Config.ChannelTabsSettings.MinTabWidth then
        u1055 = math.floor((v1 - Config.ChannelTabsSettings.DropdownIconContainerWidth) / Config.ChannelTabsSettings.MinTabWidth)
    else
        u1055 = v11

        if not u1055 then
            u1055 = math.floor((v1 - Config.ChannelTabsSettings.DropdownIconContainerWidth) / Config.ChannelTabsSettings.MinTabWidth)
        end
    end

    local v23 = (v1 - (v2 and Config.ChannelTabsSettings.DropdownIconContainerWidth or 0)) / u1055
    local v24 = (v11 - u1055) * 40

    if not FFlagExpChatMemoizeChannelBar then
        v3 = nil
    else
        local useCallback = React.useCallback
        v4 = {a1.transparencyValue}
        v3 = useCallback(
            function(a1_2) -- Line: 159; upvalues: setTransparency (upval), a1 (val)
                return setTransparency(a1_2, a1.transparencyValue)
            end,
            v4
        )
    end

    local useEffect = React.useEffect
    local v25 = {a1.visible}

    useEffect(
        function() -- Line: 164; upvalues: FFlagExpChatTabShortcutNav (upval), u69 (upval), a1 (val)
            if not FFlagExpChatTabShortcutNav then
                return
            end

            u69.setTabBarVisible(a1.visible)

            return function() -- Line: 169; upvalues: u69 (upval)
                u69.setTabBarVisible(false)
            end
        end,
        v25
    )

    v25 = {u84}
    React.useEffect(
        function() -- Line: 174; upvalues: FFlagExpChatTabShortcutNav (upval), u69 (upval), u84 (ref)
            if not FFlagExpChatTabShortcutNav then
                return
            end

            u69.setTabBarRoot(u84)

            return function() -- Line: 179; upvalues: u69 (upval)
                u69.setTabBarRoot(nil)
            end
        end,
        v25
    )

    local function somethingElseHoldsFocus() -- Line: 184; upvalues: u69 (upval), UserInputService (upval)
        return u69.getIsChatFocused() and not u69.getIsTabBarFocused()
            or UserInputService:GetFocusedTextBox() ~= nil
    end

    local useEffect_3 = React.useEffect
    local v26 = {u1055, a1.allChannelTabs}

    useEffect_3(
        function()
            -- Line: 193
            -- upvalues: FFlagExpChatTabShortcutNav (upval), createEffect (upval), u69 (upval), a1 (val)
            -- upvalues: FFlagExpChatUseChannelTabsStore (upval), u1177 (val), u1055 (val), u148 (upval)
            -- upvalues: RunService (upval), u154 (upval), UserInputService (upval), u101 (ref)
            if not FFlagExpChatTabShortcutNav then
                return
            end

            local u1 = false
            local u4 = createEffect(function(a1_2)
                -- Line: 199
                -- upvalues: u69 (upval), a1 (upval), FFlagExpChatUseChannelTabsStore (upval), u1177 (upval)
                -- upvalues: u1055 (upval), u1 (ref), u148 (upval), RunService (upval), u154 (upval)
                -- upvalues: UserInputService (upval), u101 (upval)
                local v1
                local u4 = u69.getTabNavFocusRequestTime(a1_2)
                local u8 = u69.getTabNavFocusTabName(a1_2)

                if u4 == nil then
                    return
                end

                if (if not u8 then nil else a1.allChannelTabs[u8]) == nil then
                    u69.clearTabNavFocusRequest()
                    return
                end

                local tabIndex = if not FFlagExpChatUseChannelTabsStore then
                    v1.TabIndex
                else
                    v1.tabIndex
                u1177(u1055 < tabIndex)

                local function superseded() -- Line: 222; upvalues: u1 (upval), u69 (upval), u4 (val)
                    return u1 or (u69.getTabNavFocusRequestTime(false)) ~= u4
                end

                task.spawn(function()
                    -- Line: 230
                    -- upvalues: u148 (upval), RunService (upval), u1 (upval), u69 (upval), u4 (val), u154 (upval)
                    -- upvalues: UserInputService (upval), u101 (upval), u8 (val)
                    local v1 = u148

                    for i = 1, v1 do
                        RunService.Heartbeat:Wait()

                        if u1 or (u69.getTabNavFocusRequestTime(false)) ~= u4 then
                            return
                        end
                    end

                    v1 = u154

                    for j = 1, v1 do
                        if j > 1 then
                            RunService.Heartbeat:Wait()
                        end

                        if u1 or (u69.getTabNavFocusRequestTime(false)) ~= u4 then
                            return
                        end

                        if (not u69.getIsChatFocused() or u69.getIsTabBarFocused())
                            and not (UserInputService:GetFocusedTextBox() ~= nil) then
                            u101(u8)
                            u69.clearTabNavFocusRequest()

                            return
                        end
                    end

                    if not (u1 or (u69.getTabNavFocusRequestTime(false)) ~= u4) then
                        u69.clearTabNavFocusRequest()
                    end
                end)
            end)

            return function() -- Line: 255; upvalues: u1 (ref), u4 (val)
                u1 = true
                u4()
            end
        end,
        v26
    )

    local useEffect_4 = React.useEffect
    v26 = {u100, u1164, a1.allChannelTabs, u67}

    useEffect_4(
        function()
            -- Line: 264
            -- upvalues: FFlagExpChatTabShortcutNav (upval), u100 (ref), u69 (upval), UserInputService (upval)
            -- upvalues: u101 (ref), u1331 (val), u67 (val), a1 (val)
            if FFlagExpChatTabShortcutNav and u100 ~= nil then
                if u69.getIsChatFocused() and not u69.getIsTabBarFocused()
                    or UserInputService:GetFocusedTextBox() ~= nil then
                    u101(nil)
                    return
                end

                local v1 = u1331.current[u100]

                if v1 then
                    u67(v1)
                    u101(nil)

                    return
                end

                if a1.allChannelTabs[u100] == nil then
                    u101(nil)
                end
            end
        end,
        v26
    )

    local useMemo = React.useMemo
    v26 = {u1055, a1.allChannelTabs}
    v4 = useMemo(
        function() -- Line: 285; upvalues: a1 (val), FFlagExpChatUseChannelTabsStore (upval), u1055 (val)
            local tabIndex

            for k, v in pairs(a1.allChannelTabs) do
                tabIndex = if not FFlagExpChatUseChannelTabsStore then v.TabIndex else v.tabIndex

                if u1055 < tabIndex and v.HasUnreadMessages then
                    return true
                end
            end

            return false
        end,
        v26
    )

    local function handleTabSelected(a1_2)
        -- Line: 295
        -- upvalues: a1 (val), FFlagExpChatUseChannelTabsStore (upval), u1055 (val), ExpChatPerfTracker (upval)
        -- upvalues: FFlagExpChatPerfTrackerTabName (upval), u60 (val), u1253 (val), u67 (val), Analytics (upval)
        -- upvalues: u130 (upval), FFlagExpChatStickyTabs (upval), FFlagExpChatStickyTabsLogExposure (upval)
        -- upvalues: logStickyTabsExposure (upval), u1177 (val)
        -- types: a1_2: string
        local v1 = a1.allChannelTabs[a1_2]

        if v1 == nil then
            return
        end

        local tabIndex = if not FFlagExpChatUseChannelTabsStore then v1.TabIndex else v1.tabIndex
        local v2 = tabIndex <= u1055
        local type = if not FFlagExpChatUseChannelTabsStore then v1.Type else v1.type

        ExpChatPerfTracker.cancelAll()

        local v3 = if not FFlagExpChatPerfTrackerTabName then nil else {tabName = a1_2}
        ExpChatPerfTracker.start(
            ExpChatPerfTracker.Events.ChatWindowTabSwitchTTI,
            {tabId = a1_2},
            v3
        )

        if not v2 and u60 and u1253.current then
            u67(u1253.current)
        end

        Analytics:TelemetryLogEvent(
            Analytics.ExpChatTabClickedConfig,
            {
                name = a1_2,
                type = type or "Unknown",
                index = tabIndex,
                in_overflow = not v2,
                badge_count = if not v1.HasUnreadMessages then 0 else 1,
                previous_tab_name = a1.selectedTabName,
            },
            u130
        )

        if FFlagExpChatStickyTabs and FFlagExpChatStickyTabsLogExposure then
            logStickyTabsExposure(a1_2, a1.selectedTabName)
        end

        a1.onTabSelected(a1.allTextChannels[a1_2], not v2, a1_2, type)
        u1177(false)
    end

    local u291 = if not FFlagExpChatMemoizeChannelBar then nil else React.useRef(handleTabSelected)

    if u291 then
        u291.current = handleTabSelected
    end

    local v27 = if not FFlagExpChatMemoizeChannelBar then
        nil
    else
        React.useCallback(
            function(a1) -- Line: 334; upvalues: u291 (val); types: a1: string
                assert(u291, "handleTabSelectedRef is set when channel bar memoization is on")
                u291.current(a1)
            end,
            {}
        )
    local v28 = if not FFlagExpChatMemoizeChannelBar or not FFlagExpChatTabShortcutNav then
        nil
    else
        React.useCallback(
            function(a1, a2) -- Line: 340; upvalues: u1331 (val); types: a1: userdata?, a2: string
                u1331.current[a2] = a1
            end,
            {}
        )
    local v29 = {
        ["$layout"] = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
            }
        ),
    }
    local v30 = {
        ["$layout"] = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
            }
        ),
    }

    for k2, v in pairs(a1.allChannelTabs) do
        tabIndex = if not FFlagExpChatUseChannelTabsStore then v.TabIndex else v.tabIndex
        v5 = tabIndex <= u1055
        v6 = a1.allTextChannels[k2]
        type = if not FFlagExpChatUseChannelTabsStore then v.Type else v.type
        v7 = nil

        if FFlagExpChatTabShortcutNav then
            v7 = if not FFlagExpChatMemoizeChannelBar then
                function(a1) -- Line: 370; upvalues: u1331 (val), k2 (val); types: a1: userdata?
                    u1331.current[k2] = a1
                end
            else
                v28
        end

        createElement_19 = React.createElement
        v9 = ChannelTab
        v10 = {
            channelTabsSettings = a1.channelTabsSettings,
            channelName = k2,
            textChannel = v6,
            tabType = type,
            hasUnreadMessages = v.HasUnreadMessages,
        }
        v10.isDividerVisible = if tabIndex < u1055 then tabIndex < v11 else v2 and tabIndex < v11
        v10.isTabCollapsed = not v5
        selectedTabName = a1.selectedTabName and a1.selectedTabName == k2
        v10.isTabSelected = selectedTabName
        v10.tabIndex = tabIndex
        v10.isTabVisibleToUser = v5 or u1164
        v10.isLayoutReady = v16
        v10.tabRef = v7
        v10.onTabSelected = if not FFlagExpChatMemoizeChannelBar then
            function() -- Line: 390; upvalues: handleTabSelected (val), k2 (val)
                handleTabSelected(k2)
            end
        else
            v27
        v10.setTransparency = if not FFlagExpChatMemoizeChannelBar then
            function(a1_2) -- Line: 395; upvalues: setTransparency (upval), a1 (val)
                return setTransparency(a1_2, a1.transparencyValue)
            end
        else
            v3
        v8 = createElement_19(v9, v10)

        if not v5 then
            v9 = tabIndex - u1055
            v30[v9] = (React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 40), LayoutOrder = v9},
                {ChannelTab = v8}
            ))
        else
            v29[tabIndex] = (React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, v23, 1, 0),
                    LayoutOrder = tabIndex,
                },
                {ChannelTab = v8}
            ))
        end
    end

    local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
    local channelTabsSettings = a1.channelTabsSettings
    local v31 = useInterpolatedClientSettings(channelTabsSettings)
    local BackgroundTransparency = v31.BackgroundTransparency
    local BackgroundColor3 = (if not FFlagExpChatMemoizeChannelBar then useInterpolatedClientSettings(channelTabsSettings) else v31).BackgroundColor3
    local createElement_3 = React.createElement
    v6 = {}
    v6.Size = UDim2.new(1, 0, 0, Config.ChannelTabsSettings.HorizontalBarHeight)
    v6.BackgroundTransparency = 1
    v6.Visible = a1.visible
    v6.BorderSizePixel = 0
    v6.ZIndex = 3
    v6.ref = if not FFlagExpChatTabShortcutNav then nil else v20
    v6[React.Event.MouseEnter] = a1.onHovered
    v6[React.Event.MouseLeave] = a1.onUnhovered

    v6[React.Change.AbsoluteSize] = function(a1)
        -- Line: 437
        -- upvalues: u1200 (val), u1239 (ref), ChannelTabsConfiguration (val)
        u1200(a1.AbsoluteSize.X)
        u1239(true)

        if ChannelTabsConfiguration then
            ChannelTabsConfiguration:SetAbsoluteSize(a1.AbsoluteSize)
        end
    end

    v6[React.Change.AbsolutePosition] = function(a1) -- Line: 444; upvalues: ChannelTabsConfiguration (val)
        if ChannelTabsConfiguration then
            ChannelTabsConfiguration:SetAbsolutePosition(a1.AbsolutePosition)
        end
    end

    local v32 = {}
    local createElement_4 = React.createElement
    v9 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1)}
    v10 = {
        ContentContainer = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Size = UDim2.fromScale(1, 1),
            },
            v29
        ),
        TopCorner = React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/TopRoundedRect8px.png",
                BorderSizePixel = 0,
                Selectable = true,
                ImageColor3 = BackgroundColor3,
                ImageTransparency = a1.transparencyValue:map(function(a1) -- Line: 102; upvalues: BackgroundTransparency (val)
                    if BackgroundTransparency == nil then
                        return 1
                    end

                    return BackgroundTransparency + a1 * (1 - BackgroundTransparency)
                end),
                ScaleType = Enum.ScaleType.Slice,
                Size = UDim2.new(1, 0, 0, 8),
                SliceCenter = Rect.new(8, 8, 24, 32),
                SelectionImageObject = v18,
                ref = a1.topBorderRef,
            }
        ),
    }
    local createElement_7 = React.createElement
    local v33 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = Config.ChannelTabsSettings.BorderColor3,
    }
    local BorderTransparency = Config.ChannelTabsSettings.BorderTransparency
    v33.BackgroundTransparency = a1.transparencyValue:map(function(a1)
        -- Line: 102
        -- upvalues: BorderTransparency (val)
        if BorderTransparency == nil then
            return 1
        end

        return BorderTransparency + a1 * (1 - BorderTransparency)
    end)
    v10.BottomBorder = createElement_7("Frame", v33)
    local createElement_8 = React.createElement
    v33 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, Config.ChannelTabsSettings.HorizontalBarHeight - 8 - 1),
        Position = UDim2.new(0, 0, 0, 8),
        BackgroundColor3 = BackgroundColor3,
        BackgroundTransparency = a1.transparencyValue:map(function(a1) -- Line: 102; upvalues: BackgroundTransparency (val)
            if BackgroundTransparency == nil then
                return 1
            end

            return BackgroundTransparency + a1 * (1 - BackgroundTransparency)
        end),
    }
    v10.Background = createElement_8("Frame", v33)
    v32.HorizontalBar = createElement_4("Frame", v9, v10)
    v7 = v2

    if v7 then
        local createElement_9 = React.createElement
        v9 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 0, 0, 8),
            Size = UDim2.new(0, Config.ChannelTabsSettings.DropdownIconContainerWidth, 1, -9),
            BackgroundColor3 = Color3.fromRGB(255, 0, 0),
        }
        v10 = {}
        local createElement_10 = React.createElement
        v33 = {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -Config.ChannelTabsSettings.DropdownIconPadding / 2, 0.5, -4),
            Size = UDim2.new(0, 27, 0, 27),
        }
        local u584 = if not v13 then 1 else 0.3
        v33.BackgroundTransparency = a1.transparencyValue:map(function(a1) -- Line: 102; upvalues: u584 (val)
            if u584 == nil then
                return 1
            end

            return u584 + a1 * (1 - u584)
        end)
        v33.BackgroundColor3 = u142
        v33.Text = ""
        v33.BorderSizePixel = 0
        v33.Selectable = true
        v33.SelectionImageObject = v19
        v33.ref = u1253

        v33[React.Event.MouseEnter] = function() -- Line: 521; upvalues: u1156 (val)
            u1156(true)
        end

        v33[React.Event.MouseLeave] = function() -- Line: 524; upvalues: u1156 (val)
            u1156(false)
        end

        v33[React.Event.Activated] = function() -- Line: 527; upvalues: u1177 (val), u1164 (val)
            u1177(not u1164)
        end

        local v34 = {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 27)}
            ),
        }
        local createElement_12 = React.createElement
        local v35 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.6, 0.6),
            Image = u132,
            ImageColor3 = u137,
        }
        local transparencyValue_5 = a1.transparencyValue
        local u659 = 0
        v35.ImageTransparency = transparencyValue_5:map(function(a1) -- Line: 102; upvalues: u659 (val)
            if u659 == nil then
                return 1
            end

            return u659 + a1 * (1 - u659)
        end)
        v35.ScaleType = Enum.ScaleType.Stretch
        v34.DropdownIconImage = createElement_12(ImageSetLabel, v35)
        v10.TextButton = createElement_10("TextButton", v33, v34)
        local v36 = v4

        if v36 then
            local createElement_13 = React.createElement
            v33 = {
                BorderSizePixel = 0,
                Size = UDim2.new(0, 8, 0, 8),
                Position = UDim2.new(0, 18, 0.5, -4),
                AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = Config.ChannelTabsSettings.UnreadDotColor3,
            }
            local transparencyValue_6 = a1.transparencyValue
            local u700 = 0
            v33.BackgroundTransparency = transparencyValue_6:map(function(a1) -- Line: 102; upvalues: u700 (val)
                if u700 == nil then
                    return 1
                end

                return u700 + a1 * (1 - u700)
            end)
            v36 = createElement_13(
                "Frame",
                v33,
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                }
            )
        end

        v10.UnreadDot = v36
        v7 = createElement_9("Frame", v9, v10)
    end

    v32.DropdownButton = v7
    v7 = v2

    if v7 then
        local createElement_15 = React.createElement
        v9 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -1, 0, Config.ChannelTabsSettings.HorizontalBarHeight + 1),
            Size = UDim2.new(0, 150, 0, v24),
            Visible = u1164,
        }
        v10 = {
            UISizeConstraint = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(150, v12)}
            ),
        }
        local createElement_17 = React.createElement
        v33 = {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = Config.ChannelTabsSettings.BorderColor3,
        }
        local BorderTransparency_2 = Config.ChannelTabsSettings.BorderTransparency
        v33.Transparency = a1.transparencyValue:map(function(a1) -- Line: 102; upvalues: BorderTransparency_2 (val)
            if BorderTransparency_2 == nil then
                return 1
            end

            return BorderTransparency_2 + a1 * (1 - BorderTransparency_2)
        end)
        v10.Border = createElement_17("UIStroke", v33)
        local createElement_18 = React.createElement
        v33 = {
            ScrollBarThickness = 4,
            ClipsDescendants = true,
            Selectable = false,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(0, 150, 0, v24),
        }
        local transparencyValue_8 = a1.transparencyValue
        local u816 = 0
        v33.BackgroundTransparency = transparencyValue_8:map(function(a1) -- Line: 102; upvalues: u816 (val)
            if u816 == nil then
                return 1
            end

            return u816 + a1 * (1 - u816)
        end)
        local transparencyValue_9 = a1.transparencyValue
        local u823 = 0
        v33.ScrollBarImageTransparency = transparencyValue_9:map(function(a1) -- Line: 102; upvalues: u823 (val)
            if u823 == nil then
                return 1
            end

            return u823 + a1 * (1 - u823)
        end)
        v33.ScrollingDirection = Enum.ScrollingDirection.Y
        v33.ElasticBehavior = Enum.ElasticBehavior.Always
        v10.ScrollView = createElement_18("ScrollingFrame", v33, v30)
        v7 = createElement_15("Frame", v9, v10)
    end

    v32.DropdownMenu = v7

    return (createElement_3("Frame", v6, v32))
end