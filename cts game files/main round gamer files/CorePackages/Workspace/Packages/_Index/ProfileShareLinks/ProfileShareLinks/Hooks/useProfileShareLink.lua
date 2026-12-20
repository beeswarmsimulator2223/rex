-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Hooks.useProfileShareLink
-- Decompile time: 3.03 ms

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local Parent = ProfileShareLinks.Parent
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage

require(Parent.SocialLuaAnalytics)

local ProfileSharePolicyEnum = require(ProfileShareLinks.Enums.ProfileSharePolicyEnum)
local useGetOrGenerateLinkUrl = require(ProfileShareLinks.Hooks.useGetOrGenerateLinkUrl)
local useShortUrl = require(ProfileShareLinks.Hooks.useShortUrl)
local useProfileSharePolicy = require(ProfileShareLinks.Hooks.useProfileSharePolicy)
local useAnalytics = require(ProfileShareLinks.Analytics.useAnalytics)
local EventNames = require(ProfileShareLinks.Analytics.EventNames)
local TextKeys = require(ProfileShareLinks.Common.TextKeys)

return function(a1)
    -- Line: 31
    -- upvalues: useAnalytics (val), useDispatch (val), useProfileSharePolicy (val), useGetOrGenerateLinkUrl (val)
    -- upvalues: useShortUrl (val), useEffectOnce (val), ProfileSharePolicyEnum (val), React (val), EventNames (val)
    -- upvalues: default (val), SetCurrentToastMessage (val), TextKeys (val)
    -- types: a1: table
    local v1
    local enableFetch = if a1.enableFetch ~= nil then a1.enableFetch else true
    local u5 = useAnalytics()
    local u7 = useDispatch()
    local u9 = useProfileSharePolicy()
    local v2 = useGetOrGenerateLinkUrl()
    local u13 = useShortUrl()
    local v3 = not (u13 ~= nil)

    if v3 then
        v3 = false

        if u9 ~= ProfileSharePolicyEnum.Disabled then
            v3 = enableFetch
        end
    end

    useEffectOnce(v2, v3)

    local useCallback = React.useCallback
    v3 = {u9, u13, a1.context, u5, u7}

    return {
        hasLoaded = v1,
        policy = u9,
        onActivated = useCallback(
            function()
                -- Line: 45
                -- upvalues: u9 (val), ProfileSharePolicyEnum (upval), u13 (val), u5 (val), EventNames (upval), a1 (val)
                -- upvalues: default (upval), u7 (val), SetCurrentToastMessage (upval), TextKeys (upval)
                if u9 ~= ProfileSharePolicyEnum.Disabled and u13 ~= nil then
                    local v1 = tostring((DateTime.now()).UnixTimestampMillis)
                    local v2 = ("%*&source=ProfileShare&stamp=%*"):format(u13, v1)

                    u5.fireAnalyticsEvent(
                        EventNames.ProfileShareLinkActivated,
                        {context = a1.context, shareType = u9, stamp = v1}
                    )

                    default:shareUrl({context = a1.context, url = v2})

                    if u9 == ProfileSharePolicyEnum.Copy then
                        u7(
                            SetCurrentToastMessage({toastMessage = TextKeys.LinkCopied})
                        )
                    end
                end
            end,
            v3
        ),
    }
end