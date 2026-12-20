-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.PlaceIdContainer
-- Decompile time: 4.93 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useSignalState = require(Parent.SignalsReact).useSignalState
local getPlaceDetailsStore = require(Parent.DataHydration.PlaceDetails).getPlaceDetailsStore
local DataStatus = require(Parent.DataHydration).DataStatus
local Logger = require(Parent.Loggers).Logger
local u37 = Logger.new(Logger, "PlaceIdContainer")
local GameCardGroupable = require(script.Parent.GameCardGroupable)
local GameCardContainer = require(script.Parent.GameCardContainer)
local GameCardError = require(script.Parent.GameCardError)
local GameAssetCard = require(script.Parent.GameAssetCard)

require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

local FFlagAppChatInvalidGameLinkCard = require(AppChat.Flags.FFlagAppChatInvalidGameLinkCard)
local HttpRequest = require(Parent.HttpRequest)
local u85 = {
    networkImpl = HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 31; upvalues: u37 (val), HttpRequest (val)
            u37:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
        maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
            nil
        else
            game:DefineFastInt("PlaceIdContainerHttpRetryCount", 4),
    }),
}

local function usePlaceUniverseId(a1)
    -- Line: 54
    -- upvalues: getPlaceDetailsStore (val), React (val), useSignalState (val), DataStatus (val)
    -- types: a1: string
    local u3 = getPlaceDetailsStore(false)
    local v1 = {u3, a1}
    local v2 = React.useMemo(
        function() -- Line: 56; upvalues: u3 (val), a1 (val)
            return u3.getAndFetchPlaceDetails(a1)
        end,
        v1
    )
    local v3 = useSignalState(v2.data)
    v1 = useSignalState(v2.status)
    local universeId = if not v3 then nil else v3.universeId
    local v4 = true

    if v1 ~= DataStatus.Failed then
        v4 = false

        if v1 == DataStatus.Ready then
            v4 = universeId == nil
        end
    end

    return universeId, v4
end

function PlaceIdContainer(a1)
    -- Line: 67
    -- upvalues: Cryo (val), u85 (val), usePlaceUniverseId (val), React (val), GameAssetCard (val)
    -- upvalues: FFlagAppChatInvalidGameLinkCard (val), GameCardError (val), GameCardGroupable (val)
    -- upvalues: GameCardContainer (val)
    local v1 = Cryo.Dictionary.join(u85, a1)
    local v2, v3 = usePlaceUniverseId(v1.placeId)

    if not v2 and v1.groupShape then
        return React.createElement(
            GameAssetCard,
            {
                isLoading = true,
                isError = FFlagAppChatInvalidGameLinkCard and v3,
                groupShape = v1.groupShape,
                mediaRef = v1.mediaRef,
            }
        )
    end

    if v2 then
        return React.createElement(
            GameCardContainer,
            Cryo.Dictionary.join(
                v1,
                {universeId = v2}
            )
        )
    end

    if FFlagAppChatInvalidGameLinkCard and v3 then
        return React.createElement(
            GameCardError,
            {}
        )
    end

    return React.createElement(
        GameCardGroupable,
        {isLoading = true, gameName = "", gameThumbnail = ""}
    )
end

return memo(PlaceIdContainer)