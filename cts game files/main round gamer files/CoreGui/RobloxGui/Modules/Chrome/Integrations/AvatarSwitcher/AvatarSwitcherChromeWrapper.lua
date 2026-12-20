-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.AvatarSwitcher.AvatarSwitcherChromeWrapper
-- Decompile time: 5.17 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local React = require(CorePackages.Packages.React)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local Signals = require(CorePackages.Packages.Signals)
local useEventConnection = ReactUtils.useEventConnection
local Foundation = require(CorePackages.Packages.Foundation)
local Service = require(Chrome.Service)
local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local closeWindowBesideSideSheet = require(Chrome.Integrations.closeWindowBesideSideSheet)

require(Chrome.ChromeShared.Service.WindowSizeSignal)

local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local AvatarSwitcherContainer = require(CorePackages.Workspace.Packages.AvatarSwitcher).Components.AvatarSwitcherContainer
local FFlagAvatarWorkshopReplacesAvatarSwitcher = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAvatarWorkshopReplacesAvatarSwitcher
local AvatarWorkshopWindow = if not FFlagAvatarWorkshopReplacesAvatarSwitcher then
    nil
else
    require(CorePackages.Workspace.Packages.AvatarWorkshop).Components.AvatarWorkshopWindow

local function shouldUseVerticalLayout(a1) -- Line: 39; types: a1: Vector2
    return a1.X.Offset / a1.Y.Offset < 1.2
end

return function(a1)
    -- Line: 49
    -- upvalues: React (val), RobloxGui (val), GuiService (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: InExperienceSideSheet (val), useEventConnection (val), ViewportUtil (val), Signals (val)
    -- upvalues: FFlagAvatarWorkshopReplacesAvatarSwitcher (val), AvatarWorkshopWindow (val), Foundation (val)
    -- upvalues: closeWindowBesideSideSheet (val), Constants (val), Service (val), AvatarSwitcherContainer (val)
    -- types: a1: table
    local u23
    local windowSize = a1.windowSize
    local useState = React.useState
    local v1 = windowSize:get()
    local v2, u18 = useState(v1.X.Offset / v1.Y.Offset < 1.2)
    v1, u23 = React.useState(false)
    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
    local useCallback = React.useCallback
    local v3 = {windowSize, a1.maxWindowWidth, a1.maxWindowHeight, v1}
    local u40 = useCallback(
        function(a1_2)
            -- Line: 57
            -- upvalues: GuiService (upval), FFlagKeepSideSheetOpenBesideMenu (upval), InExperienceSideSheet (upval)
            -- upvalues: windowSize (val), u23 (val), a1 (val)
            -- types: a1_2: userdata
            local v1
            local Y_2 = GuiService.TopbarInset.Max.Y

            if FFlagKeepSideSheetOpenBesideMenu then
                v1 = InExperienceSideSheet.getBesideSideSheetWindowArea()

                if v1 then
                    windowSize:requestSize(v1.size.X, v1.size.Y, true)
                    u23(false)

                    return
                end
            end

            v1 = true

            if not (a1_2.X < a1.maxWindowWidth) then
                v1 = a1_2.Y - Y_2 < a1.maxWindowHeight
            end

            if not v1 then
                windowSize:requestSize(math.min(a1.maxWindowWidth, a1_2.X), (math.min(a1.maxWindowHeight, a1_2.Y - Y_2)))
            else
                windowSize:requestSize(a1_2.X, a1_2.Y - Y_2)
            end

            u23(v1)
        end,
        v3
    )

    useEventConnection(
        GuiService:GetPropertyChangedSignal("TopbarInset"),
        function() -- Line: 84; upvalues: u40 (val), ViewportUtil (upval)
            u40(ViewportUtil.screenSize:get())
        end
    )

    local v4 = {u40}
    React.useEffect(
        function()
            -- Line: 88
            -- upvalues: ViewportUtil (upval), u40 (val), windowSize (val), u18 (val)
            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), Signals (upval), InExperienceSideSheet (upval)
            local v1 = u40
            local u5 = ViewportUtil.screenSize:connect(v1)
            local u10 = windowSize:connect(function(a1) -- Line: 90; upvalues: u18 (upval)
                u18(a1.X.Offset / a1.Y.Offset < 1.2)
            end)
            local u11 = nil

            if not FFlagKeepSideSheetOpenBesideMenu then
                u40(ViewportUtil.screenSize:get())
            else
                u11 = Signals.createEffect(function(a1)
                    -- Line: 95
                    -- upvalues: InExperienceSideSheet (upval), u40 (upval), ViewportUtil (upval)
                    InExperienceSideSheet.getBesideSideSheetWindowArea(a1)
                    u40(ViewportUtil.screenSize:get())
                end)
            end

            return function()
                -- Line: 102
                -- upvalues: u5 (val), u10 (val), FFlagKeepSideSheetOpenBesideMenu (upval), u11 (ref)
                u5:disconnect()
                u10:disconnect()

                if FFlagKeepSideSheetOpenBesideMenu and u11 then
                    u11()
                end
            end
        end,
        v4
    )

    if FFlagAvatarWorkshopReplacesAvatarSwitcher and AvatarWorkshopWindow then
        return React.createElement(
            Foundation.View,
            {
                tag = {
                    ["size-full"] = true,
                    ["padding-x-large padding-bottom-xlarge padding-top-medium"] = v1,
                },
            },
            {
                AvatarWorkshopWindow = React.createElement(
                    AvatarWorkshopWindow,
                    {
                        verticalLayout = v2,
                        onClose = function()
                            -- Line: 120
                            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), closeWindowBesideSideSheet (upval)
                            -- upvalues: Constants (upval), Service (upval)
                            if FFlagKeepSideSheetOpenBesideMenu then
                                closeWindowBesideSideSheet(Constants.AVATAR_SWITCHER_ID)
                                return
                            end

                            Service:toggleWindow(Constants.AVATAR_SWITCHER_ID)
                        end,
                        getRespawnBehaviour = SettingsHub.GetRespawnBehaviour,
                        respawnBehaviorChangedEvent = SettingsHub.RespawnBehaviourChangedEvent,
                    }
                ),
            }
        )
    end

    return React.createElement(
        Foundation.View,
        {
            tag = ("size-full %*"):format(if not v1 then "" else "padding-x-large padding-top-medium padding-bottom-xlarge"),
        },
        {
            AvatarSwitcherContainer = React.createElement(
                AvatarSwitcherContainer,
                {
                    getRespawnBehaviour = SettingsHub.GetRespawnBehaviour,
                    respawnBehaviorChangedEvent = SettingsHub.RespawnBehaviourChangedEvent,
                    toggleWindow = function()
                        -- Line: 139
                        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), closeWindowBesideSideSheet (upval)
                        -- upvalues: Constants (upval), Service (upval)
                        if FFlagKeepSideSheetOpenBesideMenu then
                            closeWindowBesideSideSheet(Constants.AVATAR_SWITCHER_ID)
                            return
                        end

                        Service:toggleWindow(Constants.AVATAR_SWITCHER_ID)
                    end,
                    verticalLayout = v2,
                }
            ),
        }
    )
end