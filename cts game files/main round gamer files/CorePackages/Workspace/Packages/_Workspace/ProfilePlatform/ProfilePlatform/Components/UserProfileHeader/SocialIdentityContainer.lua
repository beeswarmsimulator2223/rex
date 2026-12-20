-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialIdentityContainer
-- Decompile time: 13.18 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local AppStorageService = game:GetService("AppStorageService")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useLocalUserId = (require(Parent.RobloxAppHooks)).useLocalUserId
local useEffectOnce = require(Parent.RoactUtils).Hooks.useEffectOnce
local Cryo = require(Parent.Cryo)
local DataHydration = require(Parent.DataHydration)
local useSignalState = require(Parent.SignalsReact).useSignalState
local Signals = require(Parent.Signals)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local SocialIdentity = require(ProfilePlatform.Components.UserProfileHeader.SocialIdentity)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local useIsRobloxSubscriber = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local u57 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()

return function(a1)
    -- Line: 44
    -- upvalues: useProfileWrapperContext (val), useLocalUserId (val), AppStorageService (val), React (val)
    -- upvalues: useEffectOnce (val), FFlagEnableBlackbirdCheck (val), useIsRobloxSubscriber (val), Signals (val)
    -- upvalues: u57 (val), useSignalState (val), SocialIdentity (val), Cryo (val)
    -- types: a1: table
    local v1
    local profileId = useProfileWrapperContext().profileId
    local u10 = if not (profileId == useLocalUserId()) then
        "NamesProfileTooltip"
    else
        "NamesDisplayNameTooltipImpressionCount"
    local u23 = React.useRef(tonumber((AppStorageService:GetItem(u10))) or 0)
    local u27 = React.useCallback(function(a1)
        -- Line: 57
        -- upvalues: AppStorageService (upval), u10 (val)
        -- types: a1: number
        AppStorageService:SetItem(u10, (tostring(a1 or 0)))
        AppStorageService:Flush()
    end)
    local v2 = React.useCallback(function() -- Line: 62; upvalues: u23 (val), u27 (val)
        u23.current = 3
        u27(3)
    end)

    useEffectOnce(
        function() -- Line: 67; upvalues: u23 (val), u27 (val)
            if u23.current then
                u27(u23.current + 1)
            end
        end,
        false
    )

    local v3 = nil

    if FFlagEnableBlackbirdCheck then
        v3 = useIsRobloxSubscriber(profileId or nil)
    end

    return React.createElement(
        SocialIdentity,
        (Cryo.Dictionary.union(
            a1,
            {
                isTooltipActive = false,
                isLocalUser = v1,
                dismissTooltip = v2,
                isTrustedConnection = useSignalState(
                    (React.useMemo(
                        function() -- Line: 79; upvalues: Signals (upval), profileId (val), u57 (upval)
                            return Signals.createComputed(function(a1)
                                -- Line: 80
                                -- upvalues: profileId (upval), u57 (upval)
                                if profileId and profileId ~= "" then
                                    return (u57.getIsTrustedConnection(profileId).data(a1))
                                end

                                return nil
                            end)
                        end,
                        {profileId}
                    ))
                ),
                isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v3,
            }
        ))
    )
end