-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationCommon.TeamListView
-- Decompile time: 4.39 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent.Parent
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local useLayoutValues = PlayerList.Common.useLayoutValues
local useStyle = UIBlox.Core.Style.useStyle
local PlayerEntryContainer = require(Parent.Components.Container.PlayerEntryContainer)
local TeamEntryContainer = require(Parent.Components.Container.TeamEntryContainer)
local FFlagReplacePlayerIconRoduxWithSignal = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagReplacePlayerIconRoduxWithSignal
local PlayerIconInfoStore = (require(CorePackages.Workspace.Packages.PlayerIconInfoStore)).PlayerIconInfoStore

return React.memo(function(a1)
    -- Line: 57
    -- upvalues: useLayoutValues (val), useStyle (val), React (val), TeamEntryContainer (val)
    -- upvalues: FFlagReplacePlayerIconRoduxWithSignal (val), PlayerIconInfoStore (val), PlayerEntryContainer (val)
    -- types: a1: table
    local u2 = useLayoutValues()
    local u4 = useStyle()
    local u5 = {}
    u5.UIListLayout = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = if not a1.isDirectionalPreferred then nil else UDim.new(0, u2.EntryPadding),
        }
    )

    if a1.showTeamEntry then
        u5.TeamEntry = React.createElement(
            TeamEntryContainer,
            {
                layoutOrder = -1,
                size = UDim2.new(1, 0, 0, u2.TeamEntrySizeY),
                teamData = a1.teamData,
                entrySizeX = a1.entrySizeX,
                isSmallTouchDevice = a1.isSmallTouchDevice,
                isDirectionalPreferred = a1.isDirectionalPreferred,
            }
        )
    end

    if 0 < a1.teamPlayersCount then
        local u47 = 0

        if a1.isSmallTouchDevice then
            u5.BottomDiv = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0.8,
                    Size = UDim2.new(1, 0, 0, 1),
                    Position = UDim2.new(0, 0, 0, 0),
                    AnchorPoint = Vector2.new(0, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    LayoutOrder = a1.teamPlayersCount * 2,
                }
            )
        end

        a1.teamData.players.iterateData(
            function(a1_2, a2)
                -- Line: 96
                -- upvalues: u47 (ref), FFlagReplacePlayerIconRoduxWithSignal (upval), PlayerIconInfoStore (upval)
                -- upvalues: a1 (val), u5 (val), React (upval), PlayerEntryContainer (upval), u2 (val), u4 (val)
                u47 = u47 + 1
                local v1 = if not FFlagReplacePlayerIconRoduxWithSignal then
                    a1.playerIconInfos[a2]
                else
                    PlayerIconInfoStore.getPlayerIconInfoReactive(a1_2.UserId)(false)
                local v2 = a1.playerRelationships[a2]

                if v1 and v2 then
                    local v3 = "PlayerEntry_" .. tostring(a2)
                    u5[v3] = (React.createElement(
                        PlayerEntryContainer,
                        {
                            titlePlayerEntry = false,
                            size = UDim2.new(1, u2.EntryXOffset, 0, u2.PlayerEntrySizeY),
                            player = a1_2,
                            entrySizeX = a1.entrySizeX,
                            playerIconInfo = v1,
                            playerRelationship = v2,
                            setDropDownPlayerDimensionY = a1.setDropDownPlayerDimensionY,
                            registerPlayerInstance = a1.registerPlayerInstance,
                            unregisterPlayerInstance = a1.unregisterPlayerInstance,
                            setSelectedPlayerId = a1.setSelectedPlayerId,
                        }
                    ))

                    if a1.isSmallTouchDevice then
                        v3 = "TopDiv_" .. u47
                        u5[v3] = (React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 0.8,
                                Size = UDim2.new(1, 0, 0, 1),
                                Position = UDim2.new(0, 0, 0, 0),
                                AnchorPoint = Vector2.new(0, 0),
                                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                                LayoutOrder = (u47 - 1) * 2,
                            }
                        ))
                    end

                    if u47 < a1.teamPlayersCount
                        and not a1.isSmallTouchDevice
                        and not a1.isDirectionalPreferred then
                        v3 = "Divider_" .. u47
                        u5[v3] = (React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                Size = UDim2.new(1, 0, 0, 1),
                                Position = UDim2.new(0, 0, 1, 0),
                                AnchorPoint = Vector2.new(0, 1),
                                BackgroundTransparency = u4.Theme.Divider.Transparency,
                                BackgroundColor3 = u4.Theme.Divider.Color,
                                LayoutOrder = u47 * 2,
                            }
                        ))
                    end
                end
            end,
            false
        )
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
        },
        u5
    )
end)