-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Analytics.TelemetryActionList
-- Decompile time: 46.68 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local EventNames = require(script.Parent.EventNames)
local AnalyticsConstants = require(script.Parent.AnalyticsConstants)
local FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 = require(ProfilePlatform.Flags.FFlagSocialEnableProfileInspectAndBuyAnalyticsV2)
local FFlagProfilePlatformEnableStore = require(Parent.SharedFlags).FFlagProfilePlatformEnableStore
local FFlagEnablePlatformProfileContextualMenuOption = require(Parent.SharedFlags).FFlagEnablePlatformProfileContextualMenuOption
local FFlagProfilePlatformUseCatalogItemOpenedNewFields = require(ProfilePlatform.Flags.FFlagProfilePlatformUseCatalogItemOpenedNewFields)
local FFlagFriendsCallingClientGate_DEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer
local FFlagProfilePlatformEnableTradeItems = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableTradeItems)
local FFlagProfileTradeItemsImpressionLogging = require(ProfilePlatform.Flags.FFlagProfileTradeItemsImpressionLogging)
local FFlagProfilePlatformEnableEditAppearanceMenu = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableEditAppearanceMenu)
local FFlagProfilePlatformEditBackgroundMenuItem = require(ProfilePlatform.Flags.FFlagProfilePlatformEditBackgroundMenuItem)
local FFlagProfileAvatarLoadTelemetry = (require(Parent.SharedFlags)).FFlagProfileAvatarLoadTelemetry
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("ProfilePlatformAnalyticsThrottlingThousandths", 1000),
    },
}
v1[EventNames.ProfileLoadingStage] = {
    description = "Stage of loading profile",
    lastUpdated = {24, 6, 6},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                status = function(a1) -- Line: 42
                    return a1
                end,
            },
        },
        {
            type = SupportedTelemetryBackends.RobloxTelemetryStat,
            overrideName = function(a1) -- Line: 49; upvalues: EventNames (val)
                return EventNames.ProfileLoadingStage .. "Time" .. a1.status
            end,
            dynamicCustomFields = {
                status = function(a1) -- Line: 53
                    return a1
                end,
                isProfilePlatform = function(a1) -- Line: 56
                    return a1 or false
                end,
            },
        },
    },
}
local ProfileAvatarLoaded = EventNames.ProfileAvatarLoaded
v1[ProfileAvatarLoaded] = if not FFlagProfileAvatarLoadTelemetry then
    nil
else
    {
        description = "Time from the profile's 3D avatar starting to load to it being ready, or failing to load",
        lastUpdated = {26, 12, 3},
        backendsList = {
            {
                type = SupportedTelemetryBackends.RobloxTelemetryCounter,
                dynamicCustomFields = {
                    status = function(a1) -- Line: 71
                        return a1
                    end,
                    variant = function(a1) -- Line: 74
                        return a1
                    end,
                    compositionTimedOut = function(a1) -- Line: 77
                        return a1
                    end,
                },
            },
            {
                type = SupportedTelemetryBackends.RobloxTelemetryStat,
                overrideName = function(a1) -- Line: 84; upvalues: EventNames (val)
                    return EventNames.ProfileAvatarLoaded .. "Time" .. a1.variant
                end,
                dynamicCustomFields = {
                    status = function(a1) -- Line: 88
                        return a1
                    end,
                    variant = function(a1) -- Line: 91
                        return a1
                    end,
                },
            },
        },
    }
v1[EventNames.ProfilePlatformPageReloaded] = {
    description = "ReloadedProfilePlatform",
    lastUpdated = {25, 4, 25},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                reloadCount = function(a1) -- Line: 106
                    if a1 <= 10 then
                        return (("ReloadCount$%*"):format(a1))
                    end

                    return "ReloadCount5+"
                end,
            },
        },
    },
}
v1[EventNames.ProfileInExperienceUserLoadingStage] = {
    description = "User in experience opened",
    lastUpdated = {24, 6, 10},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryStat,
            dynamicCustomFields = {
                status = function(a1) -- Line: 126
                    return a1
                end,
                isInExperience = function(a1) -- Line: 129
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.ProfilePageLoadedWithData] = {
    description = "Profile page loaded with data",
    lastUpdated = {24, 7, 31},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                friendStatus = function(a1) -- Line: 143
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.ProfilePresenceLoaded] = {
    description = "Profile presence loaded",
    lastUpdated = {25, 2, 19},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                presenceType = function(a1) -- Line: 157
                    return a1
                end,
            },
        },
    },
}
local ContextualMenuButtonCall = EventNames.ContextualMenuButtonCall
v1[ContextualMenuButtonCall] = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    {
        description = "Call button clicked from contextual menu",
        lastUpdated = {26, 9, 3},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
v1[EventNames.ContextualMenuButtonChat] = {
    description = "Chat button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonIgnoreFriendRequest] = {
    description = "Ignore friend request button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonReport] = {
    description = "Report button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonUnfriend] = {
    description = "Unfriend button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonBlock] = {
    description = "Block button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonSetAlias] = {
    description = "Set alias button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonCopyLink] = {
    description = "Copy Link button clicked",
    lastUpdated = {25, 3, 4},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonLeaveCommunity] = {
    description = "Leave Community button clicked",
    lastUpdated = {25, 3, 4},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonMakePrimaryCommunity] = {
    description = "Make Primary Community button clicked",
    lastUpdated = {25, 3, 4},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonRemovePrimaryCommunity] = {
    description = "Remove Primary Community button clicked",
    lastUpdated = {25, 3, 4},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonRemoveTrustedConnection] = {
    description = "Remove Trusted Connection button clicked",
    lastUpdated = {25, 6, 16},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButtonAddTrustedConnection] = {
    description = "Add Trusted Connection button clicked",
    lastUpdated = {25, 9, 17},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                modalVariantOverride = function(a1) -- Line: 281
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.ContextualMenuButtonAddIncomingTrustedConnection] = {
    description = "Accept Trusted Connection button clicked",
    lastUpdated = {25, 9, 17},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonOpenEditProfilePage] = {
    description = "Open edit profile page button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
local CTAButtonCall = EventNames.CTAButtonCall
v1[CTAButtonCall] = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    {
        description = "Call CTA button clicked",
        lastUpdated = {26, 9, 3},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
v1[EventNames.CTAButtonChat] = {
    description = "Chat button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonUnfriend] = {
    description = "Unfriend button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonUnblock] = {
    description = "Unblock button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonAddFriend] = {
    description = "Add friend button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonAddFriendFromContacts] = {
    description = "Add friend from contacts clicked",
    lastUpdated = {24, 9, 12},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonAcceptFriendRequest] = {
    description = "Accept friend request button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonEditAvatar] = {
    description = "Edit avatar button clicked",
    lastUpdated = {25, 9, 17},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonEditLook] = {
    description = "Edit look button clicked",
    lastUpdated = {26, 3, 18},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonShareProfile] = {
    description = "Share profile button clicked",
    lastUpdated = {25, 3, 12},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonShareProfileQRCode] = {
    description = "Share profile QR code button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonJoinCommunity] = {
    description = "Join Community button clicked",
    lastUpdated = {25, 3, 4},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonViewCommunity] = {
    description = "View Community button clicked",
    lastUpdated = {25, 3, 4},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CTAButtonCancelJoinCommunityRequest] = {
    description = "Cancel Join Community Request button clicked",
    lastUpdated = {25, 3, 4},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.SchoolButton] = {
    description = "School button clicked",
    lastUpdated = {26, 7, 20},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.FriendsButton] = {
    description = "Friends button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.FollowersButton] = {
    description = "Followers button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.FollowingsButton] = {
    description = "Following button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.MutualFriendsButton] = {
    description = "Mutual friends button clicked",
    lastUpdated = {25, 8, 19},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ViewPlayerProfileButton] = {
    description = "View player profile button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ContextualMenuButton] = {
    description = "Contextual menu button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.GameDetailsButton] = {
    description = "Game details button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.EditDisplayNameButton] = {
    description = "Edit display name button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.SetAliasButton] = {
    description = "Set alias button clicked",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ProfileClosed] = {
    description = "Profile closed",
    lastUpdated = {24, 7, 31},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryStat}},
}
v1[EventNames.StoreHeaderButton] = {
    description = "Store header button clicked",
    lastUpdated = {25, 4, 23},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
local CatalogItemOpened = EventNames.CatalogItemOpened
v1[CatalogItemOpened] = {
    description = "Catalog item opened",
    lastUpdated = {24, 7, 31},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryStat,
            dynamicCustomFields = if not FFlagProfilePlatformEnableStore then
                nil
            else
                if not FFlagProfilePlatformUseCatalogItemOpenedNewFields then
                    {
                        source = function(a1) -- Line: 556
                            return a1
                        end,
                    }
                else
                    {
                        btnContext = function(a1) -- Line: 551
                            return a1
                        end,
                    },
        },
    },
}
v1[EventNames.ProfileImpressionsSent] = {
    description = "Impressions sent",
    lastUpdated = {25, 2, 24},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                component = function(a1) -- Line: 571
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.UsernameCopied] = {
    description = "Username copied to clipboard",
    lastUpdated = {25, 8, 5},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
local ContextualMenuButtonViewPlatformProfile = EventNames.ContextualMenuButtonViewPlatformProfile
v1[ContextualMenuButtonViewPlatformProfile] = if not FFlagEnablePlatformProfileContextualMenuOption then
    nil
else
    {
        description = "View platform profile button clicked",
        lastUpdated = {25, 9, 11},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local ContextualMenuButtonCurrencyTransfer = EventNames.ContextualMenuButtonCurrencyTransfer
v1[ContextualMenuButtonCurrencyTransfer] = if not FFlagProfilePlatformEnableCurrencyTransfer then
    nil
else
    {
        description = "Currency transfer button clicked from contextual menu",
        lastUpdated = {26, 3, 24},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local CTAButtonCurrencyTransfer = EventNames.CTAButtonCurrencyTransfer
v1[CTAButtonCurrencyTransfer] = if not FFlagProfilePlatformEnableCurrencyTransfer then
    nil
else
    {
        description = "Currency transfer CTA button clicked",
        lastUpdated = {26, 3, 24},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local ContextualMenuButtonTradeItems = EventNames.ContextualMenuButtonTradeItems
v1[ContextualMenuButtonTradeItems] = if not FFlagProfilePlatformEnableTradeItems then
    nil
else
    {
        description = "Trade Items button clicked from contextual menu",
        lastUpdated = {26, 8, 13},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local ContextualMenuTradeItemsImpression = EventNames.ContextualMenuTradeItemsImpression
v1[ContextualMenuTradeItemsImpression] = if not FFlagProfilePlatformEnableTradeItems
    or not FFlagProfileTradeItemsImpressionLogging then
    nil
else
    {
        description = "Trade Items row shown in the profile overflow menu",
        lastUpdated = {26, 9, 3},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local CTAButtonTradeItems = EventNames.CTAButtonTradeItems
v1[CTAButtonTradeItems] = if not FFlagProfilePlatformEnableTradeItems then
    nil
else
    {
        description = "Trade Items CTA button clicked",
        lastUpdated = {26, 8, 13},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local CTAButtonEditAppearance = EventNames.CTAButtonEditAppearance
v1[CTAButtonEditAppearance] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    {
        description = "Edit appearance menu opened",
        lastUpdated = {26, 3, 30},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local EditAppearanceMenuEditAvatar = EventNames.EditAppearanceMenuEditAvatar
v1[EditAppearanceMenuEditAvatar] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    {
        description = "Edit avatar clicked from edit appearance menu",
        lastUpdated = {26, 3, 30},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local EditAppearanceMenuEditEmote = EventNames.EditAppearanceMenuEditEmote
v1[EditAppearanceMenuEditEmote] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    {
        description = "Edit emote clicked from edit appearance menu",
        lastUpdated = {26, 3, 30},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local EditAppearanceMenuSwitchAvatar = EventNames.EditAppearanceMenuSwitchAvatar
v1[EditAppearanceMenuSwitchAvatar] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    {
        description = "Switch avatar clicked from edit appearance menu",
        lastUpdated = {26, 3, 30},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local EditAppearanceMenuEditBackground = EventNames.EditAppearanceMenuEditBackground
v1[EditAppearanceMenuEditBackground] = if not FFlagProfilePlatformEnableEditAppearanceMenu
    or not FFlagProfilePlatformEditBackgroundMenuItem then
    nil
else
    {
        description = "Edit background clicked from edit appearance menu",
        lastUpdated = {26, 5, 14},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
local InspectAvatarInsufficientRobuxShown = EventNames.InspectAvatarInsufficientRobuxShown
v1[InspectAvatarInsufficientRobuxShown] = if not FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
    nil
else
    {
        description = "Insufficient Robux dialog shown from the Inspect Avatar sheet",
        lastUpdated = {26, 7, 31},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 717; upvalues: EventTypes (val)
                    return EventTypes.UserSeen
                end,
                staticCustomFields = {
                    eventContext = Contexts.PlayerProfile,
                    btn = AnalyticsConstants.Btns.InspectAvatarInsufficientRobux,
                },
                dynamicCustomFields = {
                    totalPrice = function(a1) -- Line: 725
                        return a1
                    end,
                },
            },
            {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
        },
    }
local InspectAvatarBuyRobuxClicked = EventNames.InspectAvatarBuyRobuxClicked
v1[InspectAvatarBuyRobuxClicked] = if not FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
    nil
else
    {
        description = "Buy Robux clicked on the insufficient Robux dialog",
        lastUpdated = {26, 7, 31},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 743; upvalues: EventTypes (val)
                    return EventTypes.ButtonClick
                end,
                staticCustomFields = {
                    eventContext = Contexts.PlayerProfile,
                    btn = AnalyticsConstants.Btns.InspectAvatarBuyRobux,
                },
                dynamicCustomFields = {
                    totalPrice = function(a1) -- Line: 751
                        return a1
                    end,
                },
            },
            {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
        },
    }
local CurrentlyWearingHeaderButton = EventNames.CurrentlyWearingHeaderButton
v1[CurrentlyWearingHeaderButton] = if not FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
    nil
else
    {
        description = "Currently Wearing header button clicked to open the Inspect Avatar sheet",
        lastUpdated = {26, 8, 3},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 769; upvalues: EventTypes (val)
                    return EventTypes.ButtonClick
                end,
                staticCustomFields = {
                    eventContext = Contexts.PlayerProfile,
                    btn = AnalyticsConstants.Btns.CurrentlyWearingHeader,
                },
            },
            {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
        },
    }

return v1