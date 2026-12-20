-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationCommon.TeamEntryView
-- Decompile time: 11.65 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useTokens = Foundation.Hooks.useTokens
local useLayoutValues = PlayerList.Common.useLayoutValues
local useStyle = UIBlox.Core.Style.useStyle
local EntryFrameView = PlayerList.Presentation.EntryFrameView
local StatEntryContainer = require(Parent.Components.Container.StatEntryContainer)
local FFlagFontFacePlayerList = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagFontFacePlayerList
local FFlagPlayerListContrastingTeamText = PlayerList.Flags.FFlagPlayerListContrastingTeamText
local getContrastingContentStyle = PlayerList.Common.getContrastingContentStyle
local CellExtender = require(Parent_2.Presentation.CellExtender)

return React.memo(function(a1)
    -- Line: 57
    -- upvalues: useLayoutValues (val), useStyle (val), FFlagFontFacePlayerList (val)
    -- upvalues: FFlagPlayerListContrastingTeamText (val), useTokens (val), normalizeFontFace (val), Enabled (val)
    -- upvalues: getContrastingContentStyle (val), React (val), SignalsReact (val), StatEntryContainer (val)
    -- upvalues: EntryFrameView (val), CellExtender (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local u2 = useLayoutValues()
    local u4 = useStyle()
    local v5 = if FFlagFontFacePlayerList then
        useTokens()
    else
        if not FFlagPlayerListContrastingTeamText then nil else useTokens()
    local u13 = a1.isSmallTouchDevice or false
    local u15 = a1.isDirectionalPreferred or false
    local TextEmphasis = u4.Theme.TextEmphasis
    local TeamNameTextSize = u2.TeamNameTextSize
    local Font = if not FFlagFontFacePlayerList then
        u4.Font.CaptionHeader.Font
    else
        normalizeFontFace(v5.Typography.CaptionLarge.Font)

    if u15 then
        TextEmphasis = u2.DefaultTextStyle
        TeamNameTextSize = u2.PlayerNameTextSize
        Font = if not FFlagFontFacePlayerList then
            u2.TeamEntryFont
        else
            normalizeFontFace(u2.TeamEntryFont)
    end

    if FFlagPlayerListContrastingTeamText then
        local Settings = u4.Settings
        v1 = getContrastingContentStyle(
            a1.teamColor,
            if not u13 then if not u15 then u2.TeamEntryBackgroundTransparency else if not u2.BackgroundStyle then 0 else u2.BackgroundStyle.Default.Transparency else 0.5,
            {
                Color3 = if not Enabled() then
                    u4.Theme.BackgroundContrast.Color
                else
                    u4.Theme.BackgroundUIContrast.Color,
                Transparency = (u2.OverrideBackgroundTransparency or 0) * Settings.PreferredTransparency,
            },
            v5.DarkMode.Content.Emphasis,
            v5.LightMode.Content.Emphasis
        )
        TextEmphasis = {
            Color = v1.Color3,
            Transparency = v1.Transparency,
            StrokeColor = TextEmphasis.StrokeColor,
            StrokeTransparency = TextEmphasis.StrokeTransparency,
        }
    end

    local useMemo = React.useMemo
    local v6 = {u13, u15, a1.teamColor, u4, u2}
    local v7 = useMemo(
        function()
            -- Line: 105
            -- upvalues: u13 (val), u4 (val), a1 (val), FFlagPlayerListContrastingTeamText (upval), u15 (val), u2 (val)
            if u13 then
                local Settings = u4.Settings
                return {
                    Color = a1.teamColor,
                    Transparency = if not FFlagPlayerListContrastingTeamText then
                        Settings.PreferredTransparency * 0.5
                    else
                        0.5,
                }
            end

            if u15 then
                return {
                    Color = a1.teamColor,
                    Transparency = if not u2.BackgroundStyle then
                        0
                    else
                        u2.BackgroundStyle.Default.Transparency,
                }
            end

            local v1 = {Color = a1.teamColor}
            local TeamEntryBackgroundTransparency = if not FFlagPlayerListContrastingTeamText then
                u2.TeamEntryBackgroundTransparency * u4.Settings.PreferredTransparency
            else
                u2.TeamEntryBackgroundTransparency
            v1.Transparency = TeamEntryBackgroundTransparency

            return v1
        end,
        v6
    )
    local v8 = {Transparency = 1, Color = Color3.new(1, 1, 1)}
    local MaxLeaderstats = u2.MaxLeaderstats
    v1 = SignalsReact.useSignalState(a1.gameStats.getAllData)

    if u13 then
        local v9
        v2 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        local createElement_2 = React.createElement
        local v10 = {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, u2.PlayerNameSizeXMobile, 1, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = if not FFlagFontFacePlayerList then Font else nil,
            FontFace = if not FFlagFontFacePlayerList then nil else Font,
            TextSize = TeamNameTextSize,
            TextColor3 = TextEmphasis.Color,
            TextStrokeTransparency = TextEmphasis.StrokeTransparency,
            TextStrokeColor3 = TextEmphasis.StrokeColor,
            Text = a1.teamName,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }
        v3 = {}
        local createElement_3 = React.createElement
        v4 = {PaddingLeft = UDim.new(0, u2.TeamEntryTextPaddingMobile)}
        v3.UIPadding = createElement_3("UIPadding", v4)
        v2.NameFrame = createElement_2("TextLabel", v10, v3)

        for k, n in v1 do
            if not (MaxLeaderstats < n.order(false)) then
                v9 = a1.teamStats.getData(k, false)
                v4 = "GameStat_" .. k
                v2[v4] = (React.createElement(
                    StatEntryContainer,
                    {
                        isTeamEntry = true,
                        showStatTitle = false,
                        statName = k,
                        stat = v9,
                        textStyle = TextEmphasis,
                    }
                ))
            end
        end

        return React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                LayoutOrder = a1.layoutOrder,
                Size = a1.size,
                BackgroundColor3 = v7.Color,
                BackgroundTransparency = v7.Transparency,
            },
            v2
        )
    end

    v2 = {}
    local v11 = nil

    if u15 then
        v11 = UDim.new(0, u2.PlayerEntryPadding)
    end

    v2.UIListLayout = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = v11,
        }
    )
    local createElement_7 = React.createElement
    v3 = {
        LayoutOrder = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, a1.entrySizeX, 0, u2.TeamEntrySizeY),
    }
    local v12 = {
        Shadow = React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Image = u2.ShadowImage,
                Position = UDim2.new(0, -u2.ShadowSize, 0, 0),
                Size = UDim2.new(1, u2.ShadowSize * 2, 1, u2.ShadowSize),
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = u2.ShadowSliceRect,
                Visible = u15,
            }
        ),
    }
    local createElement_9 = React.createElement
    local v13 = {
        isTeamFrame = true,
        doubleOverlay = false,
        size = UDim2.new(0, a1.entrySizeX, 0, u2.TeamEntrySizeY),
        backgroundStyle = v7,
        overlayStyle = v8,
    }
    v12.BGFrame = createElement_9(
        EntryFrameView,
        v13,
        {
            TeamName = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Font = if not FFlagFontFacePlayerList then Font else nil,
                    FontFace = if not FFlagFontFacePlayerList then nil else Font,
                    TextSize = TeamNameTextSize,
                    TextColor3 = TextEmphasis.Color,
                    TextStrokeTransparency = TextEmphasis.StrokeTransparency,
                    TextStrokeColor3 = TextEmphasis.StrokeColor,
                    Text = a1.teamName,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                },
                {
                    React.createElement(
                        "UIPadding",
                        {PaddingLeft = UDim.new(0, u2.TeamEntryTextPadding)}
                    ),
                }
            ),
        }
    )
    v2.NameFrame = createElement_7("Frame", v3, v12)

    for i, j in v1 do
        if not (MaxLeaderstats < j.order(false)) then
            v4 = a1.teamStats.getData(i, false)
            v13 = "GameStat_" .. i
            v2[v13] = (React.createElement(
                StatEntryContainer,
                {
                    isTeamEntry = true,
                    showStatTitle = false,
                    doubleOverlay = false,
                    statName = i,
                    stat = v4,
                    backgroundStyle = v7,
                    overlayStyle = v8,
                    textStyle = TextEmphasis,
                }
            ))
        end
    end

    if not u15 then
        v2.BackgroundExtender = React.createElement(
            CellExtender,
            {
                layoutOrder = 100,
                doubleOverlay = false,
                size = UDim2.new(0, u2.ExtraContainerPadding, 1, 0),
                backgroundStyle = v7,
                overlayStyle = v8,
            }
        )
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = a1.size,
            BackgroundColor3 = Color3.new(1, 1, 1),
            LayoutOrder = a1.layoutOrder,
        },
        v2
    )
end)