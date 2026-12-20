-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.AboutDetailsSheet.AboutDetailsSheet
-- Decompile time: 40.90 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local PeekView = require(Parent.PeekView)
local RoactUtils = require(Parent.RoactUtils)
local NavigationRodux = require(Parent.NavigationRodux)
local Foundation = require(Parent.Foundation)
local InputUi = require(Parent.InputUi)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local useNavigationProps = require(Parent.RobloxAppNavigation).useNavigationProps
local SharedFlags = require(Parent.SharedFlags)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local Enums = require(ProfilePlatform.Common.Enums)
local Constants = require(ProfilePlatform.Common.Constants)
local useProfileCardWidth = require(ProfilePlatform.Hooks.useProfileCardWidth)
local useProfileCardWidth_2 = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local NavigateBack = NavigationRodux.Thunks.NavigateBack
local useScreenSize = RobloxAppHooks.useScreenSize
local useTopBarHeight = RobloxAppHooks.useTopBarHeight
local getSafeAreaSize = InputUi.getSafeAreaSize
local PeekViewWithTopBar = PeekView.PeekViewWithTopBar
local PeekViewState = PeekView.PeekViewState
local FFlagProfilePlatformNewProfileHeader = SharedFlags.FFlagProfilePlatformNewProfileHeader
local FFlagSwitchProfileWidthHookToSocialCommon = SharedFlags.FFlagSwitchProfileWidthHookToSocialCommon
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagProfileAboutDetailsUseSheet = SharedFlags.FFlagProfileAboutDetailsUseSheet
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local FFlagEnableGroupHeader = SharedFlags.FFlagEnableGroupHeader
local FFlagTrustedFriendStarEnabled = SharedFlags.FFlagTrustedFriendStarEnabled
local SplitPaneStore = if not FFlagEnableSplitPane then
    nil
else
    require(Parent.SplitPane).SplitPaneStore
local useSignalState = if not FFlagEnableSplitPane then
    nil
else
    require(Parent.SignalsReact).useSignalState
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local IconButton = Foundation.IconButton
local View = Foundation.View
local Text = Foundation.Text
local Sheet = Foundation.Sheet
local OverlayProvider = Foundation.OverlayProvider
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u127 = {}
u127[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u127[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local u132 = {0.55, 1}
local u135 = {}
u135.position = UDim2.fromScale(0, 0)
u135.size = UDim2.fromScale(1, 1)
u135.anchorPoint = Vector2.new(0, 0)

local function AboutDetailsSheetLegacy(a1)
    -- Line: 75
    -- upvalues: useTopBarHeight (val), useDispatch (val), useProfileFormFactor (val), Enums (val)
    -- upvalues: FFlagEnableSplitPane (val), useSignalState (val), SplitPaneStore (val), useScreenSize (val)
    -- upvalues: useSelector (val), getSafeAreaSize (val), FFlagProfilePlatformNewProfileHeader (val)
    -- upvalues: FFlagSwitchProfileWidthHookToSocialCommon (val), useProfileCardWidth_2 (val), useProfileCardWidth (val)
    -- upvalues: Constants (val), React (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateBack (val), PeekViewState (val), useNavigationProps (val), u135 (val), View (val)
    -- upvalues: PeekViewWithTopBar (val), IconButton (val)
    local v1 = UDim.new(0.55, 0)
    local v2 = useTopBarHeight()
    local u8 = useDispatch()
    local v3 = useProfileFormFactor()
    local u16 = v3.formFactor == Enums.ProfileFormFactor.Wide
    local u24 = if not FFlagEnableSplitPane then
        false
    else
        useSignalState(SplitPaneStore.getStore().getIsSplitEnabled)
    local v4 = useScreenSize()
    local v5 = useSelector(function(a1) -- Line: 86
        return a1.GlobalGuiInset
    end)
    local v6 = useSelector(function(a1) -- Line: 89
        return a1.TopBar.statusBarHeight
    end)
    local v7 = getSafeAreaSize(v4, v5)
    local v8 = if not FFlagProfilePlatformNewProfileHeader then
        math.min(v7.X.Offset, Constants.MAXIMUM_CONTAINER_WIDTH)
    else
        if not FFlagSwitchProfileWidthHookToSocialCommon then
            useProfileCardWidth(u16)
        else
            useProfileCardWidth_2()
    local v9 = v8 / v7.X.Offset
    local v10 = {u8}
    local u65 = React.useCallback(
        function()
            -- Line: 102
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u8 (val), NavigateBack (upval)
            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.back(true)
                return
            end

            u8(NavigateBack(true))
        end,
        v10
    )
    local v11 = {u65}
    local v12 = React.useCallback(
        function() -- Line: 110; upvalues: u65 (val)
            u65()
        end,
        v11
    )
    local v13 = {u65}
    v10 = React.useCallback(
        function(a1, a2, a3) -- Line: 114; upvalues: PeekViewState (upval), u65 (val)
            if a1 == PeekViewState.Closed then
                u65()
            end
        end,
        v13
    )
    local sections = useNavigationProps(function(a1, a2) -- Line: 120
        return {sections = a2.sections}
    end).sections
        or {}
    local u83 = {}
    u83.position = UDim2.fromScale(1, 0)
    u83.size = UDim2.fromScale(v9, 1)
    u83.anchorPoint = Vector2.new(1, 0)
    local useMemo = React.useMemo
    local v14 = {v3.formFactor, u24}
    local v15 = useMemo(
        function() -- Line: 133; upvalues: FFlagEnableSplitPane (upval), u24 (val), u135 (upval), u16 (val), u83 (val)
            if FFlagEnableSplitPane and u24 then
                return u135
            end

            if u16 then
                return u83
            end

            return u135
        end,
        v14
    )

    return React.createElement(
        View,
        {Size = v15.size, Position = v15.position, AnchorPoint = v15.anchorPoint},
        {
            AboutDetailsSheet = React.createElement(
                PeekViewWithTopBar,
                {
                    briefViewContentHeight = v1,
                    fullViewContentHeight = UDim.new(1, -v2),
                    onViewStateChanged = v10,
                    topBarHeight = v2,
                    topBarSlot = React.createElement(
                        View,
                        {
                            tag = "bg-surface-100",
                            Active = true,
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, 0, 0, 0),
                            Size = UDim2.new(0, 0, 0, v2),
                        },
                        {
                            LeftNavigationButton = React.createElement(
                                IconButton,
                                {
                                    BackgroundTransparency = 1,
                                    icon = "icons/navigation/close",
                                    Position = UDim2.new(0, 15, 0, v6),
                                    onActivated = v12,
                                }
                            ),
                        }
                    ),
                    contentSlot = React.createElement(
                        View,
                        {
                            tag = "auto-y align-x-center col padding-bottom-large",
                            Size = UDim2.new(1, 0, 1, -v2),
                        },
                        {
                            Contents = React.createElement(
                                View,
                                {
                                    tag = "align-x-center col padding-x-xlarge gap-xlarge padding-top-large padding-bottom-large",
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                },
                                {
                                    ContentSections = React.createElement(
                                        React.Fragment,
                                        {},
                                        sections
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

local function AboutDetailsSheetFoundation(a1)
    -- Line: 184
    -- upvalues: useDispatch (val), FFlagEnableSplitPane (val), useSignalState (val), SplitPaneStore (val), React (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val)
    -- upvalues: FFlagEnableGroupHeader (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u127 (val), useNavigationProps (val)
    -- upvalues: useLocalization (val), TextKeys (val), View (val), OverlayProvider (val)
    -- upvalues: FFlagTrustedFriendStarEnabled (val), Sheet (val), u132 (val), Text (val)
    local v1, v2, v3
    local u2 = useDispatch()
    local v4 = if not FFlagEnableSplitPane then
        false
    else
        useSignalState(SplitPaneStore.getStore().getIsSplitEnabled)
    local v5 = {u2}
    local u17 = React.useCallback(
        function()
            -- Line: 190
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (val), NavigateBack (upval)
            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.back(true)
                return
            end

            u2(NavigateBack(true))
        end,
        v5
    )

    if not FFlagEnableGroupHeader then
        v2 = nil
    else
        v3 = {u17}
        v2 = React.useMemo(
            function() -- Line: 199; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u17 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 202; upvalues: u17 (upval)
                        u17()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v3
        )
    end

    v5 = if not FFlagEnableGroupHeader then
        nil
    else
        useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u127,
            eventHandlers = v2,
        })
    v3 = useNavigationProps(function(a1, a2) -- Line: 220; upvalues: FFlagEnableGroupHeader (upval)
        return {
            sections = a2.sections,
            profileName = a2.profileName,
            coversScreen = if not FFlagEnableGroupHeader then nil else a2.coversScreen,
        }
    end)
    local sections = v3.sections or {}
    local profileName = v3.profileName
    local v6, v7 = React.useState(nil)
    local v8 = useLocalization({
        about = TextKeys.About,
        aboutHeading = {TextKeys.AboutDetailsHeading, name = profileName or ""},
    })
    local v9 = v6
    local v10 = v6 ~= nil

    if not FFlagEnableSplitPane then
        if FFlagEnableGroupHeader and v3.coversScreen == true then
            v9 = nil
            v10 = true
        end
    elseif v4 or FFlagEnableGroupHeader and v3.coversScreen == true then
        v9 = nil
        v10 = true
    end

    local createElement = React.createElement
    local v11 = {ref = v7, Size = UDim2.fromScale(1, 1)}
    local v12 = {}

    if not v10 then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local v13 = {gui = v9}
        v13.DisplayOrder = if not FFlagTrustedFriendStarEnabled then
            nil
        else
            if v9 ~= nil then nil else 2147483646
        local v14 = {}
        local createElement_3 = React.createElement
        local Root = Sheet.Root
        local v15 = {
            isOpen = true,
            preferCenterSheet = true,
            defaultSnapPointIndex = 1,
            ref = if not FFlagEnableGroupHeader then nil else if v3.coversScreen ~= true then nil else v5,
            onClose = u17,
            snapPoints = u132,
        }
        local v16 = {}
        local createElement_4 = React.createElement
        local Header = Sheet.Header
        local v17 = {}
        local createElement_5 = React.createElement
        local v18 = {LayoutOrder = 1, tag = "size-full-0 auto-y text-heading-small text-align-x-left"}
        local aboutHeading = if not profileName then v8.about else v8.aboutHeading
        v18.Text = aboutHeading
        v17.HeaderContent = createElement_5(Text, v18)
        v16.Header = createElement_4(
            Header,
            {hasCloseAffordance = true},
            v17
        )
        v16.Content = React.createElement(
            Sheet.Content,
            nil,
            {
                Contents = React.createElement(
                    View,
                    {
                        tag = "col align-x-center gap-xlarge padding-bottom-large",
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    {
                        ContentSections = React.createElement(
                            React.Fragment,
                            {},
                            sections
                        ),
                    }
                ),
            }
        )
        v14.AboutSheet = createElement_3(Root, v15, v16)
        v1 = createElement_2(OverlayProvider, v13, v14) or nil
    end

    v12.Overlay = v1

    return createElement(View, v11, v12)
end

return function(a1)
    -- Line: 291
    -- upvalues: FFlagProfileAboutDetailsUseSheet (val), AboutDetailsSheetFoundation (val)
    -- upvalues: AboutDetailsSheetLegacy (val)
    if FFlagProfileAboutDetailsUseSheet then
        return AboutDetailsSheetFoundation(a1)
    end

    return AboutDetailsSheetLegacy(a1)
end