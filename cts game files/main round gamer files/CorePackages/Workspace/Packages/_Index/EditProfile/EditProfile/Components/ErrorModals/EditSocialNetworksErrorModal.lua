-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.ErrorModals.EditSocialNetworksErrorModal
-- Decompile time: 2.64 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local TextKeys = require(EditProfile.Common.TextKeys)
local Constants = require(EditProfile.Common.Constants)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useNavigationProps = (require(Parent.RobloxAppNavigation)).useNavigationProps
local useNavigation = require(Parent.Navigation).useNavigation
local FocusNavigatorWrapper = require(EditProfile.Utils.FocusNavigatorWrapper)
local FFlagEditProfileFixFocusNavigation = require(EditProfile.Flags.FFlagEditProfileFixFocusNavigation)

return function()
    -- Line: 18
    -- upvalues: useNavigationProps (val), useNavigation (val), useScreenSize (val), useLocalization (val)
    -- upvalues: TextKeys (val), Constants (val), FFlagEditProfileFixFocusNavigation (val), FocusNavigatorWrapper (val)
    -- upvalues: React (val), InteractiveAlert (val), ButtonType (val)
    local v1 = useNavigationProps(function(a1, a2) -- Line: 19
        return {errorCode = a2.errorCode}
    end)
    local u4 = useNavigation()
    local v2 = useScreenSize()
    local v3 = useLocalization({
        title = TextKeys.SocialNetworksError,
        InvalidFacebook = TextKeys.InvalidFacebook,
        InvalidX = TextKeys.InvalidX,
        InvalidYouTube = TextKeys.InvalidYouTube,
        InvalidTwitch = TextKeys.InvalidTwitch,
        InvalidGuilded = TextKeys.InvalidGuilded,
        OK = TextKeys.OK,
    })
    local v4 = {}
    v4[Constants.SocialNetworksErrorCodes.Facebook] = v3.InvalidFacebook
    v4[Constants.SocialNetworksErrorCodes.Twitter] = v3.InvalidX
    v4[Constants.SocialNetworksErrorCodes.YouTube] = v3.InvalidYouTube
    v4[Constants.SocialNetworksErrorCodes.Twitch] = v3.InvalidTwitch
    v4[Constants.SocialNetworksErrorCodes.Guilded] = v3.InvalidGuilded
    local v5 = v4[v1.errorCode]

    local function onClose() -- Line: 45; upvalues: u4 (val)
        u4.goBack()
    end

    if FFlagEditProfileFixFocusNavigation then
        return FocusNavigatorWrapper(
            {onClose = onClose},
            {
                React.createElement(
                    InteractiveAlert,
                    {
                        screenSize = v2,
                        title = v3.title,
                        bodyText = v5,
                        buttonStackInfo = {
                            buttons = {
                                {
                                    buttonType = ButtonType.PrimarySystem,
                                    props = {onActivated = onClose, text = v3.OK},
                                },
                            },
                        },
                    }
                ),
            }
        )
    end

    return React.createElement(
        InteractiveAlert,
        {
            screenSize = v2,
            title = v3.title,
            bodyText = v5,
            buttonStackInfo = {
                buttons = {
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {onActivated = onClose, text = v3.OK},
                    },
                },
            },
        }
    )
end