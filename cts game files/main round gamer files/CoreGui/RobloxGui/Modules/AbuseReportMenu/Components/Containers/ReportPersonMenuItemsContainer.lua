-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.Containers.ReportPersonMenuItemsContainer
-- Decompile time: 6.05 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local getMenuItemsFromConfigs = require(AbuseReportMenu.MenuConfigs.getMenuItemsFromConfigs)
local getMenuItemSizings = require(AbuseReportMenu.Utility.getMenuItemSizings)

require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local ReportPlayerMenuItemConfigList = require(AbuseReportMenu.MenuConfigs.Players.ReportPlayerMenuItemConfigList)
local reportPersonUIStateReducer = require(AbuseReportMenu.Reducers.reportPersonUIStateReducer)
local handlePreselectedPlayer = require(AbuseReportMenu.Utility.handlePreselectedPlayer)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

require(RobloxGui.Modules.VoiceChat.VoiceUsersByProximity)

local Constants_2 = require(CorePackages.Workspace.Packages.VoiceChatCore).Constants
local PlayerMenuActions = Constants.PlayerMenuActions
local u81 = game:DefineFastFlag("PreselectedPlayerReportBugfix", false)

local function alphabeticalSort(a1, a2) -- Line: 31
    return (a1.Name:lower()) < a2.Name:lower()
end

return function(a1)
    -- Line: 35
    -- upvalues: getMenuItemSizings (val), React (val), reportPersonUIStateReducer (val), Constants (val), u81 (val)
    -- upvalues: default (val), Constants_2 (val), handlePreselectedPlayer (val), PlayerMenuActions (val)
    -- upvalues: alphabeticalSort (val), Players (val), Cryo (val), getMenuItemsFromConfigs (val)
    -- upvalues: ReportPlayerMenuItemConfigList (val)
    -- types: a1: table
    local v1 = getMenuItemSizings()
    local u8, u9 = React.useReducer(reportPersonUIStateReducer, Constants.InitPersonUIState)
    local useEffect = React.useEffect
    local v2 = {a1.utilityProps.isReportTabVisible}

    useEffect(
        function()
            -- Line: 39
            -- upvalues: a1 (val), Constants (upval), u81 (upval), default (upval), Constants_2 (upval)
            -- upvalues: handlePreselectedPlayer (upval), u9 (val), PlayerMenuActions (upval)
            if a1.utilityProps.isReportTabVisible ~= true then
                return
            end

            a1.utilityProps.analyticsDispatch({type = Constants.AnalyticsActions.SwitchToPersonInitialSelections})

            if u81 then
                local v1 = default:UserVoiceEnabled()
                    and (default:GetVoiceJoinProgress()) ~= Constants_2.VOICE_JOIN_PROGRESS.Suspended

                if not v1 then
                    if a1.utilityProps.preselectedPlayer then
                        handlePreselectedPlayer(a1.utilityProps.preselectedPlayer, false, u9, a1.utilityProps.analyticsDispatch)
                    end

                    u9({enabled = false, type = PlayerMenuActions.SetVoiceEnabled})

                    return
                end
            end

            ;((default:asyncInit()):andThen(function()
                -- Line: 67
                -- upvalues: a1 (upval), handlePreselectedPlayer (upval), u9 (upval), PlayerMenuActions (upval)
                if a1.utilityProps.preselectedPlayer then
                    handlePreselectedPlayer(a1.utilityProps.preselectedPlayer, true, u9, a1.utilityProps.analyticsDispatch)
                end

                u9({enabled = true, type = PlayerMenuActions.SetVoiceEnabled})
            end)):catch(function() -- Line: 81; upvalues: a1 (upval), handlePreselectedPlayer (upval), u9 (upval)
                if a1.utilityProps.preselectedPlayer then
                    handlePreselectedPlayer(a1.utilityProps.preselectedPlayer, false, u9, a1.utilityProps.analyticsDispatch)
                end
            end)
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {
        u8.methodOfAbuse,
        u8.isVoiceEnabled,
        a1.utilityProps.isReportTabVisible,
        u8.preselectedPlayer,
    }

    useEffect_2(
        function()
            -- Line: 96
            -- upvalues: u8 (val), Constants (upval), default (upval), alphabeticalSort (upval), Players (upval)
            -- upvalues: Cryo (upval), u9 (val), PlayerMenuActions (upval)
            local v1 = {}

            if u8.methodOfAbuse == Constants.AbuseMethods.VoiceChat then
                for k, v in pairs((default:getRecentUsersInteractionData())) do
                    table.insert(v1, v.player)
                end

                table.sort(v1, alphabeticalSort)
            elseif u8.methodOfAbuse == Constants.AbuseMethods.TextChat
                or u8.methodOfAbuse == Constants.AbuseMethods.Other
                or u8.methodOfAbuse == Constants.AbuseMethods.Avatar
                or u8.methodOfAbuse == nil then
                table.sort(Players:GetPlayers(), alphabeticalSort)
            end

            local u57 = false
            local u58 = false
            v1 = Cryo.List.filter(
                v1,
                function(a1) -- Line: 175; upvalues: u8 (upval), u57 (ref), u58 (ref), Players (upval)
                    if u8.preselectedPlayer and a1.UserId == u8.preselectedPlayer.UserId then
                        u57 = true
                    end

                    if u8.allegedAbuser and a1.UserId == u8.allegedAbuserId then
                        u58 = true
                    end

                    local v1 = false

                    if a1 ~= Players.LocalPlayer then
                        v1 = 0 < a1.UserId
                    end

                    return v1
                end
            )

            u9({type = PlayerMenuActions.UpdatePlayerNameMap, playerObjects = v1})

            if not u8.preselectedPlayer then
                if not u58 then
                    u9({type = Constants.PlayerMenuActions.UpdateAbuser})
                end
            elseif u57 then
                u9({
                    type = Constants.PlayerMenuActions.UpdateAbuser,
                    abuseId = u8.preselectedPlayer.UserId,
                    abuser = u8.preselectedPlayer,
                })

                u9({type = Constants.PlayerMenuActions.SetPreselectedPlayer})
            elseif not u58 then
                u9({type = Constants.PlayerMenuActions.UpdateAbuser})
            end
        end,
        v2
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            MenuItems = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                (Cryo.Dictionary.join(
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, v1.ItemPadding),
                            }
                        ),
                    },
                    (getMenuItemsFromConfigs(u8, u9, a1.utilityProps, ReportPlayerMenuItemConfigList, a1.isSmallPortraitViewport))
                ))
            ),
        }
    )
end