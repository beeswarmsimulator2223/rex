-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationCommon.PlayerListDisplayView
-- Decompile time: 29.18 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(CorePackages.Packages.React)

require(CorePackages.Packages.Signals)

local UIBlox = require(CorePackages.Packages.UIBlox)
local Otter = require(CorePackages.Packages.Otter)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local useLayoutValues = PlayerList.Common.useLayoutValues
local usePlayerListFocusNavigation = PlayerList.Hooks.usePlayerListFocusNavigation
local useStyle = UIBlox.Core.Style.useStyle
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local u70 = UIBlox.App.ImageSet.getIconSize(IconSize.Small)
local Images = UIBlox.App.ImageSet.Images
local PlayerEntryContainer = require(Parent.Components.Container.PlayerEntryContainer)
local TeamListContainer = require(Parent.Components.Container.TeamListContainer)
local TitleBarContainer = require(Parent.Components.Container.TitleBarContainer)
local PlayerDropDown = require(Parent_2.Presentation.PlayerDropDown)
local FFlagPlayerListFixMobileScrolling = require(Parent.Flags.FFlagPlayerListFixMobileScrolling)
local FFlagPlayerListDropDownGuardMissingRelationship = require(Parent.Flags.FFlagPlayerListDropDownGuardMissingRelationship)
local v1 = game:DefineFastFlag("DisablePlayerListDisplayCloseBtn", false)
local FFlagPlayerListTwoTabsOnLegacy = PlayerList.Flags.FFlagPlayerListTwoTabsOnLegacy
local LegacyTwoTabsBody = PlayerList.Presentation.LegacyTwoTabsBody
local u113 = Enabled()

if u113 then
    u113 = not v1
end

local u114 = {dampingRatio = 1, frequency = 4}

return React.memo(function(a1)
    -- Line: 84
    -- upvalues: useLayoutValues (val), useStyle (val), usePlayerListFocusNavigation (val), React (val), Otter (val)
    -- upvalues: u114 (val), GuiService (val), LocalPlayer (val), PlayerEntryContainer (val), TitleBarContainer (val)
    -- upvalues: TeamListContainer (val), FFlagPlayerListFixMobileScrolling (val), FFlagPlayerListTwoTabsOnLegacy (val)
    -- upvalues: Enabled (val), LegacyTwoTabsBody (val), PlayerDropDown (val)
    -- upvalues: FFlagPlayerListDropDownGuardMissingRelationship (val), u113 (val), u70 (val), IconButton (val)
    -- upvalues: IconSize (val), Images (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local u2 = useLayoutValues()
    local v6 = useStyle()
    local v7 = (u2.OverrideBackgroundTransparency or 0) * v6.Settings.PreferredTransparency
    local u11 = usePlayerListFocusNavigation()
    local u15 = React.useRef(nil)
    local u22 = React.useRef(Otter.createSingleMotor(0))
    local v8, u30 = React.useState(Vector2.new(0, 0))
    local u34, u35 = React.useState(100)
    local v9, u40 = React.useState(0)
    local v10, u45 = React.useState(true)
    local u52, u53 = React.useState(Vector2.new(0, 0))
    local v11, u58 = React.useState(0)
    local u62, u63 = React.useState(0)
    local v12, u68 = React.useState(0)
    local v13, u73 = React.useState(nil)
    local v14, u78 = React.createBinding(0)
    local v15, v16 = React.createBinding(0)
    local v17, v18 = React.createBinding(0)
    local v19 = React.joinBindings({v14, v15, v17}):map(function(a1) -- Line: 117; types: a1: table
        local v1 = a1[1]
        local v2 = a1[2]

        return v2 + (a1[3] - v2) * v1
    end)
    local v20 = React.useCallback(
        function(a1) -- Line: 125; upvalues: u63 (val)
            u63(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v21 = React.useCallback(
        function(a1) -- Line: 129; upvalues: u35 (val); types: a1: userdata
            u35(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v22 = React.useCallback(
        function(a1) -- Line: 133; upvalues: u30 (val); types: a1: userdata
            u30(a1.CanvasPosition)
        end,
        {}
    )
    local v23 = React.useCallback(
        function(a1) -- Line: 137; upvalues: u40 (val)
            u40(a1.AbsolutePosition.Y)
        end,
        {}
    )
    local useCallback_5 = React.useCallback
    local v24 = {a1.gameStatsCount, a1.isSmallTouchDevice, a1.teamList}
    local v25 = useCallback_5(
        function() -- Line: 141; upvalues: a1 (val)
            local v1

            if not a1.isSmallTouchDevice then
                return false
            end

            if not a1.teamList then
                v1 = false
            else
                v1 = true

                if not (0 < (a1.teamList.getCount(false))) then
                    v1 = false
                end
            end

            local v2 = true

            if not (0 < a1.gameStatsCount) then
                v2 = false
            end

            return v1 or v2
        end,
        v24
    )
    local v26 = {u78}

    React.useEffect(
        function() -- Line: 152; upvalues: u22 (val), u78 (val), u45 (val)
            u22.current:onStep(u78)

            u22.current:onComplete(function(a1) -- Line: 154; upvalues: u45 (upval)
                if a1 == 0 then
                    u45(true)
                end
            end)
        end,
        v26
    )

    local useEffect_2 = React.useEffect
    v26 = {a1.isSmallTouchDevice, a1.isMinimized, u22.current}

    useEffect_2(
        function() -- Line: 161; upvalues: a1 (val), u45 (val), u22 (val), Otter (upval), u114 (upval)
            if a1.isSmallTouchDevice then
                u45(not a1.isMinimized)
                return
            end

            if u22.current then
                local v1 = u114
                u22.current:setGoal((Otter.spring(if not a1.isMinimized then 0 else 1, v1)))
            end

            if a1.isMinimized then
                u45(false)
            end
        end,
        v26
    )

    local useEffect_3 = React.useEffect
    v26 = {u34, u62, a1.gameStatsCount, u2.TitleBarSizeY}

    useEffect_3(
        function() -- Line: 176; upvalues: u34 (val), a1 (val), u2 (val), u62 (val), u58 (val)
            local v1 = u34 - 8

            if 0 < a1.gameStatsCount then
                v1 = v1 - (u2.TitleBarSizeY or 0)
            end

            u58((math.min(u62, v1)))
        end,
        v26
    )

    local useEffect_4 = React.useEffect
    v26 = {u52, a1.isSmallTouchDevice, u15.current}

    useEffect_4(
        function() -- Line: 187; upvalues: u52 (val), u15 (val), a1 (val), u68 (val), u73 (val)
            local X = u52.X
            local Y = u52.Y
            local current = u15.current

            if not a1.isSmallTouchDevice and current then
                local v1 = X - current.AbsolutePosition.Y

                if not (current.AbsoluteSize.Y <= v1 + Y) then
                    u68(v1)
                    u73(nil)

                    return
                end

                local v2 = v1 + Y - current.AbsoluteSize.Y
                u68(v1 - v2)
                u73(Vector2.new(0, current.CanvasPosition.Y + v2))

                return
            end

            u68(X)
            u73(nil)
        end,
        v26
    )

    local useEffect_5 = React.useEffect
    v26 = {
        u11,
        a1.isVisible,
        a1.isSmallTouchDevice,
        a1.isUsingGamepad,
        a1.dropDownVisible,
    }

    useEffect_5(
        function() -- Line: 210; upvalues: a1 (val), u11 (val)
            if a1.isVisible
                and a1.isSmallTouchDevice
                and a1.isUsingGamepad
                and not a1.dropDownVisible then
                u11.getFocus()
            end
        end,
        v26
    )

    local useEffect_6 = React.useEffect
    v26 = {u11, a1.isVisible}

    useEffect_6(
        function() -- Line: 230; upvalues: a1 (val), u15 (val), GuiService (upval), u11 (val)
            if not a1.isVisible then
                u11.cleanup(u15.current and GuiService.SelectedCoreObject and GuiService.SelectedCoreObject:IsDescendantOf(u15.current))
            end
        end,
        v26
    )

    v26 = {u11}
    local v27 = React.useCallback(
        function(a1, a2, a3) -- Line: 240; upvalues: u11 (val); types: a1: number, a2: userdata?
            u11.setTitlePlayerInstance(a2)
        end,
        v26
    )
    local v28 = {u11}
    v24 = React.useCallback(
        function(a1) -- Line: 244; upvalues: u11 (val); types: a1: number
            u11.setTitlePlayerInstance(nil)
        end,
        v28
    )
    local u188 = {}
    local createElement = React.createElement
    local v29 = {
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = if not a1.isDirectionalPreferred then nil else UDim.new(0, u2.EntryPadding),
    }
    u188.UIListLayout = createElement("UIListLayout", v29)

    if LocalPlayer and a1.isSmallTouchDevice and v25() then
        local createElement_2 = React.createElement
        v29 = {
            layoutOrder = -3,
            titlePlayerEntry = true,
            entrySizeX = a1.entrySizeX,
            player = LocalPlayer,
        }
        v2 = a1.playerIconInfo[LocalPlayer.UserId] or {isPlaceOwner = false}
        v29.playerIconInfo = v2
        v2 = a1.playerRelationship[LocalPlayer.UserId]
            or {
                isBlocked = false,
                isFollowing = false,
                isFollower = false,
                friendStatus = Enum.FriendStatus.NotFriend,
            }
        v29.playerRelationship = v2
        v29.setDropDownPlayerDimensionY = u53
        v29.registerPlayerInstance = v27
        v29.unregisterPlayerInstance = v24
        v29.setSelectedPlayerId = u11.setSelectedPlayerId
        u188.TitlePlayer = createElement_2(PlayerEntryContainer, v29)
        u188.BottomDiv = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0.8,
                LayoutOrder = -2,
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 0, 0),
                AnchorPoint = Vector2.new(0, 0),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            }
        )
    end

    if a1.isSmallTouchDevice then
        u188.TitleBar = React.createElement(
            TitleBarContainer,
            {
                layoutOrder = -1,
                isSmallTouchDevice = true,
                size = UDim2.new(1, 0, 0, u2.TitleBarSizeY),
                entrySizeX = a1.entrySizeX,
                contentsVisible = v10,
            }
        )
    end

    if 0 < a1.teamListCount then
        a1.teamList.iterateData(
            function(a1_2, a2)
                -- Line: 297
                -- upvalues: u188 (val), React (upval), TeamListContainer (upval), a1 (val), u53 (val), u11 (val)
                local v1 = "TeamList_" .. tostring(a1_2)
                u188[v1] = (React.createElement(
                    TeamListContainer,
                    {
                        entrySizeX = a1.entrySizeX,
                        teamId = a1_2,
                        teamData = a2,
                        playerIconInfos = a1.playerIconInfo,
                        playerRelationships = a1.playerRelationship,
                        setDropDownPlayerDimensionY = u53,
                        registerTeamInstance = u11.registerTeamInstance,
                        unregisterTeamInstance = u11.unregisterTeamInstance,
                        setSelectedPlayerId = u11.setSelectedPlayerId,
                        isSmallTouchDevice = a1.isSmallTouchDevice,
                        isDirectionalPreferred = a1.isDirectionalPreferred,
                    }
                ))
            end,
            false
        )
    end

    if a1.isSmallTouchDevice then
        v28 = true

        if not FFlagPlayerListFixMobileScrolling then
            v28 = not a1.dropDownVisible
        end

        v1 = React.createElement(
            "ScrollingFrame",
            {
                Active = FFlagPlayerListFixMobileScrolling,
                Size = UDim2.fromScale(1, 1),
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                ScrollBarImageColor3 = u2.ScrollImageColor,
                ScrollBarImageTransparency = u2.ScrollImageTransparency,
                BorderSizePixel = 0,
                ScrollBarThickness = u2.ScrollBarSizeMobile,
                VerticalScrollBarInset = Enum.ScrollBarInset.None,
                HorizontalScrollBarInset = Enum.ScrollBarInset.None,
                ClipsDescendants = true,
                ScrollingEnabled = v28,
                ElasticBehavior = Enum.ElasticBehavior.Never,
                Selectable = false,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                SelectionGroup = true,
                SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
                ref = u15,
                [React.Change.CanvasPosition] = v22,
                [React.Change.AbsoluteSize] = v21,
            },
            u188
        )

        if not FFlagPlayerListTwoTabsOnLegacy then
            return v1
        end

        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = u2.PlayerScrollListSizeTwoTabsOnLegacy},
            {
                TwoTabsBody = React.createElement(
                    LegacyTwoTabsBody,
                    {
                        serverBody = v1,
                        isVisible = a1.isVisible,
                        isDirectionalPreferred = a1.isDirectionalPreferred,
                        backgroundColor = if not Enabled() then
                            v6.Theme.BackgroundContrast.Color
                        else
                            v6.Theme.BackgroundUIContrast.Color,
                        backgroundTransparency = v7,
                    }
                ),
            }
        )
    end

    if a1.isDirectionalPreferred then
        local createElement_8 = React.createElement
        v29 = {
            Size = UDim2.new(1, 0, 1, 0),
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            ScrollBarImageColor3 = u2.ScrollImageColor,
            ScrollBarImageTransparency = u2.ScrollImageTransparency,
            BorderSizePixel = 0,
            ScrollBarThickness = 6,
            VerticalScrollBarInset = Enum.ScrollBarInset.Always,
            ClipsDescendants = true,
            ScrollingEnabled = not a1.dropDownVisible,
            Selectable = false,
        }
        v29.CanvasPosition = a1.dropDownVisible and v13 or v8
        v29.ref = u15
        v29[React.Change.CanvasPosition] = v22
        v28 = createElement_8("ScrollingFrame", v29, u188)
        local createElement_9 = React.createElement
        v2 = {
            Position = u2.PlayerScrollListPosition,
            Size = u2.PlayerScrollListSize,
            BackgroundTransparency = 1,
            [React.Change.AbsoluteSize] = v21,
        }
        v3 = {TenFootScrollingFrame = if FFlagPlayerListTwoTabsOnLegacy then nil else v28}

        if not FFlagPlayerListTwoTabsOnLegacy then
            v4 = nil
        else
            local createElement_10 = React.createElement
            v5 = {
                serverBody = v28,
                isVisible = a1.isVisible,
                isDirectionalPreferred = a1.isDirectionalPreferred,
            }
            local Color_2 = if not Enabled() then
                v6.Theme.BackgroundContrast.Color
            else
                v6.Theme.BackgroundUIContrast.Color
            v5.backgroundColor = Color_2
            v5.backgroundTransparency = v7
            v4 = createElement_10(LegacyTwoTabsBody, v5)
        end

        v3.TwoTabsBody = v4

        return createElement_9("Frame", v2, v3)
    end

    local u564 = u2.FadedBackgroundScaleDelta or 0
    v1 = u2.ScrollBarOffset or 0
    v29 = u2.ScrollBarSize or 0
    local Color_3 = if not Enabled() then
        v6.Theme.BackgroundContrast.Color
    else
        v6.Theme.BackgroundUIContrast.Color

    v16(v7)
    v18(u2.FadedBackgroundTransparency or 0)

    local createElement_11 = React.createElement
    local v30 = {
        LayoutOrder = 3,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, v11),
        BackgroundColor3 = Color_3,
        BackgroundTransparency = v19,
        BorderSizePixel = 0,
        [React.Change.AbsolutePosition] = v23,
    }
    v5 = {}
    v5.PlayerDropDown = if not v10 then
        nil
    else
        React.createElement(
            PlayerDropDown,
            {
                contentsVisible = v10,
                selectedPlayer = if not FFlagPlayerListDropDownGuardMissingRelationship then a1.dropDownPlayer else nil,
                positionY = v12,
                minPositionBoundY = -v9 + u2.DropDownScreenSidePadding,
                maxPositionBoundY = a1.screenSizeY - v9 - u2.DropDownScreenSidePadding,
            }
        )
    local createElement_13 = React.createElement
    local v31 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Visible = v10,
        Size = UDim2.new(1, 0, 1, 0),
    }
    local v32 = {}
    local createElement_14 = React.createElement
    local v33 = {
        Size = UDim2.new(1, -v1, 0, v11),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        ScrollBarImageColor3 = u2.ScrollImageColor,
        ScrollBarImageTransparency = u2.ScrollImageTransparency,
        BorderSizePixel = 0,
        ScrollBarThickness = u2.ScrollBarSize,
        VerticalScrollBarInset = Enum.ScrollBarInset.Always,
        ClipsDescendants = false,
        ScrollingEnabled = not a1.dropDownVisible,
        Selectable = false,
    }
    v33.CanvasPosition = a1.dropDownVisible and v13 or v8
    v33.ref = u15
    v33[React.Change.CanvasPosition] = v22
    v32.ScrollingFrame = createElement_14(
        "ScrollingFrame",
        v33,
        {
            OffsetUndoFrame = React.createElement(
                "Frame",
                {
                    Size = UDim2.new(1, v1 + v29, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    [React.Change.AbsoluteSize] = v20,
                },
                u188
            ),
        }
    )
    v5.ScrollingFrameClippingFrame = createElement_13("Frame", v31, v32)
    v3 = createElement_11("Frame", v30, v5)
    v4 = if not (0 < a1.gameStatsCount) then
        nil
    else
        React.createElement(
            TitleBarContainer,
            {
                layoutOrder = 2,
                showBackground = true,
                size = UDim2.new(1, 0, 0, u2.TitleBarSizeY),
                entrySizeX = a1.entrySizeX,
                contentsVisible = v10,
                backgroundTransparency = v19,
            }
        )
    local createElement_17 = React.createElement
    local v34 = {
        Position = u2.PlayerScrollListPosition,
        Size = u2.PlayerScrollListSize,
        BackgroundTransparency = 1,
        [React.Change.AbsoluteSize] = v21,
    }
    local v35 = {}
    local createElement_18 = React.createElement
    local v36 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    local v37 = {
        UIScale = React.createElement(
            "UIScale",
            {
                Scale = v14:map(function(a1) -- Line: 519; upvalues: u564 (val)
                    return 1 - u564 * a1
                end),
            }
        ),
    }
    v37.UIListLayout = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
        }
    )
    v33 = if u113 then
        React.createElement(
            "Frame",
            {
                LayoutOrder = 1,
                ClipsDescendants = true,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, u70 + 2),
            },
            {
                DismissIconFrame = React.createElement(
                    "Frame",
                    {
                        Size = UDim2.new(1, 0, 0, (u70 + 2) * 2),
                        BackgroundColor3 = Color_3,
                        BackgroundTransparency = v19,
                    },
                    {
                        DismissButton = React.createElement(
                            IconButton,
                            {
                                position = UDim2.new(0, 1, 0, 1),
                                iconSize = IconSize.Small,
                                icon = Images["icons/navigation/close"],
                                onActivated = a1.dismissPlayerList,
                            }
                        ),
                        UICorner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, 7)}
                        ),
                    }
                ),
            }
        )
    else
        React.createElement(
            "ImageLabel",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/TopRoundedRect8px.png",
                SliceScale = 0.5,
                ImageColor3 = Color_3,
                ImageTransparency = v19,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(8, 8, 24, 18),
                Size = UDim2.new(1, 0, 0, 4),
            }
        )
    v37.TopRoundedRect = v33

    if FFlagPlayerListTwoTabsOnLegacy then
        v33 = nil
    else
        v33 = false

        if 0 < a1.gameStatsCount then
            v33 = React.createElement(
                TitleBarContainer,
                {
                    layoutOrder = 2,
                    showBackground = true,
                    size = UDim2.new(1, 0, 0, u2.TitleBarSizeY),
                    entrySizeX = a1.entrySizeX,
                    contentsVisible = v10,
                    backgroundTransparency = v19,
                }
            )
        end
    end

    v37.TitleBar = v33
    v37.ScrollingFrameContainer = if FFlagPlayerListTwoTabsOnLegacy then nil else v3
    v37.TwoTabsBody = if not FFlagPlayerListTwoTabsOnLegacy then
        nil
    else
        React.createElement(
            LegacyTwoTabsBody,
            {
                layoutOrder = 2,
                titleBar = v4,
                serverBody = v3,
                isVisible = a1.isVisible,
                isDirectionalPreferred = a1.isDirectionalPreferred,
                platformBodyHeight = v11 + (0 < a1.gameStatsCount and u2.TitleBarSizeY or 0),
                backgroundColor = Color_3,
                backgroundTransparency = v19,
            }
        )
    v33 = if u113 then
        React.createElement(
            "Frame",
            {
                LayoutOrder = 4,
                ClipsDescendants = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 7),
            },
            {
                React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Position = UDim2.new(0, 0, 0, -8),
                        Size = UDim2.new(1, 0, 0, 14),
                        BackgroundColor3 = Color_3,
                        BackgroundTransparency = v19,
                    },
                    {
                        React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, 7)}
                        ),
                    }
                ),
            }
        )
    else
        React.createElement(
            "ImageLabel",
            {
                LayoutOrder = 4,
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/BottomRoundedRect8px.png",
                SliceScale = 0.5,
                ImageColor3 = Color_3,
                ImageTransparency = v19,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(8, 8, 24, 16),
                Size = UDim2.new(1, 0, 0, 4),
            }
        )
    v37.BottomRoundedRect = v33
    v35.SizeOffsetFrame = createElement_18("Frame", v36, v37)

    return createElement_17("Frame", v34, v35)
end)