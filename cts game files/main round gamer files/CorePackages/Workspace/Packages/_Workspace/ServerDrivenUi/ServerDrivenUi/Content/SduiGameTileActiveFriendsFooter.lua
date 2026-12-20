-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiGameTileActiveFriendsFooter
-- Decompile time: 24.32 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorShape = Foundation.Enums.StatusIndicatorShape
local StatusIndicatorSize = Foundation.Enums.StatusIndicatorSize
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SduiTileFooter = require(ServerDrivenUi.Content.SduiTileFooter)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiParsers = SduiCoreSystem.SduiParsers
local UserProfiles = require(Parent.UserProfiles)
local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
local SduiInGameFriendsData = require(ServerDrivenUi.DataStore.SduiInGameFriendsData)
local DataHydration = require(Parent.DataHydration)

require(Parent.DataHydration.UserProfile)

local getAndFetchUserNamesByUserIds = DataHydration.UserProfile.getAndFetchUserNamesByUserIds
local FFlagHomeFriendNamesUseUserProfileHydration = require(Parent.SharedFlags).FFlagHomeFriendNamesUseUserProfileHydration
local FFlagSduiActiveFriendsFooterTreatment = require(Parent.SharedFlags).FFlagSduiActiveFriendsFooterTreatment
local FFlagSduiGameTileFixFacePileZIndex = (require(Parent.SharedFlags)).FFlagSduiGameTileFixFacePileZIndex

local function getUserIdsForFacePile(a1, a2) -- Line: 72; types: a1: table, a2: number
    local v1 = {}

    for i = 1, a2 do
        v1[i] = a1[i].userId
    end

    return v1
end

local function getDisplayText(a1, a2, a3) -- Line: 81; types: a1: table, a2: string, a3: number
    local v1 = {}

    for i = 1, a3 do
        v1[i] = a1[i].displayName
    end

    return table.concat(v1, a2)
end

local function getFormattedText(a1, a2, a3) -- Line: 90; types: a1: table, a2: number, a3: table
    if a2 == 0 then
        return nil
    end

    local textFormatOne = if a2 ~= 1 then
        if a2 ~= 2 then a3.textFormatMany else a3.textFormatTwo
    else
        a3.textFormatOne

    if textFormatOne and textFormatOne ~= "" then
        local displayName

        if not (if not a1[1] then nil else a1[1].displayName)
            and textFormatOne:find("{name}", 1, true) then
            return nil
        end

        return (textFormatOne:gsub(
            "{(%w+)}",
            {name = displayName or "", count = tostring(a2 - 1)}
        ))
    end

    return nil
end

local function alphabeticalSort(a1, a2) -- Line: 118; types: a1: table, a2: table
    if not a1.displayName then
        return false
    end

    if not a2.displayName then
        return true
    end

    return (a1.displayName:lower()) < a2.displayName:lower()
end

local function getSortedFriendNames(a1, a2)
    -- Line: 128
    -- upvalues: DataHydration (val), alphabeticalSort (val)
    -- types: a1: table
    local v1
    local v2 = {}

    if a2.status == DataHydration.DataStatus.NotReady then
        return v2
    end

    for i, j in a1 do
        v1 = a2.namesByUserId[tostring(j)]

        if v1 then
            table.insert(
                v2,
                {userId = j, displayName = v1.combinedName}
            )
        end
    end

    table.sort(v2, alphabeticalSort)

    return v2
end

local function getSortedFriendDisplayNames(a1, a2) -- Line: 143; upvalues: UserProfiles (val), alphabeticalSort (val)
    if a1 and a2 and a2.data then
        local v1 = {}

        for i, j in a1 do
            table.insert(
                v1,
                {
                    userId = j,
                    displayName = UserProfiles.Selectors.getCombinedNameFromId(a2.data, j),
                }
            )
        end

        table.sort(v1, alphabeticalSort)

        return v1
    end

    return {}
end

return React.memo(function(a1)
    -- Line: 162
    -- upvalues: useTokens (val), React (val), SduiParsers (val), SduiActionType (val), useLocalization (val)
    -- upvalues: SduiInGameFriendsData (val), SignalsReact (val), FFlagHomeFriendNamesUseUserProfileHydration (val)
    -- upvalues: useUserProfilesFetch (val), UserProfiles (val), getAndFetchUserNamesByUserIds (val)
    -- upvalues: getSortedFriendNames (val), getSortedFriendDisplayNames (val)
    -- upvalues: FFlagSduiActiveFriendsFooterTreatment (val), getFormattedText (val), getDisplayText (val)
    -- upvalues: FFlagSduiGameTileFixFacePileZIndex (val), StatusIndicator (val), StatusIndicatorVariant (val)
    -- upvalues: StatusIndicatorShape (val), StatusIndicatorSize (val), SduiTileFooter (val)
    -- types: a1: table
    local createElement, v1, v2, v3, v4, v5
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local automaticSize = a1.automaticSize
    local size = a1.size
    local zIndex = a1.zIndex
    local position = a1.position
    local v6 = useTokens()
    local iconWidth = a1.iconWidth or v6.Size.Size_500
    local useCallback = React.useCallback
    local v7 = {
        a1.placeId,
        a1.universeId,
        a1.analyticsContext,
        a1.onActivated,
        a1.sduiContext,
    }
    local v8 = useCallback(
        function(a1_2) -- Line: 174; upvalues: a1 (val), SduiParsers (upval), SduiActionType (upval)
            if a1.onActivated then
                a1.onActivated(a1_2)
                return
            end

            local v1 = SduiParsers.safeParseCallback(
                {
                    actionType = SduiActionType.OpenJoinFriends,
                    actionParams = {placeId = a1.placeId, universeId = a1.universeId},
                },
                a1.sduiContext,
                a1.analyticsContext
            )

            if v1 then
                v1(a1_2)
            end
        end,
        v7
    )
    local v9 = useLocalization({separator = "Feature.GameDetails.Label.FriendsSeparator"})
    local u31 = SignalsReact.useSignalState(SduiInGameFriendsData.getInGameFriendsByGame)
    local useMemo = React.useMemo
    local v10 = {u31, a1.universeId}
    local u38 = useMemo(
        function() -- Line: 198; upvalues: u31 (val), a1 (val)
            local v1 = {}

            for i, j in u31[a1.universeId] or {} do
                table.insert(v1, i)
            end

            return v1
        end,
        v10
    )
    local u52 = if not FFlagHomeFriendNamesUseUserProfileHydration then
        useUserProfilesFetch({
            userIds = u38,
            query = UserProfiles.Queries.userProfilesCombinedNameByUserIds,
            skip = #u38 == 0,
        })
    else
        nil
    local u71 = nil

    if FFlagHomeFriendNamesUseUserProfileHydration then
        local u60 = table.concat(u38, ",")
        v1 = {u60}
        u71 = SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 217; upvalues: getAndFetchUserNamesByUserIds (upval), u60 (val)
                    return getAndFetchUserNamesByUserIds(string.split(u60, ","))
                end,
                v1
            ))
        )
    end

    local v11 = {u38, u52, u71}
    local v12 = React.useMemo(
        function()
            -- Line: 223
            -- upvalues: u71 (ref), getSortedFriendNames (upval), u38 (val), getSortedFriendDisplayNames (upval)
            -- upvalues: u52 (val)
            if u71 then
                return (getSortedFriendNames(u38, u71))
            end

            return (getSortedFriendDisplayNames(u38, u52))
        end,
        v11
    )
    v11 = math.min(a1.maxAvatars or 3, #v12)
    v1 = FFlagSduiActiveFriendsFooterTreatment and getFormattedText(v12, #u38, a1)
        or getDisplayText(v12, v9.separator, v11)
    local v13 = {}

    for i = 1, v11 do
        v13[i] = v12[i].userId
    end

    local v14 = {}

    for j = 1, v11 do
        v2 = v13[j]
        v3 = ("userId_%*"):format(j)
        createElement = React.createElement
        v4 = {
            BackgroundTransparency = 0,
            LayoutOrder = j,
            BackgroundColor3 = v6.Color.Content.Muted.Color3,
            Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=100&h=100"):format(v2),
            Size = UDim2.fromOffset(iconWidth, iconWidth),
        }
        v4.Position = UDim2.fromOffset((j - 1) * iconWidth / 2, 0)
        v4.ZIndex = if not FFlagSduiGameTileFixFacePileZIndex then nil else v11 - j + 1
        v5 = {
            BorderRadius = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.5, 0)}
            ),
        }
        v5.Border = if not a1.hideBorder then
            React.createElement(
                "UIStroke",
                {
                    Transparency = 0,
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = v6.Color.System.Emphasis.Color3,
                }
            )
        else
            nil
        v5.PresenceDot = if not FFlagSduiActiveFriendsFooterTreatment or not a1.showPresenceDot then
            nil
        else
            React.createElement(
                StatusIndicator,
                {
                    variant = StatusIndicatorVariant.Success,
                    shape = StatusIndicatorShape.Circle,
                    size = StatusIndicatorSize.XSmall,
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.fromScale(1, 1),
                }
            )
        v14[v3] = (createElement("ImageLabel", v4, v5))
    end

    local createElement_5 = React.createElement
    local v15 = {
        position = position,
        anchorPoint = anchorPoint,
        automaticSize = automaticSize,
        size = size,
        layoutOrder = layoutOrder,
        zIndex = zIndex,
        sduiContext = a1.sduiContext,
    }
    local textIconGap = FFlagSduiActiveFriendsFooterTreatment and a1.textIconGap
        or v6.Gap.Small
    v15.textIconGap = textIconGap
    v15.leftText = v1
    v15.leftTextFlexMode = Enum.UIFlexMode.Shrink
    v15.leftIconComponent = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        v14
    )
    v15.onActivated = v8
    v15.testId = a1.testId

    return (createElement_5(SduiTileFooter, v15))
end)