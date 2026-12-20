-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.SocialMetadataSection.useProfileInsightsToIconsAndTexts
-- Decompile time: 13.49 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local FriendRequestOriginSource = require(Parent.ProfileInsights).Enums.FriendRequestOriginSource
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Icon = require(Parent.BuilderIcons).Icon
local FFlagTFNonFriendsPermitted = require(TrustedContacts.Flags.FFlagTFNonFriendsPermitted)
local FFlagTFClassmatesProfileInsight = require(Parent.SharedFlags).FFlagTFClassmatesProfileInsight
local u36 = {
    mutualFriends = Icon.TwoPeople,
    friendshipAgeUnixSeconds = Icon.Calendar,
    qrCode = Icon.SquaresGridQr,
    search = Icon.MagnifyingGlass,
    contacts = Icon.SmartphonePortrait,
    accountCreationDateUnixSeconds = Icon.CircleI,
    localizedCountryName = Icon.GlobeDetailed,
}
u36.isClassmate = if not FFlagTFClassmatesProfileInsight then nil else Icon.PersonGraduate
u36.notAFriend = if not FFlagTFNonFriendsPermitted then nil else Icon.TriangleExclamation
u36.noMutualFriends = if not FFlagTFNonFriendsPermitted then nil else Icon.TriangleExclamation

local function v1(a1, a2) -- Line: 40; upvalues: FriendRequestOriginSource (val), u36 (val)
    if a1 ~= "friendRequestOriginSource" then
        return u36[a1]
    end

    local v1 = nil

    if a2 == FriendRequestOriginSource.QrCode then
        v1 = "qrCode"
    elseif a2 == FriendRequestOriginSource.PhoneContactImporter then
        v1 = "contacts"
    elseif a2 == FriendRequestOriginSource.PlayerSearch then
        v1 = "search"
    end

    return u36[v1]
end

local function u64(a1, a2, a3)
    -- Line: 56
    -- upvalues: FriendRequestOriginSource (val), FFlagTFClassmatesProfileInsight (val)
    local v1 = nil

    if a1 == "friendshipAgeUnixSeconds" then
        return a3.connectedDuration
    end

    if a1 == "friendRequestOriginSource" then
        if a2 == FriendRequestOriginSource.QrCode then
            return a3.fromQrCode
        end

        if a2 == FriendRequestOriginSource.PhoneContactImporter then
            return a3.fromContacts
        end

        if a2 == FriendRequestOriginSource.PlayerSearch then
            return a3.fromSearch
        end

        return v1
    end

    if a1 == "mutualFriends" then
        if #a2 > 1 then
            return a3.mutualConnections
        end

        if #a2 == 1 then
            return a3.singularMutualConnection
        end

        return v1
    end

    if a1 == "localizedCountryName" then
        return a2
    end

    if a1 == "accountCreationDateUnixSeconds" then
        return a3.joinedInYear
    end

    if FFlagTFClassmatesProfileInsight and a1 == "isClassmate" then
        if a2 then
            return a3.classmates
        end

        v1 = nil
    end

    return v1
end

return function(a1)
    -- Line: 87
    -- upvalues: React (val), LocalizationService (val), useLocalization (val), FFlagTFClassmatesProfileInsight (val)
    -- upvalues: FFlagTFNonFriendsPermitted (val), FriendRequestOriginSource (val), u36 (val), u64 (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.friendshipAgeUnixSeconds}
    local v2 = useMemo(
        function() -- Line: 90; upvalues: a1 (val)
            if not a1.friendshipAgeUnixSeconds then
                return nil
            end

            local v1 = DateTime.now().UnixTimestamp - a1.friendshipAgeUnixSeconds or 0
            local v2 = math.floor(v1 / 31536000)
            local v3 = math.floor(v1 / 2592000)
            local v4 = math.floor(v1 / 86400)

            if v2 > 1 then
                return {"Feature.Friends.Label.ConnectedNumYears", num = v2}
            end

            if v2 == 1 then
                return "Feature.Friends.Label.ConnectedOneYear"
            end

            if v3 > 1 then
                return {"Feature.Friends.Label.ConnectedNumMonths", num = v3}
            end

            if v3 == 1 then
                return "Feature.Friends.Label.ConnectedOneMonth"
            end

            if v4 > 1 then
                return {"Feature.Friends.Label.ConnectedNumDays", num = v4}
            end

            if v4 == 1 then
                return "Feature.Friends.Label.ConnectedOneDay"
            end

            return "Feature.Friends.Label.NewFriend"
        end,
        v1
    )
    local v3 = (DateTime.fromUnixTimestamp(a1.accountCreationDateUnixSeconds or 0)):FormatLocalTime("YYYY", LocalizationService.RobloxLocaleId)
    local v4 = {
        singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
        fromQrCode = "Feature.Friends.Description.FromQrCode",
        fromContacts = "Feature.Friends.Description.FromContacts",
        fromSearch = "Feature.PlayerSearchResults.Label.FromSearch",
        mutualConnections = {
            "Feature.Friends.Label.MutualFriendsTitle",
            numConnections = a1.mutualFriends and #a1.mutualFriends or 0,
        },
    }
    v4.joinedInYear = {"Feature.Friends.Label.JoinedInYear", year = v3}
    v4.connectedDuration = v2
    v4.classmates = if not FFlagTFClassmatesProfileInsight then nil else "Feature.Schools.Label.Classmates"
    v4.notAFriend = if not FFlagTFNonFriendsPermitted then nil else "Feature.Friends.Description.NotAFriend"
    v4.noMutualFriends = if not FFlagTFNonFriendsPermitted then
        nil
    else
        "Feature.Friends.Description.NoMutualFriends"
    local u56 = useLocalization(v4)
    local u57 = {}

    return React.useMemo(
        function()
            -- Line: 139
            -- upvalues: a1 (val), FriendRequestOriginSource (upval), u36 (upval), u64 (upval), u56 (val), u57 (val)
            -- upvalues: FFlagTFNonFriendsPermitted (upval)
            local v1, v2
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                if i ~= "friendRequestOriginSource" then
                    v1 = u36[i]
                else
                    v2 = nil

                    if j == FriendRequestOriginSource.QrCode then
                        v2 = "qrCode"
                    elseif j == FriendRequestOriginSource.PhoneContactImporter then
                        v2 = "contacts"
                    elseif j == FriendRequestOriginSource.PlayerSearch then
                        v2 = "search"
                    end

                    v1 = u36[v2]
                end

                v2 = u64(i, j, u56)

                if v1 and v2 then
                    table.insert(
                        u57,
                        {icon = v1, text = v2}
                    )
                end
            end

            if FFlagTFNonFriendsPermitted then
                if a1.friendshipAgeUnixSeconds == nil then
                    table.insert(
                        u57,
                        {icon = u36.notAFriend, text = u56.notAFriend}
                    )
                end

                if a1.mutualFriends == nil or next(a1.mutualFriends) == nil then
                    table.insert(
                        u57,
                        {icon = u36.noMutualFriends, text = u56.noMutualFriends}
                    )
                end
            end

            return u57
        end,
        {u56, a1}
    )
end