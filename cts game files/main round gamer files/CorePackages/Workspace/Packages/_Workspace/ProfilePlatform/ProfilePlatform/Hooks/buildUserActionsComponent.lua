-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.buildUserActionsComponent
-- Decompile time: 6.10 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SocialCommon = require(Parent.SocialCommon)
local Cryo = require(Parent.Cryo)

require(ProfilePlatform.Types.Component)

local Enums = require(ProfilePlatform.Common.Enums)
local getSupportedActionsForProfileType = require(ProfilePlatform.Hooks.getSupportedActionsForProfileType)
local FFlagProfilePlatformEnableVR = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableVR)
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer
local FFlagProfilePlatformEnableTradeItems = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableTradeItems)

local function filterSupportedActions(a1)
    -- Line: 23
    -- upvalues: getSupportedActionsForProfileType (val), Enums (val), Cryo (val)
    -- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (val), FFlagProfilePlatformEnableTradeItems (val)
    -- types: a1: table?
    return Cryo.List.filter(
        getSupportedActionsForProfileType(Enums.ProfileTypes.User),
        function(a1_2)
            -- Line: 26
            -- upvalues: Enums (upval), a1 (val), FFlagProfilePlatformEnableCurrencyTransfer (upval)
            -- upvalues: FFlagProfilePlatformEnableTradeItems (upval)
            if a1_2 == Enums.ProfileActions.QrCode then
                if a1 and a1.isProfileQrCodeEnabled then
                    return true
                end

                return false
            end

            if a1_2 == Enums.ProfileActions.EditProfile then
                if a1 and a1.areWebViewsSupported then
                    return true
                end

                return false
            end

            if FFlagProfilePlatformEnableCurrencyTransfer
                and a1_2 == Enums.ProfileActions.CurrencyTransfer then
                if a1 and a1.canRenderTransferInProfile then
                    return true
                end

                return false
            end

            if FFlagProfilePlatformEnableTradeItems and a1_2 == Enums.ProfileActions.TradeItems then
                if a1 and a1.areWebViewsSupported then
                    return true
                end

                return false
            end

            if a1_2 ~= Enums.ProfileActions.Chat then
                return true
            end

            if a1 and a1.canSeeChatTab ~= false then
                return true
            end

            return false
        end
    )
end

return function(a1, a2)
    -- Line: 52
    -- upvalues: SocialCommon (val), Enums (val), FFlagProfilePlatformEnableVR (val)
    -- upvalues: getSupportedActionsForProfileType (val), Cryo (val), FFlagProfilePlatformEnableCurrencyTransfer (val)
    -- upvalues: FFlagProfilePlatformEnableTradeItems (val)
    -- types: a2: table?
    local OffNetworkFriendRequest = if a1
        ~= SocialCommon.Enums.ContextualInfoTypes.OffNetworkFriendRequest then
        nil
    else
        Enums.ContextualTypes.OffNetworkFriendRequest
    local v1 = if not a2 then nil else if not a2.isSelfView then nil else true

    if FFlagProfilePlatformEnableVR then
        return {
            isActionsV2Supported = true,
            component = Enums.Components.Actions,
            context = OffNetworkFriendRequest,
            supportedActions = Cryo.List.filter(
                getSupportedActionsForProfileType(Enums.ProfileTypes.User),
                function(a1)
                    -- Line: 26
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
            ),
            excludeContextualActions = v1,
        }
    end

    return {
        isActionsV2Supported = true,
        component = Enums.Components.Actions,
        context = OffNetworkFriendRequest,
        supportedActions = getSupportedActionsForProfileType(Enums.ProfileTypes.User),
        excludeContextualActions = v1,
    }
end