-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.GridTileFriendFooter
-- Decompile time: 6.02 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local Colors = require(Parent.Style).Colors
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Array = require(Parent.LuauPolyfill).Array
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local CoPlayFooter = UIBlox.App.Tile.ExperienceTileMetadata.CoPlayFooter
local UserProfiles = require(Parent.UserProfiles)
local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
local DataHydration = require(Parent.DataHydration)
local getAndFetchUserNamesByUserIds = DataHydration.UserProfile.getAndFetchUserNamesByUserIds
local useSignalState = require(Parent.SignalsReact).useSignalState
local sortFriendsByPresenceAndRecencyFactory = require(GameTile.sortFriendsByPresenceAndRecencyFactory)
local FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix = require(Parent.SharedFlags).FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix
local FFlagHomeFriendNamesUseUserProfileHydration = (require(Parent.SharedFlags)).FFlagHomeFriendNamesUseUserProfileHydration

local function useFetchSortedDisplayNames(a1)
    -- Line: 60
    -- upvalues: FFlagHomeFriendNamesUseUserProfileHydration (val), React (val), getAndFetchUserNamesByUserIds (val)
    -- upvalues: useSignalState (val), DataHydration (val), sortFriendsByPresenceAndRecencyFactory (val)
    -- upvalues: useUserProfilesFetch (val), UserProfiles (val)
    -- types: a1: table
    local v1 = {}

    if not FFlagHomeFriendNamesUseUserProfileHydration then
        local v2 = useUserProfilesFetch({
            userIds = a1,
            query = UserProfiles.Queries.userProfilesCombinedNameByUserIds,
            skip = not a1 or #a1 == 0,
        })

        if v2 and v2.data and a1 then
            for i, j in a1 do
                table.insert(
                    v1,
                    {
                        userId = j,
                        displayName = UserProfiles.Selectors.getCombinedNameFromId(v2.data, j),
                    }
                )
            end
        end

        table.sort(v1, sortFriendsByPresenceAndRecencyFactory("displayName"))

        return v1
    end

    local u6 = table.concat(a1, ",")
    local v3 = {u6}
    local v4 = useSignalState(
        (React.useMemo(
            function() -- Line: 64; upvalues: getAndFetchUserNamesByUserIds (upval), u6 (val)
                return getAndFetchUserNamesByUserIds(string.split(u6, ","))
            end,
            v3
        ))
    )

    if v4.status ~= DataHydration.DataStatus.NotReady then
        local v5

        for k, n in a1 do
            v5 = v4.namesByUserId[n]

            if v5 then
                table.insert(
                    v1,
                    {userId = n, displayName = v5.combinedName}
                )
            end
        end
    end

    table.sort(v1, sortFriendsByPresenceAndRecencyFactory("displayName"))

    return v1
end

return {
    GridTileFriendFooter = function(a1)
        -- Line: 100
        -- upvalues: useStyle (val), useDesignTokens (val), useTextSizeOffset (val), useLocalization (val)
        -- upvalues: FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix (val), useFetchSortedDisplayNames (val)
        -- upvalues: React (val), CoPlayFooter (val), Array (val), Colors (val)
        -- types: a1: table
        local v1, v2, v3
        local Body = if not a1.useLargerFont then
            useStyle().Font.CaptionHeader
        else
            useStyle().Font.Body
        local Size = useDesignTokens().Size
        local v4 = useTextSizeOffset()
        local v5 = useLocalization({friendsSeparator = "Feature.GameDetails.Label.FriendsSeparator"})
        local Size_100 = Size.Size_100

        if not a1.showOnlineBorder then
            Size_100 = Size_100 - 3
        end

        if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then
            local createElement_3 = React.createElement
            local v6 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, Size.Size_500 + v4),
            }
            v3 = {}
            local createElement_4 = React.createElement
            local v7 = {faceGroupCount = 2}
            local friends = a1.friends or {}
            v1 = {}
            v2 = #friends

            for i = 1, v2 do
                v1[i] = friends[i].userId
            end

            v7.users = v1
            v7.labelText = Array.join(
                Array.map(
                    a1.friends or {},
                    function(a1) -- Line: 53
                        return a1.displayName
                    end
                ),
                v5.friendsSeparator
            )
            v7.showEmphasisBorder = a1.showOnlineBorder
            v7.styleProps = {
                badgeBorderWidth = 3,
                faceWidth = Size.Size_500,
                faceHeight = Size.Size_500,
                faceGroupGap = -Size.Size_150,
                containerGap = Size_100,
                badgeHeight = Size.Size_500,
                fontStyle = Body,
                badgeSpacingLeading = Size.Size_100,
                badgeSpacingTrailing = Size.Size_100,
                badgeBackgroundColor = {Transparency = 0, Color = Colors.Smoke},
                badgeContentColor = {Transparency = 0, Color = Colors.White},
            }
            v3.OnlineFriends = createElement_4(CoPlayFooter, v7)

            return createElement_3("Frame", v6, v3)
        end

        local v8 = useFetchSortedDisplayNames(
            a1.friendUserIds or {}
        )
        local createElement = React.createElement
        v3 = {
            Size = UDim2.new(1, 0, 0, Size.Size_500 + v4),
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
        }
        v3[React.Event.Activated] = a1.onFriendFooterActivated
        v3.Selectable = false
        local v9 = {}
        local createElement_2 = React.createElement
        v1 = {faceGroupCount = 2}
        local v10 = {}
        v2 = #v8

        for j = 1, v2 do
            v10[j] = v8[j].userId
        end

        v1.users = v10
        v1.labelText = Array.join(
            Array.map(
                v8,
                function(a1) -- Line: 53
                    return a1.displayName
                end
            ),
            v5.friendsSeparator
        )
        v1.showEmphasisBorder = a1.showOnlineBorder
        v1.styleProps = {
            badgeBorderWidth = 3,
            faceWidth = Size.Size_500,
            faceHeight = Size.Size_500,
            faceGroupGap = -Size.Size_150,
            containerGap = Size_100,
            badgeHeight = Size.Size_500,
            fontStyle = Body,
            badgeSpacingLeading = Size.Size_100,
            badgeSpacingTrailing = Size.Size_100,
            badgeBackgroundColor = {Transparency = 0, Color = Colors.Smoke},
            badgeContentColor = {Transparency = 0, Color = Colors.White},
        }
        v9.OnlineFriends = createElement_2(CoPlayFooter, v1)

        return (createElement("TextButton", v3, v9))
    end,
    getUserIdsForFacePile = function(a1) -- Line: 42; types: a1: table
        local v1 = {}
        local v2 = #a1

        for i = 1, v2 do
            v1[i] = a1[i].userId
        end

        return v1
    end,
    getDisplayName = function(a1, a2) -- Line: 51; upvalues: Array (val); types: a1: table, a2: string
        return Array.join(
            Array.map(
                a1,
                function(a1) -- Line: 53
                    return a1.displayName
                end
            ),
            a2
        )
    end,
}