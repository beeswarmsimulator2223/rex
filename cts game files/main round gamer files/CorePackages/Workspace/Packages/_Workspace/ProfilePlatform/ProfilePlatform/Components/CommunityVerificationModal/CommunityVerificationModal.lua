-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CommunityVerificationModal.CommunityVerificationModal
-- Decompile time: 10.01 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local useNavigationProps = RobloxAppNavigation.useNavigationProps
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    RobloxAppNavigation.NavigationCommands
local useNavigation = (require(Parent.Navigation)).useNavigation
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local getAvailableCommunityComponents = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local FFlagEnableGroupHeader = (require(Parent.SharedFlags)).FFlagEnableGroupHeader

return function(a1)
    -- Line: 38
    -- upvalues: useStyle (val), useDispatch (val), useNavigation (val), FFlagEnableGroupHeader (val)
    -- upvalues: useProfileWrapperContext (val), useScreenSize (val), useLocalization (val), TextKeys (val)
    -- upvalues: useNavigationProps (val), React (val), AppPage (val), UrlBuilder (val), getProfilePlatform (val)
    -- upvalues: getAvailableCommunityComponents (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), Enums (val), InteractiveAlert (val), StyledTextLabel (val), ButtonType (val)
    -- types: a1: table
    local v1
    local u2 = useStyle()
    local u4 = useDispatch()
    local u6 = useNavigation()
    local profileType = nil
    local profileId = nil

    if not FFlagEnableGroupHeader then
        v1 = useProfileWrapperContext()
        profileType = v1.profileType
        profileId = v1.profileId
    end

    v1 = useScreenSize()
    local onClose = if not FFlagEnableGroupHeader then nil else a1.onClose
    local u34 = useLocalization({
        continue = TextKeys.Continue,
        cancel = TextKeys.Cancel,
        verificationRequired = TextKeys.VerificationRequired,
        contentTextHigh = TextKeys.ContentTextHigh,
        contentTextMedium = TextKeys.ContentTextMedium,
        contentTextLow = TextKeys.ContentTextLow,
    })
    local u44 = if not FFlagEnableGroupHeader then
        useNavigationProps(function(a1, a2) -- Line: 66
            return {disabledReason = a2.disabledReason}
        end)
    else
        {disabledReason = a1.disabledReason}
    local v2 = {u4, u34, u6, onClose}
    local v3 = React.useCallback(
        function()
            -- Line: 73
            -- upvalues: AppPage (upval), UrlBuilder (upval), u34 (val), u6 (val), FFlagEnableGroupHeader (upval)
            -- upvalues: onClose (val), u4 (val), getProfilePlatform (upval), profileType (ref), profileId (ref)
            -- upvalues: getAvailableCommunityComponents (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), NavigateDown (upval)
            local v1 = {
                name = AppPage.GenericWebPage,
                detail = UrlBuilder.static.settings.account(),
                extraProps = {
                    title = u34.verificationRequired,
                    onClose = function()
                        -- Line: 79
                        -- upvalues: u6 (upval), FFlagEnableGroupHeader (upval), onClose (upval), u4 (upval)
                        -- upvalues: getProfilePlatform (upval), profileType (upval), profileId (upval)
                        -- upvalues: getAvailableCommunityComponents (upval)
                        u6.goBack()

                        if not FFlagEnableGroupHeader then
                            u4(
                                getProfilePlatform.API({
                                    includeComponentOrdering = true,
                                    profileType = profileType,
                                    profileId = profileId,
                                    components = getAvailableCommunityComponents(),
                                })
                            )
                            return
                        end

                        if not onClose then
                            return
                        end

                        onClose()
                    end,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u4(NavigateDown(v1))
        end,
        v2
    )
    local v4 = {u6}
    local v5 = React.useCallback(
        function() -- Line: 103; upvalues: u6 (val)
            u6.goBack()
        end,
        v4
    )
    local u75 = {}
    u75[Enums.DisabledReasons.InsufficientVerificationLevelHigh] = u34.contentTextHigh
    u75[Enums.DisabledReasons.InsufficientVerificationLevelMedium] = u34.contentTextMedium
    u75[Enums.DisabledReasons.InsufficientVerificationLevelLow] = u34.contentTextLow

    return (React.createElement(
        InteractiveAlert,
        {
            title = u34.verificationRequired,
            screenSize = v1,
            middleContent = function() -- Line: 117; upvalues: React (upval), StyledTextLabel (upval), u75 (val), u44 (ref), u2 (val)
                return React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY},
                    {
                        Content = React.createElement(
                            StyledTextLabel,
                            {
                                layoutOrder = 1,
                                fluidSizing = false,
                                text = u75[u44.disabledReason],
                                fontStyle = u2.Font.Body,
                                colorStyle = u2.Theme.TextDefault,
                                size = UDim2.fromScale(1, 0),
                                automaticSize = Enum.AutomaticSize.Y,
                            }
                        ),
                    }
                )
            end,
            buttonStackInfo = {
                buttons = {
                    {
                        buttonType = ButtonType.Secondary,
                        props = {onActivated = v5, text = u34.cancel},
                    },
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {onActivated = v3, text = u34.continue},
                    },
                },
                forcedFillDirection = Enum.FillDirection.Horizontal,
            },
        }
    ))
end