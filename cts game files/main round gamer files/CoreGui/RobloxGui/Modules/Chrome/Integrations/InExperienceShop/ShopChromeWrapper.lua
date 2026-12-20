-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.ShopChromeWrapper
-- Decompile time: 5.28 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local React = require(CorePackages.Packages.React)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local Signals = require(CorePackages.Packages.Signals)
local useEventConnection = ReactUtils.useEventConnection
local Service = require(Chrome.Service)
local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local closeWindowBesideSideSheet = require(Chrome.Integrations.closeWindowBesideSideSheet)

require(Chrome.ChromeShared.Service.WindowSizeSignal)

local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local ShopContainer = (require(CorePackages.Workspace.Packages.InExperienceShop)).ShopContainer

return function(a1)
    -- Line: 28
    -- upvalues: React (val), GuiService (val), FFlagKeepSideSheetOpenBesideMenu (val), InExperienceSideSheet (val)
    -- upvalues: useEventConnection (val), ViewportUtil (val), Signals (val), closeWindowBesideSideSheet (val)
    -- upvalues: Constants (val), Service (val), ShopContainer (val)
    -- types: a1: table
    local windowSize = a1.windowSize
    local v1, u6 = React.useState(false)
    local useCallback = React.useCallback
    local v2 = {windowSize, a1.maxWindowWidth, a1.maxWindowHeight}
    local u14 = useCallback(
        function(a1_2)
            -- Line: 32
            -- upvalues: GuiService (upval), FFlagKeepSideSheetOpenBesideMenu (upval), InExperienceSideSheet (upval)
            -- upvalues: windowSize (val), u6 (val), a1 (val)
            -- types: a1_2: userdata
            local v1
            local Y_2 = GuiService.TopbarInset.Max.Y

            if FFlagKeepSideSheetOpenBesideMenu then
                v1 = InExperienceSideSheet.getBesideSideSheetWindowArea()

                if v1 then
                    windowSize:requestSize(v1.size.X, v1.size.Y, true)
                    u6(false)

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

            u6(v1)
        end,
        v2
    )

    useEventConnection(
        GuiService:GetPropertyChangedSignal("TopbarInset"),
        function() -- Line: 59; upvalues: u14 (val), ViewportUtil (upval)
            u14(ViewportUtil.screenSize:get())
        end
    )

    local v3 = {u14}
    React.useEffect(
        function()
            -- Line: 63
            -- upvalues: ViewportUtil (upval), u14 (val), FFlagKeepSideSheetOpenBesideMenu (upval), Signals (upval)
            -- upvalues: InExperienceSideSheet (upval)
            local v1 = u14
            local u5 = ViewportUtil.screenSize:connect(v1)
            local u6 = nil

            if not FFlagKeepSideSheetOpenBesideMenu then
                u14(ViewportUtil.screenSize:get())
            else
                u6 = Signals.createEffect(function(a1)
                    -- Line: 67
                    -- upvalues: InExperienceSideSheet (upval), u14 (upval), ViewportUtil (upval)
                    InExperienceSideSheet.getBesideSideSheetWindowArea(a1)
                    u14(ViewportUtil.screenSize:get())
                end)
            end

            return function() -- Line: 74; upvalues: u5 (val), FFlagKeepSideSheetOpenBesideMenu (upval), u6 (ref)
                u5:disconnect()

                if FFlagKeepSideSheetOpenBesideMenu and u6 then
                    u6()
                end
            end
        end,
        v3
    )

    return React.createElement(
        ShopContainer,
        {
            fullScreen = v1,
            toggleWindow = React.useCallback(
                function()
                    -- Line: 82
                    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), closeWindowBesideSideSheet (upval)
                    -- upvalues: Constants (upval), Service (upval)
                    if FFlagKeepSideSheetOpenBesideMenu then
                        closeWindowBesideSideSheet(Constants.IN_EXPERIENCE_SHOP_ID)
                        return
                    end

                    Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
                end,
                {}
            ),
        }
    )
end