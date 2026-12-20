-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.PlayerProfile.PlayerProfile
-- Decompile time: 10.89 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local Visibility = Foundation.Enums.Visibility
local IconButton = Foundation.IconButton
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local RobloxAppEnums = require(CorePackages.Workspace.Packages.RobloxAppEnums)
local useDeviceOrientation = (require(CorePackages.Workspace.Packages.RobloxAppHooks)).useDeviceOrientation
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local useBreakpointXOrLarger = Responsive.useBreakpointXOrLarger
local useDispatch = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useDispatch
local PeopleService = require(CorePackages.Workspace.Packages.PeopleService)
local Enums = require(CorePackages.Workspace.Packages.ProfilePlatform.Enums)
local CurrentlyWearing = require(CorePackages.Workspace.Packages.ProfilePlatform.CurrentlyWearing)
local getProfilePlatform = require(CorePackages.Workspace.Packages.ProfilePlatform.getProfilePlatform)
local useDynamicSizeMargin = require(CorePackages.Workspace.Packages.ProfilePlatform.useDynamicSizeMargin)
local ProfileWrapperContext = require(CorePackages.Workspace.Packages.ProfilePlatform.ProfileWrapperContext)
local FFlagProfilePlatformGracefulVisibility = require(CorePackages.Workspace.Packages.ProfilePlatform.FFlagProfilePlatformGracefulVisibility)
local AddConnectionButton = require(script.Parent.AddConnectionButton)
local ProfileHeader = require(script.Parent.ProfileHeader)

return React.memo(function(a1)
    -- Line: 43
    -- upvalues: useTokens (val), React (val), ProfileWrapperContext (val), PeopleService (val), Players (val)
    -- upvalues: SignalsReact (val), useDeviceOrientation (val), useBreakpointXOrLarger (val), Responsive (val)
    -- upvalues: RobloxAppEnums (val), useDynamicSizeMargin (val), useDispatch (val), Enums (val)
    -- upvalues: FFlagProfilePlatformGracefulVisibility (val), getProfilePlatform (val), View (val), IconButton (val)
    -- upvalues: IconName (val), Text (val), ScrollView (val), Visibility (val), ProfileHeader (val)
    -- upvalues: AddConnectionButton (val), CurrentlyWearing (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = React.useContext(ProfileWrapperContext)
    local profileId = v3.profileId
    local profileType = v3.profileType
    local v4 = React.useMemo(
        function() -- Line: 50; upvalues: PeopleService (upval)
            return PeopleService.getService("FriendStatusStore")
        end,
        {}
    )
    local useMemo_2 = React.useMemo
    local v5 = {a1.userId}
    local v6 = SignalsReact.useSignalState(
        v4.getShouldShowFriendButton(
            a1.userId,
            (useMemo_2(
                function() -- Line: 54; upvalues: a1 (val), Players (upval)
                    if a1.userId then
                        return (Players:GetPlayerByUserId(a1.userId))
                    end

                    return nil
                end,
                v5
            ))
        )
    )
    v5 = useDeviceOrientation()
    local v7 = useBreakpointXOrLarger(Responsive.Keys.Medium)
    local v8 = v5 == RobloxAppEnums.DeviceOrientationMode.Portrait and not v7
    local v9, v10 = useDynamicSizeMargin()
    local v11, u50 = React.useState(true)
    local v12, u55 = React.useState(false)
    local u57 = useDispatch()
    local v13 = {profileId, profileType}

    React.useEffect(
        function()
            -- Line: 75
            -- upvalues: Enums (upval), FFlagProfilePlatformGracefulVisibility (upval), u57 (val)
            -- upvalues: getProfilePlatform (upval), profileId (val), profileType (val), u50 (val), u55 (val)
            local v1 = {
                {component = Enums.Components.CurrentlyWearing},
                {component = Enums.Components.UserProfileHeader},
            }

            if FFlagProfilePlatformGracefulVisibility then
                table.insert(
                    v1,
                    {component = Enums.Components.Friends}
                )
            end

            local API = getProfilePlatform.API
            ;((u57(
                (API({
                    includeComponentOrdering = false,
                    profileId = profileId,
                    profileType = profileType,
                    components = v1,
                    onlyEssentialComponents = if not FFlagProfilePlatformGracefulVisibility then true else nil,
                }))
            )):andThen(function(a1) -- Line: 97; upvalues: u50 (upval), u55 (upval)
                u50(false)
                u55(false)
            end)):catch(function(a1) -- Line: 101; upvalues: u50 (upval), u55 (upval)
                u50(false)
                u55(true)
            end)
        end,
        v13
    )

    if v11 then
        return nil
    end

    if v12 then
        return React.createElement(
            View,
            {tag = "size-full col"},
            {
                BackBar = React.createElement(
                    View,
                    {tag = "size-full-0 auto-y row padding-xsmall", LayoutOrder = 1},
                    {
                        BackButton = React.createElement(
                            IconButton,
                            {icon = IconName.ChevronLargeLeft, onActivated = a1.closePage}
                        ),
                    }
                ),
                ErrorMessage = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y content-default text-title-medium",
                        Text = "Error loading profile",
                        LayoutOrder = 2,
                    }
                ),
            }
        )
    end

    local createElement_4 = React.createElement
    local v14 = {
        BackBar = React.createElement(
            View,
            {tag = "size-full-0 auto-y row padding-xsmall", LayoutOrder = 1},
            {
                BackButton = React.createElement(
                    IconButton,
                    {icon = IconName.ChevronLargeLeft, onActivated = a1.closePage}
                ),
            }
        ),
    }
    local createElement_7 = React.createElement
    local v15 = {
        tag = "size-full",
        LayoutOrder = 2,
        scroll = {
            scrollBarVisibility = Visibility.Auto,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            CanvasSize = UDim2.fromScale(1, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
        },
    }
    v15.layout = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, v2.Padding.XXLarge),
    }
    v15.padding = {top = UDim.new(0, 48)}
    local v16 = {}
    local createElement_8 = React.createElement
    local v17 = {
        ProfileHeader = React.createElement(
            ProfileHeader,
            {layoutOrder = 1, profileId = profileId}
        ),
    }

    if not v6 then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                ZIndex = 2,
                LayoutOrder = 2,
                tag = {
                    ["size-full-0 auto-y"] = v8,
                    ["size-2500-2200 row align-y-center"] = not v8 and not v7,
                    ["size-3000-2200 row align-y-center"] = not v8 and v7,
                },
                padding = if not v8 then nil else {left = UDim.new(0, v9), right = UDim.new(0, v9)},
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -v9, 0, 0),
            },
            {
                AddConnectionButton = React.createElement(
                    AddConnectionButton,
                    {userId = a1.userId}
                ),
            }
        )
    end

    v17.AddConnectionButtonContainer = v1
    v16.ProfileHeaderContainer = createElement_8(
        View,
        {LayoutOrder = 1, tag = {["size-full-0 auto-y"] = true, ["col gap-xxlarge"] = v8}},
        v17
    )
    v16.CurrentlyWearingCarousel = React.createElement(
        CurrentlyWearing,
        {layoutOrder = 3}
    )
    v14.ScrollView = createElement_7(ScrollView, v15, v16)

    return createElement_4(
        View,
        {tag = "size-full padding-bottom-medium", onAbsoluteSizeChanged = v10},
        v14
    )
end)