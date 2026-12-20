-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.PeopleReactView
-- Decompile time: 11.08 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local Foundation = require(Parent.Foundation)
local PeopleService = require(Parent.PeopleService)
local SwitchServer = require(Parent.SwitchServer)
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useGetPeopleService = require(Parent_2.Hooks.useGetPeopleService)
local useScrollingFrameStore = require(Parent_2.Hooks.useScrollingFrameStore)
local usePeopleWindowWidth = require(Parent_2.Hooks.usePeopleWindowWidth)
local View = Foundation.View
local PeopleList = require(Parent_2.Components.PeopleList)
local PeopleCards = require(Parent_2.Components.PeopleCards)
local CoreButtonRow = require(Parent_2.Components.CoreButtonRow)
local MenuButtonsWrapper = require(Parent_2.Components.MenuButtonsWrapper)
local TitleBar = require(Parent_2.Components.TitleBar)
local Constants = require(Parent_2.Constants)
local isPeoplePageCompact = require(Parent_2.Utils.isPeoplePageCompact)
local PeoplePageLayoutContext = require(Parent_2.PeoplePageLayoutContext)
local GameSettings = UserSettings().GameSettings
local SwitchServerConfirmation = SwitchServer.SwitchServerConfirmation
local SwitchServerTelemetry = SwitchServer.SwitchServerTelemetry
local SharedFlags = require(Parent.SharedFlags)
local isSideSheetEnabled = require(Parent.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local FFlagPeopleTabSkipSwitchServerInSideSheet = require(Parent_2.Flags.FFlagPeopleTabSkipSwitchServerInSideSheet)
local FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage
local FFlagPeopleListButtonOverflow = require(Parent_2.Flags.FFlagPeopleListButtonOverflow)
local GetFFlagAddPeoplePageCardLayout = PeopleService.getService("Flags").GetFFlagAddPeoplePageCardLayout
local u91 = FFlagPeopleTabSkipSwitchServerInSideSheet and isSideSheetEnabled

return function(a1)
    -- Line: 53
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val), useGetPeopleService (val), React (val), PeopleService (val)
    -- upvalues: useDeviceOrientation (val), RobloxAppEnums (val), FFlagPeopleListButtonOverflow (val)
    -- upvalues: usePeopleWindowWidth (val), isPeoplePageCompact (val), GameSettings (val), useScrollingFrameStore (val)
    -- upvalues: PeopleCards (val), FFlagSideSheetOpenPeoplePage (val), PeopleList (val)
    -- upvalues: FFlagShowSwitchServerButton (val), u91 (val), View (val), isSideSheetEnabled (val)
    -- upvalues: MenuButtonsWrapper (val), CoreButtonRow (val), Constants (val), SwitchServerTelemetry (val)
    -- upvalues: TitleBar (val), SwitchServerConfirmation (val), PeoplePageLayoutContext (val)
    -- types: a1: table
    local u74, v1, v2, v3, v4, v5, v6
    local PeopleAnalyticsManager = if not GetFFlagAddPeoplePageCardLayout() then
        nil
    else
        useGetPeopleService("PeopleAnalyticsManager")
    local u19 = if not GetFFlagAddPeoplePageCardLayout() then
        React.useMemo(
            function() -- Line: 75; upvalues: PeopleService (upval)
                return PeopleService.getService("PeopleBlockingModalManager")
            end,
            {}
        )
    else
        useGetPeopleService("PeopleBlockingModalManager")
    local useMemo_2 = React.useMemo
    local v7 = {u19, a1.blockingModalScreen, a1.blockingFlags}
    local v8 = useMemo_2(
        function() -- Line: 81; upvalues: u19 (ref), a1 (val)
            return u19.getModalManager(a1.blockingModalScreen, a1.blockingFlags)
        end,
        v7
    )
    v7 = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait
    local v9 = nil
    local u48 = false

    if FFlagPeopleListButtonOverflow then
        v5, v6 = usePeopleWindowWidth()
        v9 = v6
        u48 = isPeoplePageCompact(v5)
    end

    if not FFlagPeopleListButtonOverflow then
        v5 = nil
    else
        local v10 = {u48}
        v5 = React.useMemo(
            function() -- Line: 97; upvalues: u48 (ref)
                return {isCompact = u48}
            end,
            v10
        )
    end

    v6 = nil
    local u69 = nil

    if GetFFlagAddPeoplePageCardLayout() then
        local v11
        v1, v11 = React.useState(GameSettings.PeoplePageLayout)
        v6 = v1
        u69 = v11
    end

    v1, u74 = React.useState(false)
    local u81 = useScrollingFrameStore(a1.scrollingFrame)
    local v12 = {u81}
    local v13 = React.useCallback(
        function(a1) -- Line: 113; upvalues: u81 (val); types: a1: userdata
            u81.setCanvasPositionYOffset(-a1.AbsoluteSize.Y)
        end,
        v12
    )
    local v14 = if not GetFFlagAddPeoplePageCardLayout() then
        nil
    else
        React.useCallback(
            function(a1) -- Line: 118; upvalues: PeopleAnalyticsManager (val), u69 (ref)
                PeopleAnalyticsManager:trackPeoplePageLayoutChanged(a1)
                u69(a1)
            end,
            {}
        )
    v12 = if v6 ~= Enum.PeoplePageLayout.Card then
        React.createElement(
            PeopleList,
            {
                LayoutOrder = 3,
                scrollingFrameStore = if not a1.scrollingFrame then nil else u81,
            }
        )
    else
        React.createElement(
            PeopleCards,
            {
                LayoutOrder = 3,
                getUniversesExposedTo = a1.getUniversesExposedTo,
                addUniverseToExposureList = a1.addUniverseToExposureList,
                minimumCardWidth = if not FFlagSideSheetOpenPeoplePage then nil else a1.minimumCardWidth,
                scrollingFrameStore = if not a1.scrollingFrame then nil else u81,
            }
        )

    React.useEffect(
        function() -- Line: 140; upvalues: u74 (val)
            u74(true)
        end,
        {}
    )

    local v15 = nil
    local u166 = nil

    if FFlagShowSwitchServerButton and not u91 then
        v2, v3 = React.useState(false)
        v15 = v2
        u166 = v3
    end

    local createElement_3 = React.createElement
    local v16 = {
        MenuButtonsWrapper = if not isSideSheetEnabled then React.createElement(MenuButtonsWrapper) else nil,
    }
    local createElement_4 = React.createElement
    local v17 = {chromeEnabled = a1.chromeEnabled}
    v17.LayoutOrder = if not GetFFlagAddPeoplePageCardLayout() then nil else 1

    if not FFlagShowSwitchServerButton or u91 then
        v4 = nil
    else
        v4 = {}

        v4[Constants.PEOPLEPAGE.BUTTON_ACTIVATED_TABLE_KEYS.SWITCH_SERVER] = function()
            -- Line: 163
            -- upvalues: SwitchServerTelemetry (upval), u166 (ref)
            SwitchServerTelemetry.sendSwitchServerButtonActions({event_type = "click"})
            u166(true)
        end
    end

    v17.buttonActivatedTable = v4
    v16.CoreButtonRow = createElement_4(CoreButtonRow, v17)
    v16.TitleBar = if not GetFFlagAddPeoplePageCardLayout() then
        nil
    else
        React.createElement(
            TitleBar,
            {LayoutOrder = 2, layout = v6, setLayout = v14}
        )
    v2 = createElement_3(
        View,
        {
            tag = "size-full-0 auto-y col gap-large padding-bottom-large",
            LayoutOrder = 1,
            onAbsoluteSizeChanged = v13,
        },
        v16
    )
    local createElement_6 = React.createElement
    v16 = {
        testId = "mainView",
        tag = {["size-full col padding-bottom-small"] = true, ["padding-x-medium"] = not v7},
    }
    v16.ref = if not FFlagPeopleListButtonOverflow then nil else v9
    local v18 = {PeopleHeader = v2}
    v18.People = if not v1 then
        nil
    else
        if not GetFFlagAddPeoplePageCardLayout() then
            React.createElement(
                PeopleList,
                {scrollingFrameStore = if not a1.scrollingFrame then nil else u81}
            )
        else
            v12
    v18.BlockingModalManager = React.createElement(v8)
    v18.SwitchServerConfirmation = if not FFlagShowSwitchServerButton or u91 or not v15 then
        nil
    else
        React.createElement(
            SwitchServerConfirmation,
            {setSwitchServerConfirmationOpen = u166}
        )
    v3 = createElement_6(View, v16, v18)

    if FFlagPeopleListButtonOverflow then
        return (React.createElement(
            PeoplePageLayoutContext.Provider,
            {value = v5},
            {Page = v3}
        ))
    end

    return v3
end