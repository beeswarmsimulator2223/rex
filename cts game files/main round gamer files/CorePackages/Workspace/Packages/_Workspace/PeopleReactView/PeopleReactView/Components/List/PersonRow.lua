-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.List.PersonRow
-- Decompile time: 9.87 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local FFlagPeopleTabUseProfileFrameThumbnail = require(PeopleReactView.Flags.FFlagPeopleTabUseProfileFrameThumbnail)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PeopleService = require(Parent.PeopleService)
local SignalsReact = require(Parent.SignalsReact)
local UserProfiles = require(Parent.UserProfiles)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Avatar = Foundation.Avatar
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useSignalBinding = SignalsReact.useSignalBinding
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useIsRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber
local useInExperienceCombinedName = require(PeopleReactView.Hooks.useInExperienceCombinedName)
local PlatformName = require(PeopleReactView.Components.Buttons.PlatformName)
local PersonButtonRow = require(PeopleReactView.Components.List.PersonButtonRow)
local PeoplePageLayoutContext = require(PeopleReactView.PeoplePageLayoutContext)
local formatUsername = UserProfiles.Formatters.formatUsername
local FFlagEnableBlackbirdCheck = (require(Parent.SharedFlags)).FFlagEnableBlackbirdCheck
local FFlagPeopleListButtonOverflow = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)
local u79 = game:DefineFastFlag("PlayerListRefactorUsernameFormatting", false)
local GetFFlagAddPeoplePageCardLayout = (PeopleService.getService("Flags")).GetFFlagAddPeoplePageCardLayout

return function(a1)
    -- Line: 50
    -- upvalues: useTokens (val), useDeviceOrientation (val), RobloxAppEnums (val), React (val)
    -- upvalues: PeoplePageLayoutContext (val), FFlagPeopleListButtonOverflow (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: useIsRobloxSubscriber (val), PeopleService (val), GetFFlagAddPeoplePageCardLayout (val)
    -- upvalues: useInExperienceCombinedName (val), useSignalBinding (val), Avatar (val), InputSize (val)
    -- upvalues: FFlagPeopleTabUseProfileFrameThumbnail (val), Text (val), View (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val), u79 (val), formatUsername (val), PersonButtonRow (val), PlatformName (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait
    local v4 = React.useContext(PeoplePageLayoutContext)
    local isCompact = v3 or FFlagPeopleListButtonOverflow and v4.isCompact
    local v5 = nil

    if FFlagEnableBlackbirdCheck then
        v5 = useIsRobloxSubscriber((tostring(a1.person.UserId)))
    end

    local u32 = React.useRef(nil)
    local useCallback = React.useCallback
    local v6 = {a1.person.UserId}
    local v7 = useCallback(
        function(a1_2) -- Line: 63; upvalues: PeopleService (upval), a1 (val), u32 (val); types: a1_2: userdata?
            PeopleService.getService("FocusNavigationService").registerFrame(a1_2, a1.person.UserId)

            u32.current = a1_2
        end,
        v6
    )

    if not GetFFlagAddPeoplePageCardLayout() then
        local u55 = React.useMemo(
            function() -- Line: 73; upvalues: PeopleService (upval)
                return PeopleService.getService("PeopleListStore")
            end,
            {}
        )
        local useMemo_2 = React.useMemo
        local v8 = {a1.person.UserId}
        v1 = (useSignalBinding(
            (useMemo_2(
                function() -- Line: 77; upvalues: u55 (val), a1 (val)
                    return u55.getProfile(a1.person.UserId)
                end,
                v8
            ))
        )):map(function(a1_2) -- Line: 83; upvalues: a1 (val)
            if a1_2 and 0 < (string.len(a1_2)) then
                return a1_2
            end

            return a1.person.DisplayName
        end)
    else
        v1 = useInExperienceCombinedName(a1.person.UserId, a1.person.DisplayName)
    end

    local v9 = React.createElement(
        Avatar,
        {
            LayoutOrder = 1,
            userId = a1.person.UserId,
            size = InputSize.Large,
            backgroundStyle = {
                Color3 = v2.Color.Shift.Shift_300.Color3,
                Transparency = v2.Color.Shift.Shift_300.Transparency,
            },
            includeProfileFrame = FFlagPeopleTabUseProfileFrameThumbnail,
        }
    )
    local v10 = React.createElement(
        Text,
        {
            tag = "text-label-medium auto-xy text-align-x-left text-truncate-end",
            LayoutOrder = 1,
            Text = v1,
            textStyle = {Color3 = v2.Color.Content.Default.Color3},
        }
    )
    local createElement_3 = React.createElement
    local v11 = {
        tag = {
            ["padding-small row bg-surface-200 radius-medium"] = true,
            ["size-full-2600 gap-medium"] = isCompact,
            ["size-full-1500"] = not isCompact,
        },
        LayoutOrder = a1.layoutOrder,
        ref = v7,
    }
    local v12 = {PortraitAvatar = isCompact and v9 or nil}
    local createElement_4 = React.createElement
    local v13 = {}
    local createElement_5 = React.createElement
    local v14 = {Avatar = not isCompact and v9 or nil}
    local createElement_6 = React.createElement
    local v15 = {
        DisplayName = if not FFlagEnableBlackbirdCheck or not v5 then
            v10
        else
            React.createElement(
                View,
                {tag = "row gap-xsmall auto-xy align-y-center", LayoutOrder = 1},
                {
                    Name = v10,
                    SubscriptionBadge = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 2,
                            name = IconName.RobloxPlus,
                            size = IconSize.Small,
                            style = {Color3 = v2.Color.Content.Default.Color3},
                        }
                    ),
                }
            ),
    }
    local createElement_9 = React.createElement
    local v16 = {
        tag = "text-caption-small auto-xy text-align-x-left content-muted text-truncate-end",
        LayoutOrder = 2,
    }
    local v17 = if not u79 then
        "@" .. a1.person.Name
    else
        formatUsername(a1.person.Name)
    v16.Text = v17
    v15.UserName = createElement_9(Text, v16)
    v14.NameContainer = createElement_6(
        View,
        {tag = "col gap-small auto-xy flex-evenly", LayoutOrder = 2},
        v15
    )
    v13.LeftContent = createElement_5(
        View,
        {
            LayoutOrder = 1,
            tag = {
                ["row gap-medium align-y-center text-no-wrap"] = true,
                ["size-full-0 auto-y"] = isCompact,
                ["size-0-full auto-x"] = not isCompact,
            },
        },
        v14
    )
    v13.RightContent = React.createElement(
        View,
        {tag = "row auto-x size-0-1000 gap-medium", LayoutOrder = 2},
        {
            PersonButtonRow = React.createElement(
                PersonButtonRow,
                {
                    userId = a1.person.UserId,
                    index = a1.layoutOrder,
                    personRowRef = u32,
                }
            ),
            PlatformNameSection = React.createElement(
                PlatformName,
                {UserId = a1.person.UserId}
            ),
        }
    )
    v12.RowContent = createElement_4(
        View,
        {
            LayoutOrder = 2,
            tag = {
                ["gap-medium size-full align-y-center text-no-wrap"] = true,
                ["flex-between row"] = not isCompact,
                col = isCompact,
            },
        },
        v13
    )

    return createElement_3(View, v11, v12)
end