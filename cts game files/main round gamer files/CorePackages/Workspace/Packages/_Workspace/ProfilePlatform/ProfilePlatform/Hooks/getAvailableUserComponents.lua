-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.getAvailableUserComponents
-- Decompile time: 31.37 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SocialCommon = require(Parent.SocialCommon)
local Cryo = require(Parent.Cryo)

require(ProfilePlatform.Types.Component)

local Enums = require(ProfilePlatform.Common.Enums)
local buildUserActionsComponent = require(ProfilePlatform.Hooks.buildUserActionsComponent)
local getSupportedActionsForProfileType = require(ProfilePlatform.Hooks.getSupportedActionsForProfileType)
local FFlagProfilePlatformEnableFavoriteExperiences = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableFavoriteExperiences)
local FFlagProfilePlatformEnableInventory = require(Parent.SharedFlags).FFlagProfilePlatformEnableInventory
local FFlagProfilePlatformEnableStore = require(Parent.SharedFlags).FFlagProfilePlatformEnableStore
local FFlagProfilePlatformEnableVR = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableVR)
local FFlagExperiencesOnProfile = require(Parent.SharedFlags).FFlagExperiencesOnProfile
local FFlagProfilePlatformAddCurrentlyPlaying = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)
local FFlagProfilePlatformEnableMoments = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableMoments)
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer
local FFlagProfilePlatformEnableTradeItems = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableTradeItems)
local FFlagEnableProfileCompletion = require(Parent.SharedFlags).FFlagEnableProfileCompletion
local FFlagProfilePlatformRefreshActionsRespectPolicies = require(ProfilePlatform.Flags.FFlagProfilePlatformRefreshActionsRespectPolicies)
local FFlagProfilePlatformGracefulVisibility = require(ProfilePlatform.Flags.FFlagProfilePlatformGracefulVisibility)
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local FFlagLuaProfileWebParity = (require(Parent.SharedFlags)).FFlagLuaProfileWebParity
local u84 = {}
u84[SocialCommon.Enums.ContextualInfoTypes.MutualFriends] = Enums.ContextualTypes.MutualFriends
u84[SocialCommon.Enums.ContextualInfoTypes.Frequents] = Enums.ContextualTypes.PlayedTogether

return function(a1, a2)
    -- Line: 34
    -- upvalues: FFlagLuaProfileWebParity (val), FFlagProfilePlatformEnableVR (val)
    -- upvalues: FFlagProfilePlatformRefreshActionsRespectPolicies (val), buildUserActionsComponent (val)
    -- upvalues: getSupportedActionsForProfileType (val), Enums (val), Cryo (val)
    -- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (val), FFlagProfilePlatformEnableTradeItems (val)
    -- upvalues: SocialCommon (val), u84 (val), FFlagProfilePlatformEnableFavoriteExperiences (val)
    -- upvalues: FFlagProfilePlatformEnableInventory (val), FFlagProfilePlatformEnableStore (val)
    -- upvalues: FFlagExperiencesOnProfile (val), FFlagEnableProfileCompletion (val)
    -- upvalues: FFlagProfilePlatformAddCurrentlyPlaying (val), FFlagProfilePlatformGracefulVisibility (val)
    -- upvalues: FFlagProfilePlatformEnableMoments (val), FFlagProfilePlatformSeededPymk (val)
    -- types: a2: table?
    local v1, v2, v3, v4
    local v5 = FFlagLuaProfileWebParity

    if v5 then
        local isInExperienceProfile = a2 and a2.isInExperienceProfile
        v5 = not isInExperienceProfile
    end

    if not FFlagProfilePlatformEnableVR then
        local v6

        if not FFlagProfilePlatformRefreshActionsRespectPolicies then
            v6 = {isActionsV2Supported = true, component = Enums.Components.Actions}
            v6.context = if a1
                ~= SocialCommon.Enums.ContextualInfoTypes.OffNetworkFriendRequest then
                nil
            else
                Enums.ContextualTypes.OffNetworkFriendRequest
            v6.supportedActions = getSupportedActionsForProfileType(Enums.ProfileTypes.User)
            v6.excludeContextualActions = if not a2 then
                nil
            else
                if not a2.isSelfView then nil else true
            v2 = v6
        else
            v2 = buildUserActionsComponent(a1, a2)
        end

        v6 = {}
        v3 = {
            component = Enums.Components.UserProfileHeader,
            context = if a1 ~= SocialCommon.Enums.ContextualInfoTypes.MutualFriends then
                nil
            else
                Enums.ContextualTypes.MutualFriends,
        }
        v4 = {component = Enums.Components.SocialLinks}
        local v7 = {component = Enums.Components.About}
        local v8 = {component = Enums.Components.CurrentlyWearing}
        local v9 = {}
        local ViewMore = if not v5 then
            Enums.Components.ViewFullProfile
        else
            Enums.Components.ViewMore
        v9.component = ViewMore
        v6[1] = v3
        v6[2] = v4
        v6[3] = v7
        v6[4] = v8
        v6[5] = v9
        v6[6] = v2

        table.insert(
            v6,
            {component = Enums.Components.ProfileBackground}
        )
    else
        if not FFlagProfilePlatformRefreshActionsRespectPolicies then
            v3 = Cryo.List.filter(
                getSupportedActionsForProfileType(Enums.ProfileTypes.User),
                function(a1)
                    -- Line: 55
                    -- upvalues: Enums (upval), a2 (val), FFlagProfilePlatformEnableCurrencyTransfer (upval)
                    -- upvalues: FFlagProfilePlatformEnableTradeItems (upval)
                    if a1 == Enums.ProfileActions.QrCode then
                        if a2 and a2.isProfileQrCodeEnabled then
                            return true
                        end

                        return false
                    end

                    if a1 == Enums.ProfileActions.EditProfile then
                        if a2 and a2.areWebViewsSupported then
                            return true
                        end

                        return false
                    end

                    if FFlagProfilePlatformEnableCurrencyTransfer
                        and a1 == Enums.ProfileActions.CurrencyTransfer then
                        if a2 and a2.canRenderTransferInProfile then
                            return true
                        end

                        return false
                    end

                    if FFlagProfilePlatformEnableTradeItems and a1 == Enums.ProfileActions.TradeItems then
                        if a2 and a2.areWebViewsSupported then
                            return true
                        end

                        return false
                    end

                    if a1 ~= Enums.ProfileActions.Chat then
                        return true
                    end

                    if a2 and a2.canSeeChatTab ~= false then
                        return true
                    end

                    return false
                end
            )
            v4 = {isActionsV2Supported = true, component = Enums.Components.Actions}
            v4.context = if a1
                ~= SocialCommon.Enums.ContextualInfoTypes.OffNetworkFriendRequest then
                nil
            else
                Enums.ContextualTypes.OffNetworkFriendRequest
            v4.supportedActions = v3
            v4.excludeContextualActions = if not a2 then
                nil
            else
                if not a2.isSelfView then nil else true
            v2 = v4
        else
            v2 = buildUserActionsComponent(a1, a2)
        end

        v1 = {
            {component = Enums.Components.UserProfileHeader, context = u84[a1]},
            {component = Enums.Components.SocialLinks},
            {component = Enums.Components.About},
            {component = Enums.Components.CurrentlyWearing},
            v2,
        }
        table.insert(
            v1,
            {component = Enums.Components.ProfileBackground}
        )

        if v5 then
            table.insert(
                v1,
                {component = Enums.Components.ViewMore}
            )
        elseif a2 and a2.areWebViewsSupported then
            table.insert(
                v1,
                {component = Enums.Components.ViewFullProfile}
            )
        end
    end

    if not FFlagLuaProfileWebParity then
        if FFlagProfilePlatformEnableFavoriteExperiences
            and (if not FFlagProfilePlatformEnableVR then true else a2 and a2.areWebViewsSupported) then
            table.insert(
                v1,
                {component = Enums.Components.FavoriteExperiences}
            )
        end
    elseif v5 then
        table.insert(
            v1,
            {component = Enums.Components.FavoriteExperiences}
        )

        table.insert(
            v1,
            {component = Enums.Components.PlayerBadges}
        )
    elseif FFlagProfilePlatformEnableFavoriteExperiences
        and (if not FFlagProfilePlatformEnableVR then true else a2 and a2.areWebViewsSupported) then
        table.insert(
            v1,
            {component = Enums.Components.FavoriteExperiences}
        )
    end

    if FFlagProfilePlatformEnableInventory
        and (if not FFlagProfilePlatformEnableVR then true else a2 and a2.areWebViewsSupported) then
        table.insert(
            v1,
            {component = Enums.Components.Inventory}
        )
    end

    if FFlagProfilePlatformEnableStore
        and (if not FFlagProfilePlatformEnableVR then true else a2 and a2.areWebViewsSupported) then
        table.insert(
            v1,
            {component = Enums.Components.Store}
        )
    end

    if FFlagExperiencesOnProfile then
        table.insert(
            v1,
            {component = Enums.Components.Experiences}
        )
    end

    if FFlagEnableProfileCompletion then
        table.insert(
            v1,
            {component = Enums.Components.ProfileCompletion}
        )
    end

    if FFlagProfilePlatformAddCurrentlyPlaying then
        table.insert(
            v1,
            {component = Enums.Components.CurrentlyPlaying}
        )
    end

    if FFlagProfilePlatformGracefulVisibility then
        table.insert(
            v1,
            {component = Enums.Components.Friends}
        )
    end

    if FFlagProfilePlatformEnableMoments then
        table.insert(
            v1,
            {component = Enums.Components.Moments}
        )
    end

    if FFlagProfilePlatformSeededPymk then
        table.insert(
            v1,
            {component = Enums.Components.SeededPymk}
        )
    end

    return v1
end