-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyUserGrid
-- Decompile time: 10.64 ms

local Squads = script:FindFirstAncestor("Squads")
local dependencies = require(Squads.dependencies)
local Parent = Squads.Parent
local React = require(Parent.React)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Cryo = dependencies.Cryo
local Foundation = dependencies.Foundation
local Roact = dependencies.Roact
local useSelector = dependencies.Hooks.useSelector
local SquadState = require(Parent.SquadsCore.Enums).SquadState
local useSquadState = require(Parent.SquadsCore.Hooks).useSquadState
local useTokens = Foundation.Hooks.useTokens

require(Squads.Common.ModelTypes)

local SquadUserPartyStatus = require(Squads.Enums.SquadUserPartyStatus)
local SquadLobbyUserCard = require(script.Parent.SquadLobbyUserCard)
local SquadLobbyUpsellCard = require(script.Parent.SquadLobbyUpsellCard)
local FFlagEnableSquadRegroupExperimentationSmallScreenFix = (require(Parent.SharedFlags)).FFlagEnableSquadRegroupExperimentationSmallScreenFix

return function(a1)
    -- Line: 46
    -- upvalues: useTokens (val), useLocalUserId (val), useSquadState (val), React (val), SquadState (val), Cryo (val)
    -- upvalues: SquadUserPartyStatus (val), FFlagEnableSquadRegroupExperimentationSmallScreenFix (val)
    -- upvalues: useSelector (val), SquadLobbyUserCard (val), SquadLobbyUpsellCard (val), Roact (val)
    -- types: a1: table
    local v1 = useTokens()
    local u7 = tonumber((useLocalUserId())) or 0
    local u9 = useSquadState()
    local Medium = v1.Gap.Medium
    local XLarge = v1.Padding.XLarge
    local useMemo = React.useMemo
    local v2 = {Medium, a1.containerSize, a1.users, XLarge}
    local u22, u23, u24 = useMemo(
        function()
            -- Line: 53
            -- upvalues: a1 (val), XLarge (val), u9 (val), SquadState (upval), Cryo (upval)
            -- upvalues: SquadUserPartyStatus (upval), Medium (val)
            -- upvalues: FFlagEnableSquadRegroupExperimentationSmallScreenFix (upval)
            if a1.containerSize.Y ~= 0 and a1.containerSize.X ~= 0 then
                local v1, v2
                local v3 = a1.containerSize.X - XLarge * 2
                local v4 = v3 / a1.containerSize.Y
                local v5 = if u9 == SquadState.Active then
                    math.max(
                        #Cryo.List.filter(
                            a1.users,
                            function(a1) -- Line: 65; upvalues: SquadUserPartyStatus (upval)
                                return a1.partyStatus ~= SquadUserPartyStatus.Inactive
                            end
                        ),
                        2
                    )
                else
                    1

                if if not (v5 <= 3) then
                    false
                else
                    if not (v4 > 1.75) then false else v5 * 120 + (v5 - 1) * Medium <= v3 then
                    v1 = 1
                    v2 = v5
                elseif not (v5 <= 3) then
                    v1 = math.ceil(v5 / 2)
                    v2 = 2
                else
                    v1 = v5
                    v2 = 1
                end

                local v6 = math.min(v1, (math.clamp(math.floor((a1.containerSize.Y + Medium) / (120 + Medium)), 1, 3)))
                local v7 = if not FFlagEnableSquadRegroupExperimentationSmallScreenFix then
                    (a1.containerSize.Y + Medium) / v6 - Medium
                else
                    math.max(120, a1.containerSize.Y + Medium) / v6 - Medium

                return (Vector2.new((v3 + Medium) / v2 - Medium, v7)), v1, v2
            end

            return (Vector2.new(0, 0)), 0, 0
        end,
        v2
    )
    local u32 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 102
                return a1.Squad.UserBlocking.isBlockedByMe
            end,
            {}
        ))
    )
    local useMemo_2 = React.useMemo
    local v3 = {
        u22,
        Medium,
        u32,
        u7,
        u24,
        u23,
        a1.navigateToHomePage,
        a1.navigateToSquadInviteFriends,
        a1.onUserCardActivated,
        a1.openSquadVoiceAbuseReport,
        a1.users,
        u9,
    }
    local v4 = useMemo_2(
        function()
            -- Line: 108
            -- upvalues: u22 (val), React (upval), SquadLobbyUserCard (upval), u32 (val), a1 (val)
            -- upvalues: SquadUserPartyStatus (upval), u7 (val), u9 (val), SquadState (upval)
            -- upvalues: SquadLobbyUpsellCard (upval), u23 (val), u24 (val), Medium (val)
            if u22.X ~= 0 and u22.Y ~= 0 then
                local v1, v2, v3, v4, v5
                local v6 = {}

                local function v7(a1_2, a2, a3)
                    -- Line: 115
                    -- upvalues: React (upval), SquadLobbyUserCard (upval), u22 (upval), u32 (upval), a1 (upval)
                    return React.createElement(
                        SquadLobbyUserCard,
                        {
                            size = UDim2.fromOffset(u22.X, u22.Y),
                            isBlocked = u32[tostring(a2.userId)],
                            isConnecting = a3,
                            layoutOrder = a1_2,
                            onActivated = a1.onUserCardActivated,
                            user = a2,
                            isInExperience = a1.isInExperience,
                            openSquadVoiceAbuseReport = a1.openSquadVoiceAbuseReport,
                        }
                    )
                end

                for i, v in ipairs(a1.users) do
                    if v.partyStatus ~= SquadUserPartyStatus.Inactive then
                        if v.userId ~= u7 then
                            v3 = v.partyStatus == SquadUserPartyStatus.Connecting
                            table.insert(v6, (v7(i, v, v3)))
                        else
                            v3 = v.partyStatus == SquadUserPartyStatus.Connecting
                            table.insert(v6, (v7(0, v, v3)))
                        end
                    end
                end

                if #v6 == 1 and u9 ~= SquadState.Initializing then
                    table.insert(
                        v6,
                        (React.createElement(
                            SquadLobbyUpsellCard,
                            {
                                size = UDim2.fromOffset(u22.X, u22.Y),
                                layoutOrder = #v6 + 1,
                                navigateToHomePage = a1.navigateToHomePage,
                                navigateToSquadInviteFriends = a1.navigateToSquadInviteFriends,
                            }
                        ))
                    )
                end

                local v8 = {}

                for i2 = 1, u23 do
                    v4 = {}

                    for j = 1, u24 do
                        v1 = (i2 - 1) * u24 + j

                        if v6[v1] then
                            v2 = "Card" .. v1
                            v4[v2] = v6[v1]
                        end
                    end

                    v4.UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, Medium),
                        }
                    )
                    v5 = "Row" .. i2
                    v8[v5] = (React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 0, u22.Y),
                            LayoutOrder = i2,
                        },
                        v4
                    ))
                end

                return v8
            end

            return {}
        end,
        v3
    )
    v4.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, Medium),
        }
    )
    v4.UIPadding = React.createElement(
        "UIPadding",
        {
            PaddingBottom = a1.paddingBottom,
            PaddingLeft = UDim.new(0, XLarge),
            PaddingRight = UDim.new(0, XLarge),
        }
    )

    return Roact.createFragment(v4)
end