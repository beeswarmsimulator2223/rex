-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationCommon.PlayerEntryView
-- Decompile time: 20.53 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Parent_2 = script.Parent
local Parent_3 = Parent_2.Parent
local Parent = Parent_3.Parent
local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local InExperienceCapabilities = require(CorePackages.Workspace.Packages.InExperienceCapabilities).InExperienceCapabilities
local SharedFlags = CorePackages.Workspace.Packages.SharedFlags
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)
require(CorePackages.Workspace.Packages.PlayerIconInfoStore)

local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local useLayoutValues = PlayerList.Common.useLayoutValues
local useStyle = UIBlox.Core.Style.useStyle
local Foundation = require(CorePackages.Packages.Foundation)
local ControlState = Foundation.Enums.ControlState
local View = Foundation.View
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useTokens = Foundation.Hooks.useTokens
local EntryFrameView = PlayerList.Presentation.EntryFrameView
local StatEntryContainer = require(Parent.Components.Container.StatEntryContainer)
local CellExtender = require(Parent_3.Presentation.CellExtender)
local PlayerIcon = require(Parent_2.PlayerIcon)
local PlayerNameTag = require(Parent_3.Presentation.PlayerNameTag)
local Constants = PlayerList.Common.Constants
local GetFFlagGateLeaderboardPlayerDropdownViaGUAC = require(SharedFlags).GetFFlagGateLeaderboardPlayerDropdownViaGUAC
local u104 = {Transparency = 1}
u104.Color = Color3.new(1, 1, 1)
local u114 = React.memo(function(a1)
    -- Line: 106
    -- upvalues: React (val), PlayerIcon (val), PlayerNameTag (val)
    -- types: a1: table
    return React.createElement(
        React.Fragment,
        {},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, a1.layoutValues.InitalPlayerEntryPadding),
                }
            ),
            InitalPadding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, a1.layoutValues.InitalPlayerEntryPadding),
                }
            ),
            PlayerIcon = React.createElement(
                PlayerIcon,
                {
                    layoutOrder = 1,
                    player = a1.player,
                    playerIconInfo = a1.playerIconInfo,
                    playerRelationship = a1.playerRelationship,
                }
            ),
            PlayerName = React.createElement(
                PlayerNameTag,
                {
                    layoutOrder = 3,
                    player = a1.player,
                    isTitleEntry = a1.titlePlayerEntry,
                    isHovered = a1.isHovered,
                    textStyle = a1.textStyle,
                    textFont = a1.playerNameFont,
                }
            ),
        }
    )
end)
local u119 = React.memo(function(a1)
    -- Line: 159
    -- upvalues: React (val), u114 (ref), EntryFrameView (val), SignalsReact (val), Signals (val)
    -- upvalues: StatEntryContainer (val), Cryo (val), CellExtender (val)
    -- types: a1: table
    local v1
    local v2 = a1.isSmallTouchDevice or false
    local v3 = a1.isDirectionalPreferred or false
    local layoutValues = a1.layoutValues
    local textStyle = a1.textStyle
    local playerNameFont = a1.playerNameFont
    local isHovered = a1.isHovered
    local backgroundStyle = a1.backgroundStyle
    local overlayStyle = a1.overlayStyle
    local isPressed = a1.isPressed
    local gameStats = a1.gameStats
    local playerStats = a1.playerStats
    local v4 = {}
    local v5 = {
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }

    if v3 then
        v5.Padding = UDim.new(0, layoutValues.PlayerEntryPadding)
    end

    v4.Layout = React.createElement("UIListLayout", v5)
    local v6 = React.createElement(
        u114,
        {
            player = a1.player,
            playerIconInfo = a1.playerIconInfo,
            playerRelationship = a1.playerRelationship,
            titlePlayerEntry = a1.titlePlayerEntry,
            isHovered = isHovered,
            textStyle = textStyle,
            playerNameFont = playerNameFont,
            layoutValues = layoutValues,
        }
    )
    local v7 = {LayoutOrder = 0, BackgroundTransparency = 1}

    if not v2 then
        v7.Size = UDim2.new(0, a1.entrySizeX, 0, layoutValues.PlayerEntrySizeY)
    else
        v7.Size = UDim2.new(0, layoutValues.PlayerNameSizeXMobile, 0, layoutValues.PlayerEntrySizeY)
    end

    v4.NameFrame = React.createElement("Frame", v7, v6)

    if v3 then
        v4.NameFrame = React.createElement(
            "Frame",
            v7,
            {
                Shadow = React.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        Image = layoutValues.ShadowImage,
                        Position = UDim2.new(0, -layoutValues.ShadowSize, 0, 0),
                        Size = UDim2.new(1, layoutValues.ShadowSize * 2, 1, layoutValues.ShadowSize),
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = layoutValues.ShadowSliceRect,
                        Visible = v3,
                    }
                ),
                BackgroundFrame = React.createElement(EntryFrameView, a1.backgroundFrameProps, v6),
            }
        )
    end

    local MaxLeaderstats = layoutValues.MaxLeaderstats
    local v8 = {
        isTeamEntry = false,
        showStatTitle = a1.titlePlayerEntry and v3,
        textStyle = textStyle,
    }

    if v3 then
        v8.backgroundStyle = backgroundStyle
        v8.overlayStyle = overlayStyle
        v8.doubleOverlay = isPressed
    end

    local v9 = SignalsReact.useSignalState(
        Signals.createComputed(function(a1) -- Line: 246; upvalues: gameStats (val)
            if gameStats then
                return (gameStats.getAllData(a1))
            end

            return {}
        end)
    )
    local v10 = SignalsReact.useSignalState(
        Signals.createComputed(function(a1) -- Line: 250; upvalues: playerStats (val)
            if playerStats then
                return (playerStats.getAllData(a1))
            end

            return {}
        end)
    )

    for i, j in v9 do
        if not (MaxLeaderstats < j.order(false)) then
            v1 = "GameStat_" .. i
            v4[v1] = (React.createElement(
                StatEntryContainer,
                Cryo.Dictionary.join(
                    v8,
                    {statName = i, stat = v10[i]}
                )
            ))
        end
    end

    if not v2 and not v3 then
        v4.BackgroundExtender = React.createElement(
            CellExtender,
            {
                layoutOrder = 100,
                size = UDim2.new(0, layoutValues.ExtraContainerPadding, 1, 0),
                backgroundStyle = {Transparency = 1, Color = Color3.new(1, 1, 1)},
                overlayStyle = {Transparency = 1, Color = Color3.new(1, 1, 1)},
                doubleOverlay = isPressed,
            }
        )
    end

    return React.createElement(
        React.Fragment,
        {},
        v4
    )
end)

return (React.memo(function(a1)
    -- Line: 289
    -- upvalues: SignalsReact (val), Signals (val), React (val), Enabled (val), useLayoutValues (val), useStyle (val)
    -- upvalues: useTokens (val), Players (val), Constants (val), GetFFlagGateLeaderboardPlayerDropdownViaGUAC (val)
    -- upvalues: InExperienceCapabilities (val), ControlState (val), u104 (val), normalizeFontFace (val), View (val)
    -- upvalues: u119 (ref), EntryFrameView (val), Cryo (val)
    -- types: a1: table
    local u7 = SignalsReact.useSignalBinding(
        Signals.createComputed(function(a1_2) -- Line: 291; upvalues: a1 (val)
            return a1.playerData.order(a1_2) * 2 - 1
        end)
    )
    local useMemo = React.useMemo
    local v1 = {a1.layoutOrder, u7}
    local v2 = useMemo(
        function() -- Line: 295; upvalues: a1 (val), u7 (val)
            if a1.layoutOrder then
                return a1.layoutOrder
            end

            return u7
        end,
        v1
    )
    local u18, u19 = React.useState(false)
    local u23, u24 = React.useState(false)
    local u28 = React.useRef(nil)
    local u30 = Enabled()
    local u32 = useLayoutValues()
    local u34 = useStyle()
    local u36 = useTokens()
    local size = if not a1.size then
        UDim2.new(1, u32.EntryXOffset, 0, u32.PlayerEntrySizeY)
    else
        a1.size
    local isSmallTouchDevice = a1.isSmallTouchDevice
    local IsTenFoot = u32.IsTenFoot
    local u53 = a1.player == Players.LocalPlayer
    local useCallback = React.useCallback
    local v3 = {
        a1.dropdownOpen,
        a1.selectedPlayer,
        a1.player,
        a1.openDropdown,
        a1.closeDropdown,
        a1.setDropDownPlayerDimensionY,
        a1.titlePlayerEntry,
        a1.setSelectedPlayerId,
        u28.current,
    }
    local u70 = useCallback(
        function()
            -- Line: 315
            -- upvalues: a1 (val), Constants (upval), GetFFlagGateLeaderboardPlayerDropdownViaGUAC (upval)
            -- upvalues: InExperienceCapabilities (upval), u28 (val)
            if a1.openDropdown and a1.closeDropdown then
                local v1

                if a1.dropdownOpen and a1.selectedPlayer == a1.player then
                    a1.closeDropdown()
                    return
                end

                if a1.setSelectedPlayerId then
                    if not a1.titlePlayerEntry then
                        a1.setSelectedPlayerId(a1.player.UserId)
                    else
                        a1.setSelectedPlayerId(Constants.SELECTED_TITLE_PLAYER_ID)
                    end
                end

                if not GetFFlagGateLeaderboardPlayerDropdownViaGUAC() then
                    a1.openDropdown(a1.player)

                    if u28.current then
                        v1 = Vector2.new(u28.current.AbsolutePosition.Y, u28.current.AbsoluteSize.Y)

                        if a1.setDropDownPlayerDimensionY then
                            a1.setDropDownPlayerDimensionY(v1)
                        end
                    end

                    return
                end

                if InExperienceCapabilities.canViewPlayerDropdownInLeaderboard then
                    a1.openDropdown(a1.player)

                    if u28.current then
                        v1 = Vector2.new(u28.current.AbsolutePosition.Y, u28.current.AbsoluteSize.Y)

                        if a1.setDropDownPlayerDimensionY then
                            a1.setDropDownPlayerDimensionY(v1)
                        end
                    end
                end
            end
        end,
        v3
    )
    local u79 = React.useCallback(
        function(a1) -- Line: 354; upvalues: ControlState (upval), u24 (val), u19 (val)
            if a1 ~= ControlState.Pressed and a1 ~= ControlState.SelectedPressed then
                if a1 ~= ControlState.Hover and a1 ~= ControlState.Selected then
                    if a1 == ControlState.Default then
                        u19(false)
                        u24(false)
                    end

                    return
                end

                u19(true)

                return
            end

            u24(true)
        end,
        {}
    )
    local v4 = {u30, IsTenFoot}
    local u91 = React.useMemo(
        function() -- Line: 365; upvalues: u30 (val), u34 (val)
            local Color = if not u30 then
                u34.Theme.BackgroundContrast.Color
            else
                u34.Theme.BackgroundUIContrast.Color
            return {Transparency = 1, Color = Color}
        end,
        v4
    )
    local v5 = {u32}
    local u98 = React.useMemo(
        function() -- Line: 375; upvalues: u32 (val)
            return {Transparency = 0.8, Color = u32.RowHoverColor}
        end,
        v5
    )
    local v6 = {u32}
    local u104_2 = React.useMemo(
        function() -- Line: 382; upvalues: u32 (val)
            return {Transparency = 0.8, Color = u32.RowDefaultColor}
        end,
        v6
    )
    local useCallback_3 = React.useCallback
    local v7 = {
        u91,
        isSmallTouchDevice,
        a1.dropdownOpen,
        a1.selectedPlayer,
        a1.player,
        a1.titlePlayerEntry,
        u18,
        u23,
    }
    v5 = useCallback_3(
        function()
            -- Line: 390
            -- upvalues: isSmallTouchDevice (val), u18 (val), u23 (val), u98 (val), u104_2 (val), IsTenFoot (val)
            -- upvalues: u91 (val), a1 (val), u32 (val)
            if isSmallTouchDevice then
                return (u18 or u23) and u98 or u104_2
            end

            if not IsTenFoot then
                return u91
            end

            local dropdownOpen = a1.dropdownOpen and a1.selectedPlayer == a1.player
            local v1 = u18

            if a1.titlePlayerEntry and u32.BackgroundStyle then
                if v1 and u32.BackgroundStyle.HoveredTitle then
                    return u32.BackgroundStyle.HoveredTitle
                end

                if u32.BackgroundStyle.Title then
                    return u32.BackgroundStyle.Title
                end
            end

            if dropdownOpen and u32.BackgroundStyle and u32.BackgroundStyle.Selected then
                return u32.BackgroundStyle.Selected or u32.BackgroundStyle.Default
            end

            if v1 and u32.BackgroundStyle and u32.BackgroundStyle.Hovered then
                return u32.BackgroundStyle.Hovered
            end

            if u32.BackgroundStyle and u32.BackgroundStyle.Default then
                return u32.BackgroundStyle.Default
            end

            return u91
        end,
        v7
    )
    local v8 = {u18, u53, IsTenFoot, u32, u34}
    v6 = React.useCallback(
        function() -- Line: 435; upvalues: IsTenFoot (val), u18 (val), u32 (val), u53 (val), u34 (val)
            if IsTenFoot then
                if u18 then
                    return u32.HoveredTextStyle, u32.PlayerNameTextSize
                end

                return u32.DefaultTextStyle, u32.PlayerNameTextSize
            end

            if u53 then
                return u34.Theme.TextEmphasis, u32.PlayerNameTextSize
            end

            return u34.Theme.TextDefault, u32.PlayerNameTextSize
        end,
        v8
    )
    local useCallback_5 = React.useCallback
    local v9 = {
        u18,
        u23,
        a1.dropdownOpen,
        a1.selectedPlayer,
        a1.player,
        u34,
        IsTenFoot,
    }
    v7 = useCallback_5(
        function() -- Line: 456; upvalues: IsTenFoot (val), a1 (val), u23 (val), u34 (val), u18 (val), u104 (upval)
            if not IsTenFoot then
                local dropdownOpen = a1.dropdownOpen and a1.selectedPlayer == a1.player

                if u23 or dropdownOpen then
                    return u34.Theme.BackgroundOnPress
                end

                if u18 then
                    return u34.Theme.BackgroundOnHover
                end
            end

            return u104
        end,
        v9
    )
    local v10 = {isSmallTouchDevice, IsTenFoot, u53, u34, u32, u36}
    local u158 = React.useMemo(
        function()
            -- Line: 479
            -- upvalues: isSmallTouchDevice (val), u53 (val), u34 (val), normalizeFontFace (upval), u36 (val), u32 (val)
            -- upvalues: IsTenFoot (val), a1 (val)
            if isSmallTouchDevice then
                if u53 then
                    return {
                        Font = u34.Font.CaptionHeader.Font,
                        FontFace = normalizeFontFace(u36.Typography.CaptionMedium.Font),
                        Size = u32.PlayerNameTextSize,
                        MinSize = u32.PlayerNameTextSize,
                    }
                end

                return {
                    Font = u34.Font.CaptionBody.Font,
                    FontFace = normalizeFontFace(u36.Typography.BodySmall.Font),
                    Size = u32.PlayerNameTextSize,
                    MinSize = u32.PlayerNameTextSize,
                }
            end

            if IsTenFoot then
                if a1.titlePlayerEntry then
                    return {
                        Font = u32.TitlePlayerEntryFont,
                        FontFace = normalizeFontFace(u32.TitlePlayerEntryFont),
                        Size = u32.PlayerNameTextSize,
                        MinSize = u32.PlayerNameTextSize,
                    }
                end

                return {
                    Font = u32.PlayerEntryFont,
                    FontFace = normalizeFontFace(u32.PlayerEntryFont),
                    Size = u32.PlayerNameTextSize,
                    MinSize = u32.PlayerNameTextSize,
                }
            end

            if u53 then
                return {
                    Font = u34.Font.CaptionHeader.Font,
                    FontFace = normalizeFontFace(u36.Typography.CaptionMedium.Font),
                    Size = u34.Font.CaptionHeader.RelativeSize * u34.Font.BaseSize,
                    MinSize = u34.Font.Footer.RelativeMinSize * u34.Font.BaseSize,
                }
            end

            return {
                Font = u34.Font.CaptionBody.Font,
                FontFace = normalizeFontFace(u36.Typography.BodySmall.Font),
                Size = u34.Font.CaptionBody.RelativeSize * u34.Font.BaseSize,
                MinSize = u34.Font.Footer.RelativeMinSize * u34.Font.BaseSize,
            }
        end,
        v10
    )
    local u160 = v5()
    local u162 = v6()
    local u164 = v7()
    local useMemo_6 = React.useMemo
    local v11 = {a1.entrySizeX, u32.PlayerEntrySizeY, u160, u164, u23, u70, u79}
    local u176 = useMemo_6(
        function()
            -- Line: 535
            -- upvalues: a1 (val), u32 (val), u160 (val), u164 (val), u23 (val), u70 (val), u79 (val)
            return {
                isTeamFrame = false,
                size = UDim2.new(0, a1.entrySizeX, 0, u32.PlayerEntrySizeY),
                backgroundStyle = u160,
                overlayStyle = u164,
                doubleOverlay = u23,
                onActivated = u70,
                onStateChanged = u79,
            }
        end,
        v11
    )
    local useMemo_7 = React.useMemo
    local v12 = {
        isSmallTouchDevice,
        IsTenFoot,
        u32,
        u162,
        u158,
        u18,
        u160,
        u164,
        u23,
        a1.player,
        a1.playerIconInfo,
        a1.playerRelationship,
        a1.titlePlayerEntry,
        a1.entrySizeX,
        a1.playerData.stats,
        a1.gameStats,
        u176,
    }
    local v13 = useMemo_7(
        function()
            -- Line: 556
            -- upvalues: isSmallTouchDevice (val), IsTenFoot (val), u32 (val), u162 (val), u158 (val), u18 (val)
            -- upvalues: u160 (val), u164 (val), u23 (val), a1 (val), u176 (val)
            return {
                isSmallTouchDevice = isSmallTouchDevice,
                isDirectionalPreferred = IsTenFoot,
                layoutValues = u32,
                textStyle = u162,
                playerNameFont = u158,
                isHovered = u18,
                backgroundStyle = u160,
                overlayStyle = u164,
                isPressed = u23,
                player = a1.player,
                playerIconInfo = a1.playerIconInfo,
                playerRelationship = a1.playerRelationship,
                titlePlayerEntry = a1.titlePlayerEntry,
                entrySizeX = a1.entrySizeX,
                gameStats = a1.gameStats,
                playerStats = a1.playerData.stats,
                backgroundFrameProps = u176,
            }
        end,
        v12
    )
    local useEffect = React.useEffect
    local v14 = {a1.unregisterPlayerInstance, a1.player}

    useEffect(
        function() -- Line: 596; upvalues: a1 (val)
            return function() -- Line: 597; upvalues: a1 (upval)
                if a1.unregisterPlayerInstance then
                    a1.unregisterPlayerInstance(a1.player.UserId)
                end
            end
        end,
        v14
    )

    local useCallback_6 = React.useCallback
    v14 = {a1.player, a1.playerData, a1.registerPlayerInstance}
    v11 = useCallback_6(
        function(a1_2) -- Line: 604; upvalues: a1 (val), u28 (val); types: a1_2: userdata?
            if a1.registerPlayerInstance then
                a1.registerPlayerInstance(a1.player.UserId, a1_2, a1.playerData.order)
            end

            u28.current = a1_2
        end,
        v14
    )

    if isSmallTouchDevice then
        return React.createElement(
            View,
            {
                AutoButtonColor = false,
                BorderSizePixel = 0,
                Image = "",
                Size = size,
                BackgroundColor3 = u160.Color,
                BackgroundTransparency = u160.Transparency,
                LayoutOrder = v2,
                ref = v11,
                onActivated = u70,
                onStateChanged = u79,
            },
            {
                ChildrenFrame = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.new(0, 0, 0, 0),
                    },
                    React.createElement(u119, v13)
                ),
            }
        )
    end

    if IsTenFoot then
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = size, LayoutOrder = v2, ref = v11},
            React.createElement(u119, v13)
        )
    end

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = v2, ref = v11},
        {
            PlayerEntryContentFrame = React.createElement(
                EntryFrameView,
                Cryo.Dictionary.join(
                    u176,
                    {size = UDim2.new(1, 0, 0, u32.PlayerEntrySizeY)}
                ),
                React.createElement(u119, v13)
            ),
        }
    )
end))