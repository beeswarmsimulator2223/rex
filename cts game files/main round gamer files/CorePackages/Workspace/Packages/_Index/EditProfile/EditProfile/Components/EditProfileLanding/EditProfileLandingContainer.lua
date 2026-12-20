-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditProfileLanding.EditProfileLandingContainer
-- Decompile time: 14.35 ms

local v1
local EditProfile = script:FindFirstAncestor("EditProfile")
local IXPService = game:GetService("IXPService")
local Parent = EditProfile.Parent
local EditProfileLanding = require(EditProfile.Components.EditProfileLanding.EditProfileLanding)
local EditProfileLandingV2 = require(EditProfile.Components.EditProfileLanding.EditProfileLandingV2)
local FFlagEditProfileLandingV2Enabled = require(EditProfile.Flags.FFlagEditProfileLandingV2Enabled)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useEffect = React.useEffect
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local u42 = (require(Parent.UserProfiles)).Stores.UserProfileStore.get()
local EditProfileStore = require(EditProfile.Stores.EditProfileStore)
local ProfileRefreshSignal = require(Parent.ProfilePlatformCommon).Signals.ProfileRefreshSignal
local Enums = require(EditProfile.Common.Enums)
local Constants = require(EditProfile.Common.Constants)
local useLocalRobuxBalance = require(Parent.RobloxAppHooks).useLocalRobuxBalance
local useRealNamesInDisplayNamesEnabled = require(EditProfile.Hooks.useRealNamesInDisplayNamesEnabled)
local FocusNavigatorWrapper = require(EditProfile.Utils.FocusNavigatorWrapper)
local FFlagEditProfilePPEStartOnEmotesPage = require(EditProfile.Flags.FFlagEditProfilePPEStartOnEmotesPage)
local FFlagEditProfileUsernameServerPrice = require(EditProfile.Flags.FFlagEditProfileUsernameServerPrice)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local Signals = require(Parent.Signals)
local DataHydrationTypes = (require(Parent.DataHydration)).DataHydrationTypes
local u93 = Signals.createSignal("")
local AnalyticsServiceV2 = require(EditProfile.Analytics.AnalyticsServiceV2)
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagSplitPaneFullBleedEditProfile = require(Parent.SharedFlags).FFlagSplitPaneFullBleedEditProfile
local FFlagAXPPEReturnToEntrySurface = require(Parent.SharedFlags).FFlagAXPPEReturnToEntrySurface
local FFlagEditProfileImageV2Enabled = require(Parent.SharedFlags).FFlagEditProfileImageV2Enabled
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local RoactNavigation = require(Parent.RoactNavigation)
local NavigationEvents = RoactNavigation.NavigationEvents
local u129 = game:DefineFastString("EditProfileIXPLayer", "Social.EditProfilePage")

local function getHostRoute(a1) -- Line: 60
    local v1 = a1._dangerouslyGetParent()
    local state = v1 and v1.state

    if state and state.routeName then
        return state
    end

    return nil
end

local function getCoveredPage(a1, a2) -- Line: 67
    local v1, v2
    local v3 = a1
    local v4 = v3._dangerouslyGetParent()

    while v4 do
        v3 = v4
        v4 = if not v3._dangerouslyGetParent then nil else v3._dangerouslyGetParent()
    end

    local routes = v3.state.routes

    if not routes then
        return nil, nil
    end

    for i, j in routes do
        if j.routeName == v5.routeName and i > 1 then
            v1 = routes[i - 1]
            v2 = if not v1.routes then
                v1
            else
                if not v1.index then v1 else v1.routes[v1.index]

            return v2.routeName, v2.params
        end
    end

    return nil, nil
end

local function openEditProfileImageFromProfilePlatform(a1, a2)
    -- Line: 95
    -- upvalues: FFlagAXEnableProfileTab (val), Enums (val)
    -- types: a2: table?
    local v1 = {}

    if a2 and a2.mode then
        v1.mode = a2.mode
    end

    if FFlagAXEnableProfileTab and a1.getParam and a1.getParam("fullBleed") == true then
        v1.fullBleed = true
    end

    if next(v1) == nil then
        a1.navigate(Enums.Screens.EditProfileImageProfilePlatform)
        return
    end

    a1.navigate(Enums.Screens.EditProfileImageProfilePlatform, v1)
end

return function(a1)
    -- Line: 115
    -- upvalues: useLocalUserId (val), useRealNamesInDisplayNamesEnabled (val), ProfileRefreshSignal (val), React (val)
    -- upvalues: FocusNavigationUtils (val), ReactFocusNavigation (val), useEffect (val), FFlagAXEnableProfileTab (val)
    -- upvalues: FFlagSplitPaneFullBleedEditProfile (val), Parent (val), AnalyticsServiceV2 (val), Enums (val)
    -- upvalues: Constants (val), useLocalRobuxBalance (val), FFlagEditProfileUsernameServerPrice (val)
    -- upvalues: EditProfileStore (val), useSignalState (val), FFlagEditProfileImageV2Enabled (val)
    -- upvalues: openEditProfileImageFromProfilePlatform (val), FFlagAXPPEReturnToEntrySurface (val)
    -- upvalues: FFlagEditProfilePPEStartOnEmotesPage (val), getCoveredPage (val), RoactNavigation (val), u42 (val)
    -- upvalues: u93 (val), DataHydrationTypes (val), FocusNavigatorWrapper (val), NavigationEvents (val)
    -- upvalues: IXPService (val), u129 (val), FFlagEditProfileLandingV2Enabled (val), EditProfileLandingV2 (val)
    -- upvalues: Cryo (val), EditProfileLanding (val)
    -- types: a1: table
    local u2 = useLocalUserId()
    local v1 = useRealNamesInDisplayNamesEnabled()

    local function v2() -- Line: 118; upvalues: ProfileRefreshSignal (upval), a1 (val)
        ProfileRefreshSignal.notifyProfileRefresh()
        a1.navigation.pop()
    end

    local u9 = React.useRef(nil)
    local u10 = {}
    local u15 = FocusNavigationUtils.useAutoFocus(u10, 0.1)
    local u20 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    local v3 = {u15}

    useEffect(
        function() -- Line: 128; upvalues: u10 (val), u9 (val), u20 (val), u15 (val)
            u10[1] = u9.current
            local u13 = nil

            if u20 and u20.focusedGuiObject:getValue() ~= nil and u15 then
                u13 = u15()
            end

            return function() -- Line: 134; upvalues: u13 (ref)
                if u13 then
                    u13.cancel()
                end
            end
        end,
        v3
    )

    local u32 = FFlagAXEnableProfileTab

    if u32 then
        u32 = a1.navigation.getParam("fullBleed") == true
    end

    local v4 = u32

    if FFlagSplitPaneFullBleedEditProfile then
        v3 = React.useContext(require(Parent.SplitPane).PaneHostContext)
        v4 = if v3 ~= nil then not v3.isFullScreen else u32
    end

    local function showToast(a1_2) -- Line: 162; upvalues: a1 (val), Enums (upval); types: a1_2: string
        a1.navigation.goBack()

        a1.navigation.navigate(
            Enums.Screens.EditProfileToast,
            {text = a1_2}
        )
    end

    local u56 = a1.navigation.getParam(Constants.EditUserNameWebView)

    local function u57() -- Line: 169; upvalues: a1 (val), Enums (upval)
        a1.navigation.navigate(Enums.Screens.UsernameInsufficientFundsModal)
    end

    local u59 = useLocalRobuxBalance()
    local u73 = nil

    if FFlagEditProfileUsernameServerPrice then
        u73 = useSignalState((EditProfileStore.getUsernameChangePrice((tostring(u2)))).data)
    end

    local v5 = {u2}
    local v6 = React.useMemo(
        function() -- Line: 250; upvalues: u42 (upval), u2 (val)
            return u42.fetchNamesByUserIds({(tostring(u2))})
        end,
        v5
    )

    useEffect(
        function() -- Line: 253; upvalues: AnalyticsServiceV2 (upval)
            AnalyticsServiceV2.sendEditProfileOpened()
        end,
        {}
    )

    local v7 = useSignalState(v6)
    v5 = not v7 or v7.status ~= "success"
    local data = v7 and v7.data and v7.data[1]
    local getUsername = if not data then u93 else data.names.getUsername
    local getDisplayName = if not data then u93 else data.names.getDisplayName
    local v8 = useSignalState(getUsername) or ""
    local v9 = useSignalState(getDisplayName) or ""
    local v10 = EditProfileStore.getDescription(u2)
    local v11 = (useSignalState(v10.status)) == DataHydrationTypes.DataStatus.NotReady
    local v12 = {
        userId = u2,
        fullBleed = v4,
        onClose = v2,
        username = v8,
        displayName = v9,
        areNamesLoading = v5,
        bioText = useSignalState(v10.data) or "",
        isBioLoading = v11,
        isPolicyEnabled = v1,
        settingButtonOnActivated = {
            displayName = function() -- Line: 154; upvalues: AnalyticsServiceV2 (upval), a1 (val), Enums (upval), u32 (val)
                AnalyticsServiceV2.sendDisplayNameModalOpened()

                a1.navigation.navigate(
                    Enums.Screens.EditProfileSubScreen,
                    {screen = Enums.Screens.EditDisplayName, fullBleed = u32}
                )
            end,
            username = function()
                -- Line: 180
                -- upvalues: FFlagEditProfileUsernameServerPrice (upval), u73 (ref), Constants (upval), u59 (val)
                -- upvalues: u56 (val), showToast (val), a1 (val), Enums (upval), u57 (val), AnalyticsServiceV2 (upval)
                local priceInRobux = if not FFlagEditProfileUsernameServerPrice then
                    Constants.ChangeUsernamePrice
                else
                    u73 and u73.priceInRobux
                local isFreeUsernameChange = FFlagEditProfileUsernameServerPrice

                if isFreeUsernameChange then
                    isFreeUsernameChange = false

                    if u73 ~= nil then
                        isFreeUsernameChange = u73.isFreeUsernameChange
                    end
                end

                if isFreeUsernameChange or priceInRobux == nil then
                    u56(showToast)
                elseif not (priceInRobux <= u59) then
                    a1.navigation.navigate(
                        Enums.Screens.UsernameInsufficientFundsModal,
                        {robux = priceInRobux - u59, navigateDownToPurchaseRobux = u57}
                    )
                else
                    u56(showToast)
                end

                AnalyticsServiceV2.sendEditUsernameOpened()
            end,
            bio = function() -- Line: 206; upvalues: a1 (val), Enums (upval), u32 (val)
                a1.navigation.navigate(
                    Enums.Screens.EditProfileSubScreen,
                    {screen = Enums.Screens.EditBio, fullBleed = u32}
                )
            end,
            avatar = function()
                -- Line: 213
                -- upvalues: AnalyticsServiceV2 (upval), FFlagEditProfileImageV2Enabled (upval)
                -- upvalues: openEditProfileImageFromProfilePlatform (upval), a1 (val)
                -- upvalues: FFlagAXPPEReturnToEntrySurface (upval), FFlagEditProfilePPEStartOnEmotesPage (upval)
                -- upvalues: Enums (upval), getCoveredPage (upval), RoactNavigation (upval)
                AnalyticsServiceV2.sendOpenAvatarMarketplace()

                if FFlagEditProfileImageV2Enabled then
                    openEditProfileImageFromProfilePlatform(a1.navigation)
                    return
                end

                if FFlagAXPPEReturnToEntrySurface then
                    local ProfilePictureEditorEmotes = if not FFlagEditProfilePPEStartOnEmotesPage then
                        Enums.Screens.ProfilePictureEditorCamera
                    else
                        Enums.Screens.ProfilePictureEditorEmotes
                    local v1 = a1.navigation._dangerouslyGetParent()
                    local state = v1 and v1.state
                    local v2 = if not state then nil else if not state.routeName then nil else state

                    if v2 then
                        local v3
                        v3, v1 = getCoveredPage(a1.navigation, v2)

                        a1.navigation.navigate(
                            ProfilePictureEditorEmotes,
                            {
                                entryOrigin = {
                                    screenName = v2.routeName,
                                    screenParams = v2.params,
                                    reopenAction = RoactNavigation.Actions.navigate({
                                        routeName = a1.navigation.state.routeName,
                                        params = a1.navigation.state.params,
                                    }),
                                    coveredScreenName = v3,
                                    coveredScreenParams = v1,
                                },
                            }
                        )

                        return
                    end
                end

                if FFlagEditProfilePPEStartOnEmotesPage then
                    a1.navigation.navigate(Enums.Screens.ProfilePictureEditorEmotes)
                    return
                end

                a1.navigation.navigate(Enums.Screens.ProfilePictureEditorCamera)
            end,
        },
        firstItemRef = u9,
    }
    local v13 = {
        EditProfileLandingExposureLogger = React.createElement(
            NavigationEvents,
            {
                onDidFocus = function() -- Line: 304; upvalues: IXPService (upval), u129 (upval)
                    IXPService:LogUserLayerExposure(u129)
                end,
            }
        ),
    }
    local v14 = if not FFlagEditProfileLandingV2Enabled then
        React.createElement(EditProfileLanding, v12)
    else
        React.createElement(
            EditProfileLandingV2,
            Cryo.Dictionary.join(
                v12,
                {
                    onProfileFramesActivated = function()
                        -- Line: 272
                        -- upvalues: openEditProfileImageFromProfilePlatform (upval), a1 (val), Enums (upval)
                        openEditProfileImageFromProfilePlatform(
                            a1.navigation,
                            {mode = Enums.EditProfileImageMode.FramesOnly}
                        )
                    end,
                }
            )
        )
    v13.EditProfileLanding = v14

    return (FocusNavigatorWrapper(
        {onClose = v2},
        v13
    ))
end