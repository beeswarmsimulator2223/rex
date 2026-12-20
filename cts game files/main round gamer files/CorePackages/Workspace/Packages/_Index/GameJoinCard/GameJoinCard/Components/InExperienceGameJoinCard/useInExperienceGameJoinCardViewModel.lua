-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.InExperienceGameJoinCard.useInExperienceGameJoinCardViewModel
-- Decompile time: 7.19 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local DataHydration = require(Parent.DataHydration)
local UserProfileStore = (require(Parent.UserProfiles.Stores)).UserProfileStore
local useExperienceBannerImage = require(Parent.GameDetail).useExperienceBannerImage
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(GameJoinCard.Components.Actions.Types)

local TextKeys = require(GameJoinCard.Components.Actions.TextKeys)
require(GameJoinCard.Components.MobileGameJoinCard.MobileGameJoinCard)
require(script.Parent.Types)

local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local DataStatus = DataHydration.DataStatus
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local u77 = DataHydration.Presence.PresenceStore.get()
local u79 = UserProfileStore.get()

local function noop() -- Line: 47
end

local function isInGame(a1) -- Line: 49; upvalues: PresenceType (val)
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.userPresenceType == PresenceType.InGame then
            v1 = a1.universeId ~= ""
        end
    end

    return v1
end

return function(a1)
    -- Line: 53
    -- upvalues: React (val), Signals (val), u77 (val), DataStatus (val), SignalsReact (val), PresenceType (val)
    -- upvalues: u79 (val), useExperienceBannerImage (val), getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val)
    -- upvalues: useLocalization (val), TextKeys (val), UserCtaAction (val), ButtonVariant (val), InputSize (val)
    -- upvalues: noop (val)
    local u44, universeId
    local userId = a1.userId
    local onJoin = a1.onJoin
    local onClose = a1.onClose
    local v1 = {userId}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 58; upvalues: Signals (upval), u77 (upval), userId (val), DataStatus (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 59
                    -- upvalues: u77 (upval), userId (upval), DataStatus (upval)
                    local v1 = u77.GetPresenceByUserId(userId)
                    local v2 = v1.data(a1)
                    local v3 = {presence = v2}
                    local v4 = false

                    if v2 == nil then
                        v4 = (v1.status(a1)) == DataStatus.NotReady
                    end

                    v3.isLoading = v4

                    return v3
                end)
            end,
            v1
        ))
    )
    local presence = v2.presence
    local u22 = false

    if presence ~= nil then
        u22 = false

        if presence.userPresenceType == PresenceType.InGame then
            u22 = presence.universeId ~= ""
        end
    end

    local v3 = {userId}
    local u29 = React.useMemo(
        function() -- Line: 72; upvalues: u79 (upval), userId (val)
            return u79.fetchNamesByUserIds({userId})
        end,
        v3
    )
    local v4 = {u29}
    v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 75; upvalues: Signals (upval), u29 (val)
                return Signals.createComputed(function(a1) -- Line: 76; upvalues: u29 (upval)
                    local v1
                    local v2 = u29(a1)
                    local data = v2 and v2.data and v2.data[1]
                    local v3 = {
                        name = if not data then
                            ""
                        else
                            if not data.names then "" else data.names.getCombinedName(a1),
                    }
                    local v4 = false

                    if v1 == "" then
                        v4 = false

                        if v2 ~= nil then
                            v4 = v2.status == "fetching"
                        end
                    end

                    v3.isLoading = v4

                    return v3
                end)
            end,
            v4
        ))
    )
    v4, u44 = React.useState(nil)
    local v5 = {presence, u22}

    React.useEffect(
        function() -- Line: 89; upvalues: u22 (val), u44 (val), presence (val)
            if u22 then
                u44(presence)
            end
        end,
        v5
    )

    local v6 = if not u22 then v4 else presence
    local v7 = useExperienceBannerImage(if not v6 then "" else v6.universeId, if not v6 then nil else if v6.rootPlaceId == "" then nil else v6.rootPlaceId)
    local v8 = if universeId == "" then
        nil
    else
        getRbxThumb(ThumbnailType.GameIcon, universeId, ThumbnailSize.Medium)
    local v9 = {userId, presence, u22}
    local u101 = React.useMemo(
        function() -- Line: 105; upvalues: u22 (val), presence (val), userId (val)
            if u22 and presence ~= nil then
                return {
                    userId = userId,
                    placeId = presence.placeId,
                    rootPlaceId = presence.rootPlaceId,
                    universeId = presence.universeId,
                }
            end

            return nil
        end,
        v9
    )
    local u105 = React.useRef(false)
    local v10 = {u101, onJoin, onClose}
    v9 = React.useCallback(
        function() -- Line: 118; upvalues: u105 (val), u101 (val), onJoin (val), onClose (val)
            if not u105.current and u101 ~= nil then
                u105.current = true
                onJoin(u101)
                onClose()
            end
        end,
        v10
    )
    local v11 = useLocalization({join = TextKeys[UserCtaAction.JoinExperience]})
    local isLoading = v2.isLoading or v3.isLoading
    local v12 = {
        {
            keepOpenOnActivate = true,
            id = UserCtaAction.JoinExperience,
            text = v11.join,
            variant = ButtonVariant.Emphasis,
            inputSize = InputSize.Medium,
            width = UDim.new(1, 0),
            isLoading = isLoading,
            isDisabled = not u22,
            onActivated = v9,
        },
    }

    return {
        canUsePlatformChat = false,
        ageCheckRequired = false,
        areActionsLoading = false,
        disableAppTelemetry = true,
        onClose = onClose,
        onJoin = v9,
        userId = userId,
        universeId = universeId,
        playerName = v3.name,
        experienceName = if not v6 then "" else v6.lastLocation,
        bannerImageUrl = v7.url,
        thumbnailImageUrl = v8,
        onChat = noop,
        isLoading = isLoading,
        isInExperience = u22,
        actions = v12,
    }
end