-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.SocialMetadataSection.SocialMetadataSection
-- Decompile time: 14.90 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local UserProfiles = require(Parent.UserProfiles)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(Parent.GraphQLServer)

local isCustomNil = require(TrustedContacts.Utils.isCustomNil)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local SocialMetadataIconsAndTextsSection = require(script.Parent.SocialMetadataIconsAndTextsSection)
local useSignalProfileInsightsByUserId = require(Parent.ProfileInsights).useSignalProfileInsightsByUserId
local AmpUpsell = require(Parent.AmpUpsell)
local AmpApiProvider = AmpUpsell.AmpApiProvider
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local FFlagProfilePlatformAddTC = require(Parent.SharedFlags).FFlagProfilePlatformAddTC
local FStringParentLinkAmpNameSpace = require(Parent.SharedFlags).FStringParentLinkAmpNameSpace
local FFlagTFClassmatesProfileInsight = require(Parent.SharedFlags).FFlagTFClassmatesProfileInsight
local u73 = UserProfiles.Stores.UserProfileStore.get()

return function(a1)
    -- Line: 42
    -- upvalues: React (val), Signals (val), u73 (val), SignalsReact (val), useSignalProfileInsightsByUserId (val)
    -- upvalues: isCustomNil (val), useLocalization (val), AmpApiProvider (val), FStringParentLinkAmpNameSpace (val)
    -- upvalues: AccessResponseEnum (val), Foundation (val), View (val), UserTile (val), LayoutMode (val)
    -- upvalues: FFlagTFClassmatesProfileInsight (val), Skeleton (val), FFlagProfilePlatformAddTC (val)
    -- upvalues: SocialMetadataIconsAndTextsSection (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.userId}
    local v2 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 45; upvalues: Signals (upval), u73 (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 46; upvalues: u73 (upval), a1 (upval)
                    local v1 = u73 and u73.fetchNamesByUserIds({(tostring(a1.userId))})(a1_2)
                    local data = v1 and v1.data and v1.data[1]
                    local names = data and data.names

                    return {
                        combinedName = if not names then "" else names.getCombinedName(a1_2),
                        username = if not names then "" else names.getUsername(),
                    }
                end)
            end,
            v1
        ))
    )
    local username = v2.username
    local combinedName = v2.combinedName
    local u18, v3 = useSignalProfileInsightsByUserId({rankingStrategy = "tc_info_boost", forceFetch = true, userId = a1.userId})
    local u29 = useLocalization({
        yourLinkedParent = "Feature.Friends.Label.YourLinkedParent",
        userAgeVerifiedBracket = if isCustomNil(u18.userAgeVerifiedBracket) then nil else u18.userAgeVerifiedBracket,
    })
    local v4, v5 = React.useState(false)
    local u37 = v4
    local u38 = v5
    local useEffect = React.useEffect
    local v6 = {a1.userId}

    useEffect(
        function()
            -- Line: 97
            -- upvalues: a1 (val), AmpApiProvider (upval), FStringParentLinkAmpNameSpace (upval), u38 (ref)
            -- upvalues: AccessResponseEnum (upval)
            local v1 = {{name = "otherUser", type = "UserId", value = a1.userId}}
            u38(
                (AmpApiProvider.upsellFeatureAccess(
                    "IsLinkedChildOf",
                    {},
                    FStringParentLinkAmpNameSpace,
                    v1
                )).access
                    == AccessResponseEnum.Granted
            )
        end,
        v6
    )

    local useMemo_2 = React.useMemo
    v6 = {u29.userAgeVerifiedBracket}
    local u51 = useMemo_2(
        function() -- Line: 110; upvalues: u29 (val)
            if u29.userAgeVerifiedBracket then
                return ((" • %*"):format(u29.userAgeVerifiedBracket))
            end

            return nil
        end,
        v6
    )
    local useMemo_3 = React.useMemo
    local v7 = {a1.userId, combinedName, u37, u38, u29.yourLinkedParent, username, u51}
    v5 = useMemo_3(
        function()
            -- Line: 121
            -- upvalues: Foundation (upval), React (upval), View (upval), UserTile (upval), a1 (val), LayoutMode (upval)
            -- upvalues: u37 (ref), u29 (val), combinedName (ref), username (ref), u51 (val)
            local v1 = Foundation.Hooks.useTokens()
            local createElement = React.createElement
            local v2 = View
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {
                userId = a1.userId,
                userPresenceType = Foundation.Enums.UserPresence.None,
                layoutMode = LayoutMode.wide,
                title = if not u37 then combinedName else u29.yourLinkedParent,
                subtitle = if username == "" then nil else ("@%*%*"):format(username, u51 or ""),
                titleStyle = v1.Typography.TitleMedium,
                subtitleStyle = v1.Typography.BodyMedium,
            }
            v3.UserTile = createElement_2(UserTile, v4)

            return createElement(
                v2,
                {tag = "size-0-1200 auto-x row align-y-center", LayoutOrder = 1},
                v3
            )
        end,
        v7
    )
    local v8 = {u18}
    v6 = React.useMemo(
        function() -- Line: 148; upvalues: isCustomNil (upval), u18 (val), FFlagTFClassmatesProfileInsight (upval)
            local v1 = {
                mutualFriends = if isCustomNil(u18.mutualFriends) then nil else u18.mutualFriends,
            }
            v1.friendshipAgeUnixSeconds = if isCustomNil(u18.friendshipAgeUnixSeconds) then
                nil
            else
                u18.friendshipAgeUnixSeconds
            v1.friendRequestOriginSource = if isCustomNil(u18.friendRequestOriginSource) then
                nil
            else
                u18.friendRequestOriginSource
            v1.accountCreationDateUnixSeconds = if isCustomNil(u18.accountCreationDateUnixSeconds) then
                nil
            else
                u18.accountCreationDateUnixSeconds
            v1.localizedCountryName = if isCustomNil(u18.localizedCountryName) then
                nil
            else
                u18.localizedCountryName
            v1.isClassmate = if not FFlagTFClassmatesProfileInsight then
                nil
            else
                if u18.isClassmate ~= true then nil else true

            return v1
        end,
        v8
    )
    local createElement = React.createElement
    local v9 = {
        LayoutOrder = 2,
        tag = {
            ["col size-full-0 auto-y align-x-left radius-medium bg-shift-100"] = true,
            ["gap-medium padding-medium"] = a1.isVerticallyConstrained,
            ["gap-large padding-large"] = not a1.isVerticallyConstrained,
        },
    }
    local v10 = {AvatarWithNames = v5}
    local v11 = if not v3 then
        React.createElement(
            SocialMetadataIconsAndTextsSection,
            {
                profileInsightIconItems = v6,
                isVerticallyConstrained = a1.isVerticallyConstrained,
                layoutOrder = if not FFlagProfilePlatformAddTC then 2 else a1.layoutOrder,
            }
        )
    else
        React.createElement(
            Skeleton,
            {
                Size = UDim2.new(1, 0, 0, 50),
                LayoutOrder = if not FFlagProfilePlatformAddTC then 2 else a1.layoutOrder,
            }
        )
    v10.SocialMetadataIconAndTextList = v11

    return (createElement(View, v9, v10))
end