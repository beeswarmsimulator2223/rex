-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useActionsComponentRequest
-- Decompile time: 3.63 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)

require(Parent.SocialCommon)
require(ProfilePlatform.Types.Component)

local buildUserActionsComponent = require(ProfilePlatform.Hooks.buildUserActionsComponent)
local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useAreWebViewsSupported = require(ProfilePlatform.Hooks.useAreWebViewsSupported)
local useIsProfileQrCodeEnabled = require(ProfilePlatform.Hooks.useIsProfileQrCodeEnabled)
local useCanRenderTransferOnProfile = require(ProfilePlatform.Hooks.useCanRenderTransferOnProfile)
local useCanSeeChatTab = require(ProfilePlatform.Hooks.useCanSeeChatTab)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local FFlagProfilePlatformEnableCurrencyTransfer = (require(Parent.SharedFlags)).FFlagProfilePlatformEnableCurrencyTransfer

return function()
    -- Line: 20
    -- upvalues: useProfileWrapperContext (val), getDeepValue (val), useAreWebViewsSupported (val)
    -- upvalues: useIsProfileQrCodeEnabled (val), useCanRenderTransferOnProfile (val), useCanSeeChatTab (val)
    -- upvalues: useLocalUserId (val), React (val), buildUserActionsComponent (val)
    -- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (val)
    local v1 = useProfileWrapperContext()
    local u5 = getDeepValue(v1, "sourceInfo.contextualInfoType")
    local u7 = useAreWebViewsSupported()
    local u9 = useIsProfileQrCodeEnabled()
    local u11 = useCanRenderTransferOnProfile()
    local u13 = useCanSeeChatTab()
    local v2 = useLocalUserId()
    local u23 = (tostring(v1.profileId)) == tostring(v2)

    return React.useMemo(
        function()
            -- Line: 31
            -- upvalues: buildUserActionsComponent (upval), u5 (val), u7 (val), u9 (val)
            -- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (upval), u11 (val), u13 (val), u23 (val)
            return buildUserActionsComponent(
                u5,
                {
                    areWebViewsSupported = u7,
                    isProfileQrCodeEnabled = u9,
                    canRenderTransferInProfile = if not FFlagProfilePlatformEnableCurrencyTransfer then false else u11,
                    canSeeChatTab = u13,
                    isSelfView = u23,
                }
            )
        end,
        {
            u5,
            u7,
            u9,
            if not FFlagProfilePlatformEnableCurrencyTransfer then nil else u11,
            u13,
            u23,
        }
    )
end