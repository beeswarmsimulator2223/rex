-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.PeopleCards
-- Decompile time: 9.41 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens

require(PeopleReactView.Stores.GetScrollingFrameStore)

local useCardLayoutValues = require(PeopleReactView.Hooks.useCardLayoutValues)
local useGetPeopleService = require(PeopleReactView.Hooks.useGetPeopleService)
local resolveMinimumCardWidth = require(PeopleReactView.Utils.resolveMinimumCardWidth)
local PersonCard = require(PeopleReactView.Components.Card.PersonCard)
local VirtualizedGrid = require(PeopleReactView.Components.Common.VirtualizedGrid)
local Constants = require(PeopleReactView.Constants)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage
local FFlagDeferPeoplePageContentsBesideSideSheet = SharedFlags.FFlagDeferPeoplePageContentsBesideSideSheet
local u58 = game:DefineFastInt("MaxNumUniversesExposedToCardTooltip", 3)
local u59 = false

return (React.memo(function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), useScaledValue (val), Constants (val)
    -- upvalues: FFlagDeferPeoplePageContentsBesideSideSheet (val), FFlagSideSheetOpenPeoplePage (val)
    -- upvalues: resolveMinimumCardWidth (val), React (val), useCardLayoutValues (val), useGetPeopleService (val)
    -- upvalues: SignalsReact (val), u59 (ref), u58 (val), PersonCard (val), VirtualizedGrid (val)
    -- types: a1: table
    local u52, u55, v1, v2
    local v3 = useTokens()
    local Medium = v3.Gap.Medium
    local u10 = useScaledValue(Constants.PEOPLEPAGE.PEOPLE_CARDS.MINIMUM_CARD_WIDTH)
    local u31 = if not FFlagDeferPeoplePageContentsBesideSideSheet then
        if not FFlagSideSheetOpenPeoplePage then
            u10
        else
            if not a1.minimumCardWidth then
                u10
            else
                a1.minimumCardWidth * v3.Config.UI.Scale
    else
        if not FFlagSideSheetOpenPeoplePage then
            if not FFlagSideSheetOpenPeoplePage then
                u10
            else
                if not a1.minimumCardWidth then
                    u10
                else
                    a1.minimumCardWidth * v3.Config.UI.Scale
        else
            resolveMinimumCardWidth(a1.minimumCardWidth, u10, v3.Config.UI.Scale)
    local u41 = nil
    local u50 = nil

    if FFlagSideSheetOpenPeoplePage then
        local v4
        v4, v2 = React.useState(false)
        u41 = v4
        local u42 = v2
        v1 = {u10}
        u50 = React.useCallback(
            function(a1) -- Line: 61; upvalues: u42 (ref), u10 (val); types: a1: number
                u42(a1 < u10)
            end,
            v1
        )
    end

    u52, v2, v1, u55 = useCardLayoutValues()
    local u59_2, u60 = React.useState(false)
    local u67 = SignalsReact.useSignalState((useGetPeopleService("PeopleListStore")).people)
    local useMemo = React.useMemo
    local v5 = {u59_2, a1.getUniversesExposedTo, a1.addUniverseToExposureList}
    local u78 = useMemo(
        function() -- Line: 75; upvalues: u59_2 (val), u59 (upval), a1 (val), Constants (upval), u58 (upval)
            if not u59_2
                and not u59
                and a1.getUniversesExposedTo
                and a1.addUniverseToExposureList then
                local v1 = 0

                for i, j in (a1.getUniversesExposedTo(Constants.PEOPLEPAGE.CARD_TOOLTIP.UNIVERSES_EXPOSED_TO_CARD_TOOLTIP)) do
                    if j == game.GameId then
                        return false
                    end

                    v1 = v1 + 1
                end

                if u58 <= v1 then
                    return false
                end

                a1.addUniverseToExposureList(Constants.PEOPLEPAGE.CARD_TOOLTIP.UNIVERSES_EXPOSED_TO_CARD_TOOLTIP, game.GameId)

                return true
            end

            return false
        end,
        v5
    )
    local u83 = React.useCallback(
        function() -- Line: 106; upvalues: u59 (upval), u60 (val)
            u59 = true
            u60(true)
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 111; upvalues: u83 (val)
            return function() -- Line: 112; upvalues: u83 (upval)
                u83()
            end
        end,
        {}
    )

    return (React.createElement(
        VirtualizedGrid,
        {
            scrollingFrameStore = a1.scrollingFrameStore,
            itemWidth = u52,
            itemHeight = v2,
            numColumns = v1,
            gapSize = Medium,
            numItems = #u67,
            layoutOrder = a1.LayoutOrder,
            onContainerWidthChanged = React.useCallback(
                function(a1)
                    -- Line: 118
                    -- upvalues: u55 (val), u31 (val), Medium (val), FFlagSideSheetOpenPeoplePage (upval), u50 (ref)
                    -- types: a1: number
                    local v1 = u55(u31, a1, Medium)

                    if FFlagSideSheetOpenPeoplePage then
                        u50(v1)
                    end
                end,
                if not FFlagSideSheetOpenPeoplePage then {u31, Medium} else {u55, u50, u31, Medium}
            ),
            getElement = React.useCallback(
                function(a1)
                    -- Line: 129
                    -- upvalues: u67 (val), React (upval), PersonCard (upval), u52 (val), u78 (val), u83 (val)
                    -- upvalues: u41 (ref)
                    -- types: a1: number
                    local v1

                    if not (if not (a1 > 0) then nil else if not (a1 <= #u67) then nil else u67[a1]) then
                        return nil
                    end

                    return React.createElement(
                        PersonCard,
                        {
                            width = u52,
                            person = v1,
                            showTooltip = u78,
                            onDismissTooltip = u83,
                            isCompactCardLayout = u41,
                        }
                    )
                end,
                {u67, u78, u83, u41}
            ),
        }
    ))
end))