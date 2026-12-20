-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiGameTileFooter
-- Decompile time: 7.79 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local abbreviateCount = (require(Parent.Localization)).abbreviateCount

require(Parent.Foundation)

local Images = (require(Parent.FoundationImages)).Images
require(Parent.SduiCoreSystem)

local SduiGameTileActiveFriendsFooter = require(ServerDrivenUi.Content.SduiGameTileActiveFriendsFooter)
local SduiTileFooter = require(ServerDrivenUi.Content.SduiTileFooter)
local SduiInGameFriendsData = require(ServerDrivenUi.DataStore.SduiInGameFriendsData)
local FFlagLuaAppFixInlineSignalsReactPattern = require(Parent.SharedFlags).FFlagLuaAppFixInlineSignalsReactPattern
local FFlagSduiGameTileUseFooterComponentAsDefault = require(Parent.SharedFlags).FFlagSduiGameTileUseFooterComponentAsDefault
local FFlagSduiActiveFriendsFooterTreatment = (require(Parent.SharedFlags)).FFlagSduiActiveFriendsFooterTreatment

return React.memo(function(a1)
    -- Line: 43
    -- upvalues: SduiInGameFriendsData (val), FFlagLuaAppFixInlineSignalsReactPattern (val), React (val)
    -- upvalues: SignalsReact (val), SduiTileFooter (val), FFlagSduiActiveFriendsFooterTreatment (val)
    -- upvalues: SduiGameTileActiveFriendsFooter (val), FFlagSduiGameTileUseFooterComponentAsDefault (val), Images (val)
    -- upvalues: abbreviateCount (val)
    -- types: a1: table
    local ratingText, sduiContext, v1, v2, v3, v4
    local getInGameFriendsByGame = SduiInGameFriendsData.getInGameFriendsByGame

    if not FFlagLuaAppFixInlineSignalsReactPattern then
        v1 = SignalsReact.useSignalState(function(a1_2) -- Line: 60; upvalues: getInGameFriendsByGame (val), a1 (val)
            local v1 = getInGameFriendsByGame(a1_2)[a1.universeId]

            if v1 then
                for i in v1 do
                    return true
                end
            end

            return false
        end)
    else
        local useCallback = React.useCallback
        v2 = {getInGameFriendsByGame, a1.universeId}
        v1 = SignalsReact.useSignalState(
            (useCallback(
                function(a1_2) -- Line: 48; upvalues: getInGameFriendsByGame (val), a1 (val)
                    local v1 = getInGameFriendsByGame(a1_2)[a1.universeId]

                    if v1 then
                        for i in v1 do
                            return true
                        end
                    end

                    return false
                end,
                v2
            ))
        )
    end

    if not a1.isSelected and not a1.isHovered then
        if v1 then
            if FFlagSduiActiveFriendsFooterTreatment and a1.activeFriendsFooterComponent then
                return a1.activeFriendsFooterComponent
            end

            return React.createElement(
                SduiGameTileActiveFriendsFooter,
                {
                    testId = "--sdui-game-tile-footer-active-friends",
                    hideBorder = true,
                    placeId = a1.placeId,
                    universeId = a1.universeId,
                    sduiContext = a1.sduiContext,
                    analyticsContext = a1.analyticsContext,
                }
            )
        end

        if FFlagSduiGameTileUseFooterComponentAsDefault and a1.useFooterComponentAsDefault then
            return a1.footerComponent
        end

        if a1.ratingText and a1.ratingText ~= "" then
            sduiContext = a1.sduiContext
            ratingText = a1.ratingText
            v2 = if not a1.ratingText then nil else Images["icons/status/games/rating_small"]
            v3 = nil
            v4 = nil

            if a1.playerCount ~= nil then
                v4 = if a1.playerCount ~= -1 then
                    abbreviateCount(a1.playerCount, sduiContext.dependencies.localization:GetLocale())
                else
                    "--"
                v3 = Images["icons/status/games/people-playing_small"]
            end

            return React.createElement(
                SduiTileFooter,
                {
                    testId = "--sdui-game-tile-footer-rating",
                    sduiContext = a1.sduiContext,
                    leftText = ratingText,
                    leftIcon = v2,
                    rightText = v4,
                    rightIcon = v3,
                    fontStyle = a1.metadataFontStyle,
                }
            )
        end

        return a1.footerComponent
    end

    if a1.ageRatingText and a1.ageRatingText ~= "" then
        return React.createElement(
            SduiTileFooter,
            {
                testId = "--sdui-game-tile-footer-age-rating",
                leftText = a1.ageRatingText,
                analyticsContext = a1.analyticsContext,
                fontStyle = a1.metadataFontStyle,
            }
        )
    end

    if v1 then
        if FFlagSduiActiveFriendsFooterTreatment and a1.activeFriendsFooterComponent then
            return a1.activeFriendsFooterComponent
        end

        return React.createElement(
            SduiGameTileActiveFriendsFooter,
            {
                testId = "--sdui-game-tile-footer-active-friends",
                hideBorder = true,
                placeId = a1.placeId,
                universeId = a1.universeId,
                sduiContext = a1.sduiContext,
                analyticsContext = a1.analyticsContext,
            }
        )
    end

    if FFlagSduiGameTileUseFooterComponentAsDefault and a1.useFooterComponentAsDefault then
        return a1.footerComponent
    end

    if a1.ratingText and a1.ratingText ~= "" then
        sduiContext = a1.sduiContext
        ratingText = a1.ratingText
        v2 = if not a1.ratingText then nil else Images["icons/status/games/rating_small"]
        v3 = nil
        v4 = nil

        if a1.playerCount ~= nil then
            v4 = if a1.playerCount ~= -1 then
                abbreviateCount(a1.playerCount, sduiContext.dependencies.localization:GetLocale())
            else
                "--"
            v3 = Images["icons/status/games/people-playing_small"]
        end

        return React.createElement(
            SduiTileFooter,
            {
                testId = "--sdui-game-tile-footer-rating",
                sduiContext = a1.sduiContext,
                leftText = ratingText,
                leftIcon = v2,
                rightText = v4,
                rightIcon = v3,
                fontStyle = a1.metadataFontStyle,
            }
        )
    end

    return a1.footerComponent
end)