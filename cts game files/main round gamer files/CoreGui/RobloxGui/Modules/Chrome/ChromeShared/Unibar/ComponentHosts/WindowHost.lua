-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.ComponentHosts.WindowHost
-- Decompile time: 33.82 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VRService = game:GetService("VRService")
local ReactOtter = require(CorePackages.Packages.ReactOtter)
local Signals = require(CorePackages.Packages.Signals)
local getUIScale = require(CorePackages.Workspace.Packages.Display).GetDisplayStore(false).getUIScale
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local Interactable = UIBlox.Core.Control.Interactable
local useStyleSheet = Foundation.Hooks.useStyleSheet
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local SelfieViewCursorOverride = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol.named("SelfieViewCursorOverride")
local debounce = require(ChromeShared.Utility.debounce)
local Service = require(ChromeShared.Service)
local Constants = require(ChromeShared.Unibar.Constants)

require(CorePackages.Workspace.Packages.Chrome)

local ChromeAnalytics = require(ChromeShared.Analytics.ChromeAnalytics)
local shouldRejectMultiTouch = require(ChromeShared.Utility.shouldRejectMultiTouch)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen
local useSelector = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useSelector
local u133 = game:DefineFastInt("ChromeWindowLayoutOrder", 2)
local u139 = game:DefineFastFlag("FixWindowDragError", false)
local u145 = game:DefineFastFlag("FixWindowDragStaleConnection", false)
local FFlagTokenizeUnibarConstantsWithStyleProvider = (require(ChromeShared.Flags)).FFlagTokenizeUnibarConstantsWithStyleProvider
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local useWindowSize = require(ChromeShared.Hooks.useWindowSize)
local u161 = {dampingRatio = 1, frequency = 3}
local u163 = false

return function(a1)
    -- Line: 74
    -- upvalues: useWindowSize (val), React (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: FFlagTopBarSignalizeMenuOpen (val), useSelector (val), InExperienceSideSheet (val), Signals (val)
    -- upvalues: ReactOtter (val), u161 (val), CoreGuiCommon (val), SettingsShowSignal (val), Service (val)
    -- upvalues: Constants (val), ChromeAnalytics (val), UserInputService (val), shouldRejectMultiTouch (val)
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), getUIScale (val), VRService (val), u163 (ref)
    -- upvalues: MouseIconOverrideService (val), SelfieViewCursorOverride (val), u145 (val), u139 (val)
    -- upvalues: TweenService (val), u133 (val), useStyleSheet (val), ReactRoblox (val), debounce (val)
    -- upvalues: Interactable (val), CoreGui (val)
    -- types: a1: table
    local v1
    local u4 = useWindowSize(a1.integration.integration)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local u18 = if not FFlagKeepSideSheetOpenBesideMenu then nil else React.useRef(nil)
    local v2, u23 = React.useBinding(false)
    local u24 = 0
    local u29 = React.useMemo(
        function() -- Line: 83
            return nil
        end,
        {}
    )
    local v3, u34 = React.useBinding(false)
    local v4, u39 = React.useBinding(false)
    local v5 = if not FFlagTopBarSignalizeMenuOpen then
        nil
    else
        React.joinBindings({v3, v4}):map(function(a1) -- Line: 91
            return a1[1] or a1[2]
        end)
    local v6 = if FFlagTopBarSignalizeMenuOpen then
        nil
    else
        useSelector(function(a1) -- Line: 97
            return a1.displayOptions.menuOpen or a1.displayOptions.inspectMenuOpen
        end)
    local u70 = false
    local v7 = false

    if FFlagKeepSideSheetOpenBesideMenu then
        local v8
        local v9, v10 = React.useState(function() -- Line: 108; upvalues: InExperienceSideSheet (upval), a1 (val)
            return InExperienceSideSheet.isWindowBesideSideSheet(a1.integration.integration.sideSheetOpenBehavior)
                and InExperienceSideSheet.getSideSheetVisibility(false)
                    and InExperienceSideSheet.getHasRoomForPeoplePage()
        end)
        u70 = v9
        local u71 = v10
        v10, v8 = React.useState(function() -- Line: 118; upvalues: InExperienceSideSheet (upval)
            return InExperienceSideSheet.getSideSheetVisibility(false)
        end)
        local u79 = v8

        React.useEffect(
            function() -- Line: 122; upvalues: Signals (upval), u79 (ref), InExperienceSideSheet (upval), u71 (ref)
                return Signals.createEffect(function(a1)
                    -- Line: 123
                    -- upvalues: u79 (upval), InExperienceSideSheet (upval), u71 (upval)
                    u79(InExperienceSideSheet.getSideSheetVisibility(a1))

                    if not InExperienceSideSheet.getHasRoomForPeoplePage(a1) then
                        u71(false)
                    end
                end)
            end,
            {}
        )

        v10 = v10 and not u70
        v7 = v10
        local useEffect_2 = React.useEffect
        local v11 = {u70, a1.integration.id}

        useEffect_2(
            function() -- Line: 133; upvalues: u70 (ref), a1 (val), InExperienceSideSheet (upval)
                if not u70 then
                    return nil
                end

                local id = a1.integration.id

                if InExperienceSideSheet.getWindowShownBesideSideSheet(false) ~= id then
                    InExperienceSideSheet.registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
                    InExperienceSideSheet.setWindowShownBesideSideSheet(id)
                    InExperienceSideSheet.registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
                end

                return function() -- Line: 143; upvalues: InExperienceSideSheet (upval), id (val)
                    local v1 = InExperienceSideSheet.getSideSheetVisibility(false)
                        and not InExperienceSideSheet.getHasRoomForPeoplePage(false)

                    if not v1 and (InExperienceSideSheet.getWindowShownBesideSideSheet(false)) == id then
                        InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
                    end
                end
            end,
            v11
        )
    end

    local u102, u103 = React.useBinding(false)
    local u113, u114 = ReactOtter.useAnimatedBinding(u4.X.Offset)
    local u119, u120 = ReactOtter.useAnimatedBinding(u4.Y.Offset)
    local useCallback = React.useCallback
    local v12 = {u113, u119, a1.integration}
    local u129 = useCallback(
        function() -- Line: 164; upvalues: u113 (val), u119 (val), a1 (val)
            local v1 = Vector2.new(u113:getValue(), u119:getValue())
            local windowAnchorPoint = a1.integration.integration.windowAnchorPoint
                or Vector2.zero

            return v1 * windowAnchorPoint
        end,
        v12
    )
    local v13 = if not FFlagKeepSideSheetOpenBesideMenu then
        {u4.X.Offset}
    else
        {u70, u4.X.Offset}
    v12 = if not FFlagKeepSideSheetOpenBesideMenu then
        {u4.Y.Offset}
    else
        {u70, u4.Y.Offset}

    React.useEffect(
        function()
            -- Line: 176
            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u70 (ref), u113 (val), u114 (val), ReactOtter (upval)
            -- upvalues: u4 (val), u161 (upval)
            if FFlagKeepSideSheetOpenBesideMenu and u70 then
                u114((ReactOtter.instant(u4.X.Offset)))
                return
            end

            if u113:getValue() == 0 then
                u114((ReactOtter.instant(u4.X.Offset)))
                return
            end

            u114(ReactOtter.spring(u4.X.Offset, u161))
        end,
        v13
    )

    React.useEffect(
        function()
            -- Line: 187
            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u70 (ref), u119 (val), u120 (val), ReactOtter (upval)
            -- upvalues: u4 (val), u161 (upval)
            if FFlagKeepSideSheetOpenBesideMenu and u70 then
                u120((ReactOtter.instant(u4.Y.Offset)))
                return
            end

            if u119:getValue() == 0 then
                u120((ReactOtter.instant(u4.Y.Offset)))
                return
            end

            u120(ReactOtter.spring(u4.Y.Offset, u161))
        end,
        v12
    )

    if FFlagTopBarSignalizeMenuOpen then
        React.useEffect(
            function()
                -- Line: 196
                -- upvalues: Signals (upval), CoreGuiCommon (upval), u39 (val), SettingsShowSignal (upval), u34 (val)
                local u3 = Signals.createEffect(function(a1)
                    -- Line: 197
                    -- upvalues: CoreGuiCommon (upval), u39 (upval)
                    local v1 = CoreGuiCommon.Stores.GetInspectAndBuyStore(a1).getInspectAndBuyOpen(a1)
                    u39(v1)
                end)
                SettingsShowSignal:connect(function(a1) -- Line: 202; upvalues: u34 (upval)
                    u34(a1)
                end)

                return function() -- Line: 206; upvalues: u3 (val)
                    u3()
                end
            end,
            {}
        )
    end

    React.useEffect(
        function()
            -- Line: 216
            -- upvalues: Service (upval), a1 (val), u8 (val), FFlagKeepSideSheetOpenBesideMenu (upval), u70 (ref)
            -- upvalues: u12 (ref), u18 (val), u23 (val), u114 (val), ReactOtter (upval), Constants (upval), u120 (val)
            -- upvalues: u4 (val), u161 (upval), ChromeAnalytics (upval), UserInputService (upval)
            -- upvalues: shouldRejectMultiTouch (upval), FFlagTokenizeUnibarConstantsWithStyleProvider (upval)
            -- upvalues: getUIScale (upval), InExperienceSideSheet (upval)
            local v1, v2
            local connection = nil
            local inputObject = nil
            local v3 = Service:dragConnection(a1.integration.id)

            if v3 then
                connection = v3.connection
                inputObject = v3.inputObject
            end

            assert(u8.current ~= nil)
            assert(u8.current.Parent ~= nil)

            local current = u8.current
            local AbsoluteSize = u8.current:FindFirstAncestorWhichIsA("ScreenGui").AbsoluteSize

            if connection == nil then
                if FFlagKeepSideSheetOpenBesideMenu and connection ~= nil then
                    if connection.current then
                        connection.current:Disconnect()

                        connection.current = nil
                    end

                    Service:gesture(a1.integration.id, nil)
                end

                if not FFlagTokenizeUnibarConstantsWithStyleProvider or not a1.position then
                    v1 = a1.position or UDim2.new()
                else
                    v2 = getUIScale(false)
                    v1 = UDim2.new(a1.position.X.Scale, v2 * a1.position.X.Offset, a1.position.Y.Scale, v2 * a1.position.Y.Offset)
                end

                if not a1.integration.integration.cachePosition then
                    current.Position = UDim2.new(0, (if v1.X.Scale ~= 1 then 0 else AbsoluteSize.X) + v1.X.Offset, 0, v1.Y.Offset)
                else
                    v2 = Service:windowPosition(a1.integration.id) or UDim2.new()
                    current.Position = UDim2.new(0, (if v2.X.Scale ~= 1 then 0 else AbsoluteSize.X) + v2.X.Offset, 0, v2.Y.Offset)
                end

                if FFlagKeepSideSheetOpenBesideMenu and u70 then
                    v2 = InExperienceSideSheet.getBesideSideSheetWindowArea()

                    if v2 then
                        current.Position = UDim2.fromOffset(v2.position.X, v2.position.Y)
                    end
                end
            else
                local u92

                if not FFlagKeepSideSheetOpenBesideMenu then
                    u12 = connection

                    if FFlagKeepSideSheetOpenBesideMenu and u18 then
                        u18.current = connection
                    end

                    u23(true)

                    if u12 then
                        u114((ReactOtter.instant(Constants.WINDOW_ICON_SIZE)))
                        u120((ReactOtter.instant(Constants.WINDOW_ICON_SIZE)))
                        task.defer(u114, ReactOtter.spring(u4.X.Offset, u161))
                        task.defer(u120, ReactOtter.spring(u4.Y.Offset, u161))

                        u92 = Vector3.new(u8.current.AbsolutePosition.X, u8.current.AbsolutePosition.Y, 0)
                        ChromeAnalytics.default:setWindowDefaultPosition(a1.integration.id, (Vector2.new(u92.X, u92.Y)))

                        u12.current = UserInputService.InputChanged:Connect(function(a1, a2)
                            -- Line: 257
                            -- upvalues: shouldRejectMultiTouch (upval), inputObject (ref), u92 (val), u92 (val)
                            -- upvalues: AbsoluteSize (val), current (val)
                            -- types: a1: userdata
                            local Position = a1.Position

                            if shouldRejectMultiTouch(inputObject, a1) then
                                return
                            end

                            local v1 = Position - u92
                            local v2 = {
                                X = math.clamp((v1 + u92).X, 0, AbsoluteSize.X),
                                Y = math.clamp((v1 + u92).Y, 0, AbsoluteSize.Y),
                            }
                            current.Position = UDim2.fromOffset(v2.X, v2.Y)
                        end)
                    end
                elseif u70 then
                    if FFlagKeepSideSheetOpenBesideMenu and connection ~= nil then
                        if connection.current then
                            connection.current:Disconnect()

                            connection.current = nil
                        end

                        Service:gesture(a1.integration.id, nil)
                    end

                    if not FFlagTokenizeUnibarConstantsWithStyleProvider or not a1.position then
                        v1 = a1.position or UDim2.new()
                    else
                        v2 = getUIScale(false)
                        v1 = UDim2.new(a1.position.X.Scale, v2 * a1.position.X.Offset, a1.position.Y.Scale, v2 * a1.position.Y.Offset)
                    end

                    if not a1.integration.integration.cachePosition then
                        current.Position = UDim2.new(0, (if v1.X.Scale ~= 1 then 0 else AbsoluteSize.X) + v1.X.Offset, 0, v1.Y.Offset)
                    else
                        v2 = Service:windowPosition(a1.integration.id) or UDim2.new()
                        current.Position = UDim2.new(0, (if v2.X.Scale ~= 1 then 0 else AbsoluteSize.X) + v2.X.Offset, 0, v2.Y.Offset)
                    end

                    if FFlagKeepSideSheetOpenBesideMenu and u70 then
                        v2 = InExperienceSideSheet.getBesideSideSheetWindowArea()

                        if v2 then
                            current.Position = UDim2.fromOffset(v2.position.X, v2.position.Y)
                        end
                    end
                else
                    u12 = connection

                    if FFlagKeepSideSheetOpenBesideMenu and u18 then
                        u18.current = connection
                    end

                    u23(true)

                    if u12 then
                        u114((ReactOtter.instant(Constants.WINDOW_ICON_SIZE)))
                        u120((ReactOtter.instant(Constants.WINDOW_ICON_SIZE)))
                        task.defer(u114, ReactOtter.spring(u4.X.Offset, u161))
                        task.defer(u120, ReactOtter.spring(u4.Y.Offset, u161))

                        u92 = Vector3.new(u8.current.AbsolutePosition.X, u8.current.AbsolutePosition.Y, 0)
                        ChromeAnalytics.default:setWindowDefaultPosition(a1.integration.id, (Vector2.new(u92.X, u92.Y)))

                        u12.current = UserInputService.InputChanged:Connect(function(a1, a2)
                            -- Line: 257
                            -- upvalues: shouldRejectMultiTouch (upval), inputObject (ref), u92 (val), u92 (val)
                            -- upvalues: AbsoluteSize (val), current (val)
                            -- types: a1: userdata
                            local Position = a1.Position

                            if shouldRejectMultiTouch(inputObject, a1) then
                                return
                            end

                            local v1 = Position - u92
                            local v2 = {
                                X = math.clamp((v1 + u92).X, 0, AbsoluteSize.X),
                                Y = math.clamp((v1 + u92).Y, 0, AbsoluteSize.Y),
                            }
                            current.Position = UDim2.fromOffset(v2.X, v2.Y)
                        end)
                    end
                end
            end
        end,
        {}
    )

    if FFlagKeepSideSheetOpenBesideMenu then
        v1 = {u70}
        React.useEffect(
            function() -- Line: 313; upvalues: u70 (ref), Signals (upval), InExperienceSideSheet (upval), u8 (val)
                if not u70 then
                    return nil
                end

                return Signals.createEffect(function(a1)
                    -- Line: 317
                    -- upvalues: InExperienceSideSheet (upval), u8 (upval)
                    local v1 = InExperienceSideSheet.getBesideSideSheetWindowArea(a1)

                    if v1 and u8.current then
                        u8.current.Position = UDim2.fromOffset(v1.position.X, v1.position.Y)
                    end
                end)
            end,
            v1
        )
    end

    local useCallback_2 = React.useCallback
    v1 = {a1.integration}
    local u246 = useCallback_2(
        function(a1_2) -- Line: 326; upvalues: a1 (val), Service (upval); types: a1_2: userdata
            if a1.integration.integration.cachePosition then
                Service:updateWindowPosition(a1.integration.id, a1_2)
            end
        end,
        v1
    )
    local v14 = React.useCallback(function()
        -- Line: 332
        -- upvalues: VRService (upval), u163 (upval), MouseIconOverrideService (upval), SelfieViewCursorOverride (upval)
        if not VRService.VREnabled then
            u163 = true
            MouseIconOverrideService.push(SelfieViewCursorOverride, Enum.OverrideMouseIconBehavior.ForceShow)
        end
    end)
    v1 = React.useCallback(function()
        -- Line: 339
        -- upvalues: u163 (upval), MouseIconOverrideService (upval), SelfieViewCursorOverride (upval)
        if u163 then
            u163 = false
            MouseIconOverrideService.pop(SelfieViewCursorOverride)
        end
    end)
    local v15 = if not FFlagKeepSideSheetOpenBesideMenu then {u129} else {u129, u70}
    local v16 = React.useCallback(
        function(a1_2, a2)
            -- Line: 349
            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u70 (ref), u8 (val), u129 (val)
            -- upvalues: ChromeAnalytics (upval), a1 (val), u145 (upval), u12 (ref), u23 (val), u102 (val), u139 (upval)
            -- upvalues: u113 (val), u119 (val), UserInputService (upval), shouldRejectMultiTouch (upval), u24 (ref)
            -- upvalues: Constants (upval)
            -- types: a1_2: userdata, a2: userdata
            if FFlagKeepSideSheetOpenBesideMenu and u70 then
                return
            end

            assert(u8.current ~= nil)
            assert(u8.current.Parent ~= nil)

            local current = u8.current
            local AbsoluteSize = u8.current:FindFirstAncestorWhichIsA("ScreenGui").AbsoluteSize
            local u29 = u129()
            local Position = a2.Position
            local u48 = Vector3.new(u8.current.AbsolutePosition.X + u29.X, u8.current.AbsolutePosition.Y + u29.Y, 0)

            if a2.UserInputType == Enum.UserInputType.MouseButton1
                or a2.UserInputType == Enum.UserInputType.Touch then
                ChromeAnalytics.default:onWindowTouchBegan(a1.integration.id, (Vector2.new(u8.current.AbsolutePosition.X, u8.current.AbsolutePosition.Y)))

                if u145 and u12.current then
                    u12.current:Disconnect()

                    u12.current = nil
                    u23(false)
                end

                local v1 = if not u145 then not u12.current else true

                if v1 and not u102:getValue() then
                    v1 = {
                        X = math.clamp(u48.X, 0, if not u139 then AbsoluteSize.X - ((u113:getValue()) - u29.X) else math.max(0, AbsoluteSize.X - ((u113:getValue()) - u29.X))),
                        Y = math.clamp(u48.Y, 0, if not u139 then AbsoluteSize.Y - ((u119:getValue()) - u29.Y) else math.max(0, AbsoluteSize.Y - ((u119:getValue()) - u29.Y))),
                    }
                    current.Position = UDim2.fromOffset(v1.X, v1.Y)
                    u12.current = UserInputService.InputChanged:Connect(function(a1_2, a2_2)
                        -- Line: 414
                        -- upvalues: shouldRejectMultiTouch (upval), a2 (val), Position (val), u24 (upval), u145 (upval)
                        -- upvalues: Constants (upval), u23 (upval), u48 (val), u29 (val), u139 (upval)
                        -- upvalues: AbsoluteSize (val), u113 (upval), u119 (upval), current (val)
                        -- upvalues: ChromeAnalytics (upval), a1 (upval)
                        -- types: a1_2: userdata
                        if shouldRejectMultiTouch(a2, a1_2) then
                            return
                        end

                        local Position_2 = a1_2.Position
                        local v1 = Position_2 - Position
                        u24 = if not u145 then u24 + v1.Magnitude else v1.Magnitude
                        local v2 = u24

                        if Constants.WINDOW_MIN_DRAG_DISTANCE < v2 then
                            u23(true)

                            v2 = {
                                X = math.clamp((v1 + u48).X, u29.X, if not u139 then AbsoluteSize.X - ((u113:getValue()) - u29.X) else math.max(u29.X, AbsoluteSize.X - ((u113:getValue()) - u29.X))),
                                Y = math.clamp((v1 + u48).Y, u29.Y, if not u139 then AbsoluteSize.Y - ((u119:getValue()) - u29.Y) else math.max(u29.Y, AbsoluteSize.Y - ((u119:getValue()) - u29.Y))),
                            }
                            current.Position = UDim2.fromOffset(v2.X, v2.Y)

                            ChromeAnalytics.default:onWindowDrag(a1.integration.id, Position_2)
                        end
                    end)
                end
            end
        end,
        v15
    )

    local function u301(a1) -- Line: 460; upvalues: u129 (val), u113 (val), u119 (val); types: a1: userdata
        local Parent = a1.Parent
        local Offset = a1.Position.X.Offset
        local Offset_2 = a1.Position.Y.Offset
        local v1 = u129()
        local AbsoluteSize = Parent.AbsoluteSize
        local v2 = true

        if not (Offset < v1.X) then
            v2 = true

            if not (AbsoluteSize.X - ((u113:getValue()) - v1.X) < Offset) then
                v2 = true

                if not (Offset_2 < v1.Y) then
                    v2 = AbsoluteSize.Y - ((u119:getValue()) - v1.Y) < Offset_2
                end
            end
        end

        return v2
    end

    local v17 = if not FFlagKeepSideSheetOpenBesideMenu then
        {u129}
    else
        {u129, u70, a1.integration, u4}
    local u341 = React.useCallback(
        function(a1)
            -- Line: 480
            -- upvalues: u8 (val), FFlagKeepSideSheetOpenBesideMenu (upval), u70 (ref), InExperienceSideSheet (upval)
            -- upvalues: u29 (ref), u301 (val), u129 (val), u113 (val), u119 (val), u246 (val), u103 (val)
            -- upvalues: TweenService (upval)
            -- types: a1: boolean?
            if u8 ~= nil and u8.current ~= nil then
                assert(u8.current ~= nil)
                assert(u8.current.Parent ~= nil)

                local current = u8.current

                if FFlagKeepSideSheetOpenBesideMenu and u70 then
                    local v1 = InExperienceSideSheet.getBesideSideSheetWindowArea()

                    if v1 then
                        current.Position = UDim2.fromOffset(v1.position.X, v1.position.Y)
                    end

                    return
                end

                local Offset = current.Position.X.Offset
                local Offset_2 = current.Position.Y.Offset

                if u29 and u29.PlaybackState == Enum.PlaybackState.Playing then
                    u29:Cancel()
                end

                if not u301(current) then
                    u246(UDim2.new(0, Offset, 0, Offset_2))
                    return
                end

                if current == nil then
                    return
                end

                local Parent = u8.current.Parent
                local v2 = u129()
                local AbsoluteSize = Parent.AbsoluteSize
                local v3 = 0
                local v4 = 0
                local X = AbsoluteSize.X

                if u113:getValue() < X then
                    v3 = math.clamp(Offset, v2.X, AbsoluteSize.X - ((u113:getValue()) - v2.X))
                end

                local Y = AbsoluteSize.Y

                if u119:getValue() < Y then
                    v4 = math.clamp(Offset_2, v2.Y, AbsoluteSize.Y - ((u119:getValue()) - v2.Y))
                end

                local v5 = UDim2.new(0, v3, 0, v4)
                u246(v5)

                if a1 then
                    current.Position = v5
                    return
                end

                u103(true)

                local v6 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
                u29 = TweenService:Create(
                    current,
                    v6,
                    {Position = v5}
                )

                assert(u29 ~= nil)

                u29.Completed:Connect(function(a1) -- Line: 545; upvalues: u103 (upval), u29 (upval)
                    u103(false)

                    u29 = nil
                end)

                u29:Play()
            end
        end,
        v17
    )
    local v18 = if not FFlagKeepSideSheetOpenBesideMenu then {} else {u341}
    local v19 = React.useCallback(
        function(a1_2, a2)
            -- Line: 561
            -- upvalues: u24 (ref), u8 (val), ChromeAnalytics (upval), a1 (val), u301 (val), u12 (ref)
            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u18 (val), u23 (val), Service (upval), u341 (val)
            -- types: a1_2: userdata, a2: userdata
            u24 = 0

            if a2.UserInputType == Enum.UserInputType.MouseButton1
                or a2.UserInputType == Enum.UserInputType.Touch then
                if u8.current then
                    ChromeAnalytics.default:onWindowTouchEnded(a1.integration.id, Vector2.new(u8.current.AbsolutePosition.X, u8.current.AbsolutePosition.Y), (u301(u8.current)))
                end

                local current_2 = u12

                if FFlagKeepSideSheetOpenBesideMenu and u18 and u18.current then
                    current_2 = u18.current
                end

                if current_2.current then
                    current_2.current:Disconnect()

                    current_2.current = nil
                    u23(false)
                    Service:gesture(a1.integration.id, nil)
                    u341()
                end
            end
        end,
        v18
    )
    local WindowBesideSideSheetDisplayOrder = u133

    if FFlagKeepSideSheetOpenBesideMenu and u70 then
        WindowBesideSideSheetDisplayOrder = InExperienceSideSheet.Constants.WindowBesideSideSheetDisplayOrder
    end

    local v20 = useStyleSheet()
    local createPortal = ReactRoblox.createPortal
    local v21 = {}
    local createElement = React.createElement
    local v22 = {Name = Constants.WINDOW_HOST_GUI_NAME .. ":" .. a1.integration.id}
    v22.IgnoreGuiInset = if not FFlagKeepSideSheetOpenBesideMenu then nil else u70
    v22.Enabled = if not FFlagKeepSideSheetOpenBesideMenu then nil else not v7
    v22[React.Change.AbsoluteSize] = (debounce(
        function() -- Line: 603; upvalues: u341 (val)
            u341()
        end,
        0.2
    ))
    v22.DisplayOrder = if not FFlagTopBarSignalizeMenuOpen then
        if not v6 then WindowBesideSideSheetDisplayOrder else -1
    else
        if not v5 then
            if not v6 then WindowBesideSideSheetDisplayOrder else -1
        else
            v5:map(function(a1) -- Line: 607; upvalues: WindowBesideSideSheetDisplayOrder (ref)
                if a1 then
                    return -1
                end

                return WindowBesideSideSheetDisplayOrder
            end)
    v22.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v21.Name = createElement(
        "ScreenGui",
        v22,
        {
            WindowFrame = React.createElement(
                "Frame",
                {
                    LayoutOrder = 1,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Size = (React.joinBindings({u113, u119})):map(function(a1) -- Line: 615; upvalues: u341 (val)
                        u341(true)
                        return UDim2.fromOffset(a1[1], a1[2])
                    end),
                    ref = u8,
                    AnchorPoint = if not a1.integration.integration.windowAnchorPoint then
                        nil
                    else
                        a1.integration.integration.windowAnchorPoint,
                },
                {
                    WindowWrapper = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 1, 0),
                        },
                        {
                            Integration = a1.integration.component(a1) or nil,
                            InputShield = React.createElement(
                                Interactable,
                                {
                                    ZIndex = 3,
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromScale(1, 1),
                                    Visible = v2,
                                }
                            ),
                            InputWrapper = React.createElement(
                                "Frame",
                                {
                                    ZIndex = 4,
                                    Size = UDim2.fromScale(1, 1),
                                    BackgroundTransparency = 1,
                                    [React.Event.InputBegan] = v16,
                                    [React.Event.InputEnded] = v19,
                                    [React.Event.MouseEnter] = v14,
                                    [React.Event.MouseLeave] = v1,
                                    [React.Event.Destroying] = v1,
                                }
                            ),
                        }
                    ),
                }
            ),
            FoundationStyleLink = React.createElement(
                "StyleLink",
                {StyleSheet = v20}
            ),
        }
    )

    return (createPortal(v21, CoreGui))
end