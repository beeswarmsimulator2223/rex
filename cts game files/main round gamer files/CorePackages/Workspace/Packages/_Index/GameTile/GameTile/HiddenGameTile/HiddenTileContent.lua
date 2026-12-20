-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.HiddenGameTile.HiddenTileContent
-- Decompile time: 6.89 ms

local GuiService = game:GetService("GuiService")
local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local Display = require(Parent.Display)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local RoactNetworking = RoactServiceTags.RoactNetworking
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRoactService = RobloxAppHooks.useRoactService
local getGameTileHiddenStore = require(GameTile.HiddenGameTile.getGameTileHiddenStore)
local undoGameNotInterested = require(GameTile.undoGameNotInterested)
local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

return React.memo(function(a1)
    -- Line: 46
    -- upvalues: useDispatch (val), React (val), useTokens (val), useFocusGuiObject (val), useRoactService (val)
    -- upvalues: RoactNetworking (val), FFlagLuaAppNotInterestedMobileSnackbar (val), Signals (val), Display (val)
    -- upvalues: Responsive (val), SignalsReact (val), useLocalization (val)
    -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (val), getGameTileHiddenStore (val), GuiService (val)
    -- upvalues: undoGameNotInterested (val), View (val), Text (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local u2 = useDispatch()
    local u6 = React.useRef(nil)
    local v2 = useTokens()
    local u10 = useFocusGuiObject()
    local u13 = useRoactService(RoactNetworking)
    local v3 = nil

    if FFlagLuaAppNotInterestedMobileSnackbar then
        v3 = SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 54; upvalues: Signals (upval), Display (upval), Responsive (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 55
                        -- upvalues: Display (upval), Responsive (upval)
                        return Responsive.getIsCompactTouch(Display.GetDisplayStore(a1).getViewportSize(a1), (Responsive.GetInputModeStore(a1).getPreferredInputType(a1)))
                    end)
                end,
                {}
            ))
        )
    end

    local v4 = useLocalization({
        undoLabel = "Feature.GameDetails.Action.Undo",
        hiddenTileMessage = "Feature.GameDetails.Message.SuggestLessOften",
        giveFeedbackLabel = if not FFlagLuaAppNotInterestedTileFeedbackButton then nil else "Feature.GameDetails.Action.GiveFeedback",
    })
    local v5 = nil
    local v6 = nil

    if FFlagLuaAppNotInterestedTileFeedbackButton then
        local useMemo_2 = React.useMemo
        v1 = {a1.collectionId, a1.universeId}
        v5 = SignalsReact.useSignalState(
            (useMemo_2(
                function() -- Line: 75; upvalues: getGameTileHiddenStore (upval), a1 (val), Signals (upval)
                    local getFeedbackOpeners = (getGameTileHiddenStore(a1.collectionId or "")).getFeedbackOpeners
                    return Signals.createComputed(function(a1_2)
                        -- Line: 77
                        -- upvalues: getFeedbackOpeners (val), a1 (upval)
                        return (getFeedbackOpeners(a1_2))[a1.universeId] ~= nil
                    end)
                end,
                v1
            ))
        )
        local useCallback = React.useCallback
        local v7 = {a1.collectionId, a1.universeId}
        v6 = useCallback(
            function() -- Line: 83; upvalues: getGameTileHiddenStore (upval), a1 (val)
                local v1 = (getGameTileHiddenStore(a1.collectionId or "").getFeedbackOpeners(false))[a1.universeId]

                if v1 then
                    v1()
                end
            end,
            v7
        )
    end

    local useCallback_2 = React.useCallback
    v1 = {
        u13,
        u10,
        a1.setGameHidden,
        a1.universeId,
        a1.collectionId,
        a1.appPage,
        a1.parentRef,
        u2,
        a1.isSponsored,
    }
    local v8 = useCallback_2(
        function()
            -- Line: 93
            -- upvalues: GuiService (upval), u6 (val), a1 (val), u10 (val), undoGameNotInterested (upval), u2 (val)
            -- upvalues: u13 (val)
            undoGameNotInterested({
                appPage = a1.appPage,
                collectionId = a1.collectionId,
                dispatch = u2,
                isSponsored = a1.isSponsored,
                networking = u13,
                onOptimisticUnhide = function() -- Line: 94; upvalues: GuiService (upval), u6 (upval), a1 (upval), u10 (upval)
                    if GuiService.SelectedCoreObject == u6.current then
                        task.delay(
                            0,
                            function() -- Line: 96; upvalues: a1 (upval), u10 (upval)
                                if a1.parentRef then
                                    u10(a1.parentRef.current)
                                end
                            end
                        )
                    end
                end,
                setGameHidden = a1.setGameHidden,
                universeId = a1.universeId,
            })
        end,
        v1
    )
    local createElement = React.createElement
    local v9 = {
        Message = if not FFlagLuaAppNotInterestedMobileSnackbar or not v3 then
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    TextWrapped = true,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    fontStyle = v2.Typography.BodySmall,
                    Size = UDim2.fromScale(1, 0),
                    Text = v4.hiddenTileMessage,
                    textStyle = v2.Color.Content.Default,
                }
            )
        else
            nil,
        UndoButton = React.createElement(
            Button,
            {
                LayoutOrder = 2,
                onActivated = v8,
                size = InputSize.XSmall,
                text = v4.undoLabel,
                variant = ButtonVariant.Standard,
                ref = u6,
                testId = ("--game-tile-hidden-undo-%*"):format(a1.universeId),
            }
        ),
    }
    v9.GiveFeedbackButton = if not FFlagLuaAppNotInterestedTileFeedbackButton or not v5 then
        nil
    else
        React.createElement(
            Button,
            {
                LayoutOrder = 3,
                onActivated = v6,
                size = InputSize.XSmall,
                text = v4.giveFeedbackLabel,
                variant = ButtonVariant.Standard,
                testId = ("--game-tile-hidden-give-feedback-%*"):format(a1.universeId),
            }
        )

    return createElement(
        View,
        {
            tag = "size-full gap-small col align-x-center align-y-center bg-surface-100 radius-medium padding-medium",
        },
        v9
    )
end)