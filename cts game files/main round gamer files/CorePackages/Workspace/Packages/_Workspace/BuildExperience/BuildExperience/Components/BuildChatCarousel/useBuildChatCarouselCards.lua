-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.useBuildChatCarouselCards
-- Decompile time: 17.48 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildGameCards = require(Parent.DataHydration.BuildGameCards)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.BuildChatCarouselTypes)

local BuildChatGameCard = require(script.Parent.BuildChatGameCard)
local BuildEmptyState = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local FFlagBuildChatCardCarouselTelemetry = require(BuildExperience.Flags.FFlagBuildChatCardCarouselTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local BuildGameCardsStatus = BuildGameCards.BuildGameCardsStatus

local function readTelemetryGranularity(a1) -- Line: 35; types: a1: table?
    local current = if a1 == nil then nil else a1.current

    if current ~= nil then
        return (current())
    end

    return {}
end

local function createGameCardsLoadCallback(a1, a2)
    -- Line: 42
    -- upvalues: sendBuildExperienceEvent (val)
    -- types: a1: boolean
    local u3 = os.clock()
    return function(a1_2, a2_2) -- Line: 47; upvalues: u3 (val), sendBuildExperienceEvent (upval), a2 (val), a1 (val)
        sendBuildExperienceEvent(
            "GAME_CARDS_LOAD",
            a2,
            {
                elapsedMs = tostring((math.max(0, (math.round(((os.clock()) - u3) * 1000))))),
                succeeded = tostring(a1_2),
                isNextPage = tostring(a1),
                cardCount = if a2_2 == nil then nil else tostring(#a2_2.gameCards),
            }
        )
    end
end

local function reportSwipe(a1, a2, a3, a4, a5)
    -- Line: 60
    -- upvalues: BuildGameCardsStatus (val), sendBuildExperienceEvent (val)
    -- types: a3: number, a4: number, a5: number
    local v1 = {index = tostring(a3), previousIndex = tostring(a5), cardCount = tostring(a4)}

    if a3 ~= 1 then
        local v2 = a2.getStatus(false)

        if v2 ~= BuildGameCardsStatus.Loading then
            v1.cardType = "game"
            v2 = (a2.getCards(false))[a3 - 1]

            if v2 ~= nil then
                v1.template = v2.template
                v1.variant = v2.variant
            end
        else
            v1.cardType = "loading"
        end
    else
        v1.cardType = "intro"
    end

    sendBuildExperienceEvent("CHAT_CAROUSEL_SWIPE", a1, v1)
end

local function renderIntroCard() -- Line: 92; upvalues: React (val), View (val), BuildEmptyState (val)
    return React.createElement(
        View,
        {tag = "col align-x-center align-y-center size-full"},
        {EmptyState = React.createElement(BuildEmptyState)}
    )
end

local function renderLoadingCard() -- Line: 100; upvalues: React (val), Skeleton (val), Radius (val)
    return React.createElement(
        Skeleton,
        {testId = "BuildChatCarousel.LoadingCard", radius = Radius.Large}
    )
end

local function createGameCard(a1, a2, a3, a4)
    -- Line: 110
    -- upvalues: React (val), BuildChatGameCard (val)
    -- types: a2: number, a3: function, a4: boolean
    local prompt = a1.prompt
    return {
        key = ("game%*"):format(a2),
        render = function(a1_2) -- Line: 119; upvalues: React (upval), BuildChatGameCard (upval), a1 (val), a4 (val)
            local createElement = React.createElement
            local v1 = BuildChatGameCard
            local v2 = {
                videoAssetId = a1.videoAssetId,
                shouldLoadVideo = a1_2.distanceFromSelected <= 2,
            }
            local isSelected = a1_2.isSelected and a4
            v2.isPlaying = isSelected

            return createElement(v1, v2)
        end,
        onSelected = if prompt == "" then
            nil
        else
            function(a1_2) -- Line: 128; upvalues: a3 (val), a1 (val), prompt (val)
                a3(a1)
                a1_2(prompt)
            end,
    }
end

return function(a1, a2, a3, a4, a5)
    -- Line: 140
    -- upvalues: BuildGameCards (val), FFlagBuildChatCardCarouselTelemetry (val), React (val), SignalsReact (val)
    -- upvalues: sendBuildExperienceEvent (val), BuildGameCardsStatus (val), renderIntroCard (val)
    -- upvalues: renderLoadingCard (val), createGameCard (val), reportSwipe (val)
    -- types: a2: function?, a3: boolean?, a4: boolean?, a5: function?
    local u9 = a1

    if not u9 then
        u9 = BuildGameCards.getBuildGameCardsStore(false)
    end

    local u12 = a3 ~= false
    local u16 = a4 ~= false
    local u26 = nil

    if FFlagBuildChatCardCarouselTelemetry then
        local v1 = React.useRef(a5)
        v1.current = a5
        u26 = v1
    end

    local u34 = React.useRef(a2)
    u34.current = a2
    local u39 = React.useCallback(
        function(a1) -- Line: 161; upvalues: u34 (val)
            local current = u34.current

            if current ~= nil then
                current(a1)
            end
        end,
        {}
    )
    local u47 = SignalsReact.useSignalState(u9.getCards)
    local u51 = SignalsReact.useSignalState(u9.getStatus)
    local v2 = {u9}

    React.useEffect(
        function() -- Line: 171; upvalues: u9 (val)
            return function() -- Line: 172; upvalues: u9 (upval)
                u9.reset()
            end
        end,
        v2
    )

    local u61 = React.useRef(false)
    local v3 = {u9, u16, u51, u26}

    React.useEffect(
        function()
            -- Line: 180
            -- upvalues: u16 (val), u61 (val), u9 (val), FFlagBuildChatCardCarouselTelemetry (upval), u26 (ref)
            -- upvalues: sendBuildExperienceEvent (upval), u51 (val), BuildGameCardsStatus (upval)
            local v1, v2

            if not u16 then
                return
            end

            if not u61.current then
                u61.current = true
                local fetchInitialPage = u9.fetchInitialPage

                if not FFlagBuildChatCardCarouselTelemetry then
                    v1 = nil
                else
                    v1 = {}
                    v2 = u26
                    local current = if v2 == nil then nil else v2.current
                    local u16_2 = if current == nil then {} else current()
                    local u18 = os.clock()
                    local u19 = false

                    function v1.onSettled(a1, a2)
                        -- Line: 47
                        -- upvalues: u18 (val), sendBuildExperienceEvent (upval), u16_2 (val), u19 (val)
                        sendBuildExperienceEvent(
                            "GAME_CARDS_LOAD",
                            u16_2,
                            {
                                elapsedMs = tostring((math.max(0, (math.round(((os.clock()) - u18) * 1000))))),
                                succeeded = tostring(a1),
                                isNextPage = tostring(u19),
                                cardCount = if a2 == nil then nil else tostring(#a2.gameCards),
                            }
                        )
                    end
                end

                fetchInitialPage(v1)

                return
            end

            if u51 == BuildGameCardsStatus.Idle then
                local ensureLoaded = u9.ensureLoaded

                if not FFlagBuildChatCardCarouselTelemetry then
                    v1 = nil
                else
                    v1 = {}
                    v2 = u26
                    local current_2 = if v2 == nil then nil else v2.current
                    local u44 = if current_2 == nil then {} else current_2()
                    local u46 = os.clock()
                    local u47 = false

                    function v1.onSettled(a1, a2)
                        -- Line: 47
                        -- upvalues: u46 (val), sendBuildExperienceEvent (upval), u44 (val), u47 (val)
                        sendBuildExperienceEvent(
                            "GAME_CARDS_LOAD",
                            u44,
                            {
                                elapsedMs = tostring((math.max(0, (math.round(((os.clock()) - u46) * 1000))))),
                                succeeded = tostring(a1),
                                isNextPage = tostring(u47),
                                cardCount = if a2 == nil then nil else tostring(#a2.gameCards),
                            }
                        )
                    end
                end

                ensureLoaded(v1)
            end
        end,
        v3
    )

    v3 = {u47, u51, u39, u12}
    local v4 = {u9, u26}

    return {
        cards = React.useMemo(
            function()
                -- Line: 201
                -- upvalues: renderIntroCard (upval), u39 (val), u51 (val), BuildGameCardsStatus (upval)
                -- upvalues: renderLoadingCard (upval), u47 (val), createGameCard (upval), u12 (val)
                local v1 = {
                    {
                        key = "intro",
                        render = renderIntroCard,
                        onSelected = function(a1) -- Line: 206; upvalues: u39 (upval)
                            u39(nil)
                            a1("")
                        end,
                    },
                }

                if u51 == BuildGameCardsStatus.Loading then
                    table.insert(
                        v1,
                        {key = "loading", render = renderLoadingCard}
                    )
                end

                for i, j in u47 do
                    table.insert(v1, (createGameCard(j, i, u39, u12)))
                end

                return v1
            end,
            v3
        ),
        onSelectedIndexChanged = React.useCallback(
            function(a1, a2, a3)
                -- Line: 225
                -- upvalues: FFlagBuildChatCardCarouselTelemetry (upval), reportSwipe (upval), u26 (ref), u9 (val)
                -- upvalues: sendBuildExperienceEvent (upval)
                -- types: a1: number, a2: number, a3: number?
                if FFlagBuildChatCardCarouselTelemetry and a3 ~= nil then
                    local v1 = reportSwipe
                    local v2 = u26
                    local current = if v2 == nil then nil else v2.current

                    v1(
                        if current == nil then {} else current(),
                        u9,
                        a1,
                        a2,
                        a3
                    )
                end

                if a2 - a1 <= 5 then
                    local v3
                    local loadNextPage = u9.loadNextPage

                    if not FFlagBuildChatCardCarouselTelemetry then
                        v3 = nil
                    else
                        v3 = {}
                        local v4 = u26
                        local current_2 = if v4 == nil then nil else v4.current
                        local u42 = if current_2 == nil then {} else current_2()
                        local u44 = os.clock()
                        local u45 = true

                        function v3.onSettled(a1, a2)
                            -- Line: 47
                            -- upvalues: u44 (val), sendBuildExperienceEvent (upval), u42 (val), u45 (val)
                            sendBuildExperienceEvent(
                                "GAME_CARDS_LOAD",
                                u42,
                                {
                                    elapsedMs = tostring((math.max(0, (math.round(((os.clock()) - u44) * 1000))))),
                                    succeeded = tostring(a1),
                                    isNextPage = tostring(u45),
                                    cardCount = if a2 == nil then nil else tostring(#a2.gameCards),
                                }
                            )
                        end
                    end

                    loadNextPage(v3)
                end
            end,
            v4
        ),
    }
end