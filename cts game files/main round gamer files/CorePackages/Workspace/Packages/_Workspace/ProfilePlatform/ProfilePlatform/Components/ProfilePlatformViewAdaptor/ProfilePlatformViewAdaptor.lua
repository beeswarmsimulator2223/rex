-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformViewAdaptor.ProfilePlatformViewAdaptor
-- Decompile time: 16.63 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local InputUi = require(Parent.InputUi)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local useScreenSize = RobloxAppHooks.useScreenSize
local useTopBarHeight = RobloxAppHooks.useTopBarHeight
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local ProfileTopBar = require(ProfilePlatform.Components.ProfileTopBar)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local useProfileCardWidth = require(ProfilePlatform.Hooks.useProfileCardWidth)
local useProfileCardWidth_2 = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local getPeekViewOpenHeightByProfileType = require(ProfilePlatform.Utils.getPeekViewOpenHeightByProfileType)
local getSafeAreaSize = InputUi.getSafeAreaSize
local useProfilePeekViewHeight = require(ProfilePlatform.Hooks.useProfilePeekViewHeight)
local useShouldShowContextualInformation = require(ProfilePlatform.Hooks.useShouldShowContextualInformation)
local Constants = require(ProfilePlatform.Common.Constants)
local Presence = require(ProfilePlatform.Rodux.Presence)
local convertPresenceEnum = require(ProfilePlatform.Utils.convertPresenceEnum)
local useEffectOnMount = RoactUtils.Hooks.useEffectOnMount
local Enums = require(ProfilePlatform.Common.Enums)
local ProfileModalView = require(script.Parent.ProfileModalView)
local ProfileFullView = require(script.Parent.ProfileFullView)
local ProfilePlatformPage = require(ProfilePlatform.Components.ProfilePlatformPage)
local ProfilePeekView = require(script.Parent.ProfilePeekView)
local isPeekViewStateFullyOpen = require(ProfilePlatform.Utils.isPeekViewStateFullyOpen)
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local FFlagSwitchProfileWidthHookToSocialCommon = require(Parent.SharedFlags).FFlagSwitchProfileWidthHookToSocialCommon
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local u134 = require(Parent.DataHydration).Presence.PresenceStore.get()
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local SplitPane = if not FFlagEnableSplitPane then nil else require(Parent.SplitPane)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local u148 = {skipFetch = true}

return function(a1)
    -- Line: 51
    -- upvalues: useProfileWrapperContext (val), useProfileScrollContext (val), useScreenSize (val)
    -- upvalues: useTopBarHeight (val), React (val), useSelector (val), useProfileFormFactor (val), Enums (val)
    -- upvalues: FFlagEnableSplitPane (val), SplitPane (val), useSignalState (val), ProfilePlatformPage (val)
    -- upvalues: ProfileTopBar (val), getSafeAreaSize (val), FFlagProfilePlatformNewProfileHeader (val)
    -- upvalues: FFlagSwitchProfileWidthHookToSocialCommon (val), useProfileCardWidth_2 (val), useProfileCardWidth (val)
    -- upvalues: Constants (val), useEffectOnMount (val), u134 (val), useGetPresenceByUserId (val), u148 (val)
    -- upvalues: convertPresenceEnum (val), Presence (val), useShouldShowContextualInformation (val)
    -- upvalues: useProfilePeekViewHeight (val), getPeekViewOpenHeightByProfileType (val), ProfileFullView (val)
    -- upvalues: ProfileModalView (val), ProfilePeekView (val), FFlagProfileInspectAvatarSlideIn (val)
    -- upvalues: FFlagProfileInspectAvatarShopChip (val), FFlagProfilePlatformSeededPymk (val)
    -- upvalues: isPeekViewStateFullyOpen (val)
    -- types: a1: table
    local v1
    local v2 = useProfileWrapperContext()
    local u4 = useProfileScrollContext()
    local profileType = v2.profileType
    local previousView = v2.navigateTo.previousView
    local v3 = useScreenSize()
    local v4 = useTopBarHeight()
    local v5 = v2.mountAsFullView or false
    local v6 = {previousView}
    local u19 = React.useCallback(
        function() -- Line: 60; upvalues: previousView (val)
            previousView(false)
        end,
        v6
    )
    local v7 = {previousView}
    local v8 = React.useCallback(
        function() -- Line: 65; upvalues: previousView (val)
            previousView(true)
        end,
        v7
    )
    v6 = useSelector(function(a1) -- Line: 70
        return a1.GlobalGuiInset
    end)
    v7 = useProfileFormFactor()
    local v9 = v7.formFactor == Enums.ProfileFormFactor.Wide
    local v10 = false

    if FFlagEnableSplitPane then
        local v11 = useSignalState(SplitPane.SplitPaneStore.getStore().getSupportPaneModeIfActive)
        v1 = false

        if v11 ~= nil then
            v1 = SplitPane.SplitPaneVariant.getProfileSplitPaneEligibility(v11) ~= nil
        end

        v10 = v1
    end

    local v12 = React.useCallback(
        function() -- Line: 85; upvalues: React (upval), ProfilePlatformPage (upval)
            return React.createElement(
                ProfilePlatformPage,
                {}
            )
        end,
        {}
    )
    local u63 = FFlagEnableSplitPane and v10
    local v13 = if not FFlagEnableSplitPane then {} else {u19, u63}
    v1 = React.useCallback(
        function()
            -- Line: 91
            -- upvalues: React (upval), ProfileTopBar (upval), u19 (val), FFlagEnableSplitPane (upval), u63 (val)
            return React.createElement(
                ProfileTopBar,
                {
                    transparentBackground = true,
                    navigateBack = u19,
                    hideNavigationButton = if not FFlagEnableSplitPane then nil else u63,
                }
            )
        end,
        v13
    )
    local v14 = getSafeAreaSize(v3, v6)
    v13 = if not FFlagProfilePlatformNewProfileHeader then
        math.min(v14.X.Offset, Constants.MAXIMUM_CONTAINER_WIDTH)
    else
        if not FFlagSwitchProfileWidthHookToSocialCommon then
            useProfileCardWidth(v9)
        else
            useProfileCardWidth_2()
    local v15 = nil

    if FFlagProfilePlatformNewProfileHeader then
        local profileId = v2.profileId
        useEffectOnMount(function() -- Line: 111; upvalues: u134 (upval), profileId (val)
            u134.RefreshPresenceByUserId((tostring(profileId)))
        end)

        local v16 = useGetPresenceByUserId(profileId, u148)
        v15 = useProfilePeekViewHeight(v13, (useShouldShowContextualInformation((convertPresenceEnum(v16 and v16.userPresenceType or Presence.Enums.PresenceType.Offline, v16 and v16.universeId ~= "" and tonumber(v16.universeId) or nil)))))
    end

    local v17 = if not FFlagProfilePlatformNewProfileHeader then
        getPeekViewOpenHeightByProfileType(profileType)
    else
        if profileType ~= Enums.ProfileTypes.User then
            getPeekViewOpenHeightByProfileType(profileType)
        else
            v15
    local v18 = if not (v14.Y.Offset - v4 < v17) then
        UDim.new(0, v17)
    else
        UDim.new(1, 0)

    if v7.isFullView then
        return React.createElement(
            ProfileFullView,
            {renderContent = v12, navigateBack = u19}
        )
    end

    if v9 then
        return React.createElement(
            ProfileModalView,
            {
                renderContent = v12,
                renderTopBar = v1,
                topBarHeight = v4,
                viewWidth = v13,
                fillPane = v10,
                navigateBack = u19,
            }
        )
    end

    local createElement_3 = React.createElement
    local v19 = {
        bottomDockedContainerHeight = 0,
        briefViewContentHeight = v18,
        contentSlot = v12(),
        fullViewContentHeight = UDim.new(1, 0),
        mountAsFullView = v5,
        onClosed = v8,
    }
    v19.onViewStateChanged = if FFlagProfileInspectAvatarSlideIn then
        function(a1)
            -- Line: 167
            -- upvalues: FFlagProfileInspectAvatarSlideIn (upval), FFlagProfileInspectAvatarShopChip (upval), u4 (val)
            -- upvalues: isPeekViewStateFullyOpen (upval), FFlagProfilePlatformSeededPymk (upval)
            if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
                u4.setIsPeekViewFullyOpen(isPeekViewStateFullyOpen(a1))
            end

            if FFlagProfilePlatformSeededPymk and u4.setPeekViewState then
                u4.setPeekViewState(a1)
            end
        end
    else
        if FFlagProfileInspectAvatarShopChip then
            function(a1)
                -- Line: 167
                -- upvalues: FFlagProfileInspectAvatarSlideIn (upval), FFlagProfileInspectAvatarShopChip (upval)
                -- upvalues: u4 (val), isPeekViewStateFullyOpen (upval), FFlagProfilePlatformSeededPymk (upval)
                if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
                    u4.setIsPeekViewFullyOpen(isPeekViewStateFullyOpen(a1))
                end

                if FFlagProfilePlatformSeededPymk and u4.setPeekViewState then
                    u4.setPeekViewState(a1)
                end
            end
        else
            if not FFlagProfilePlatformSeededPymk then
                nil
            else
                function(a1)
                    -- Line: 167
                    -- upvalues: FFlagProfileInspectAvatarSlideIn (upval), FFlagProfileInspectAvatarShopChip (upval)
                    -- upvalues: u4 (val), isPeekViewStateFullyOpen (upval), FFlagProfilePlatformSeededPymk (upval)
                    if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
                        u4.setIsPeekViewFullyOpen(isPeekViewStateFullyOpen(a1))
                    end

                    if FFlagProfilePlatformSeededPymk and u4.setPeekViewState then
                        u4.setPeekViewState(a1)
                    end
                end
    v19.peekViewState = if not FFlagProfilePlatformSeededPymk then nil else u4.peekViewState
    v19.topBarHeight = v4
    v19.topBarSlot = v1()
    v19.viewWidth = UDim.new(0, v14.X.Offset)

    function v19.transitionPercentCallback(a1) -- Line: 182; upvalues: u4 (val); types: a1: number
        u4.setPeekViewOpenPercent(a1)
    end

    v19.profileType = if not FFlagProfilePlatformNewProfileHeader then nil else profileType

    return createElement_3(ProfilePeekView, v19)
end