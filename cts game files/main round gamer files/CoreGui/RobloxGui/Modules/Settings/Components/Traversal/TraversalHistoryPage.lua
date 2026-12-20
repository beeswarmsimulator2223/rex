-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.Traversal.TraversalHistoryPage
-- Decompile time: 7.78 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Cryo = require(CorePackages.Packages.Cryo)
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local Parent_3 = script.Parent.Parent.Parent
local ReactPageSignal = require(Parent_3.ReactPageSignal)
local TraversalLeaveConfirmation = require(script.Parent.TraversalLeaveConfirmation)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType
local View = Foundation.View
local Traversal = CoreScriptsRoactCommon.Traversal
local default = Traversal.LocalTraversalHistory.default
local GetInputModeStore = Responsive.GetInputModeStore
local Input = Responsive.Input
local Constants = Traversal.Constants
local HistoryPage = Traversal.HistoryPage
local useHistoryItems = Traversal.useHistoryItems
local FIntMaximumTraversalHistoryItemsFetch = Traversal.Flags.FIntMaximumTraversalHistoryItemsFetch
local FFlagTraversalExpPagePaddingFixes = Traversal.Flags.FFlagTraversalExpPagePaddingFixes
local FFlagIntegrateTraversalHistoryInSideSheet = SharedFlags.FFlagIntegrateTraversalHistoryInSideSheet

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 36
        -- upvalues: React (val), FIntMaximumTraversalHistoryItemsFetch (val), useHistoryItems (val), Constants (val)
        -- upvalues: SignalsReact (val), ReactPageSignal (val), UserInputService (val), GetInputModeStore (val)
        -- upvalues: Input (val), GuiService (val), Cryo (val), getRbxThumb (val), ThumbnailType (val)
        -- upvalues: ThumbnailSize (val), default (val), View (val), FFlagIntegrateTraversalHistoryInSideSheet (val)
        -- upvalues: FFlagTraversalExpPagePaddingFixes (val), HistoryPage (val), TraversalLeaveConfirmation (val)
        -- types: a1: table
        local u5 = React.useRef(nil)
        React.useImperativeHandle(
            a2,
            function() -- Line: 38; upvalues: u5 (val)
                return u5.current
            end,
            {}
        )

        local u15, u16 = React.useState(FIntMaximumTraversalHistoryItemsFetch)
        local u19 = useHistoryItems(u15)
        local v1, u25 = React.useState(Constants.NO_UNIVERSE_ID)
        local u29 = SignalsReact.useSignalState(ReactPageSignal)

        React.useEffect(
            function()
                -- Line: 45
                -- upvalues: UserInputService (upval), GetInputModeStore (upval), Input (upval), u5 (val)
                -- upvalues: GuiService (upval)
                local LastInputType = UserInputService:GetLastInputType()
                local v1 = GetInputModeStore().getLastInputType()
                local v2 = true

                if v1 ~= Input.Directional then
                    v2 = false

                    if v1 == Input.Pointer then
                        v2 = LastInputType == Enum.UserInputType.Keyboard
                    end
                end

                if v2 and u5.current then
                    GuiService.SelectedCoreObject = u5.current
                end
            end,
            {}
        )

        local v2 = {u25}
        local v3 = React.useCallback(
            function(a1) -- Line: 54; upvalues: u25 (val); types: a1: number
                u25(a1)
            end,
            v2
        )
        local v4 = React.useCallback(
            function()
                -- Line: 58
                -- upvalues: u25 (val), Constants (upval), UserInputService (upval), GetInputModeStore (upval)
                -- upvalues: Input (upval), u5 (val), GuiService (upval)
                u25(Constants.NO_UNIVERSE_ID)

                local LastInputType = UserInputService:GetLastInputType()
                local v1 = GetInputModeStore().getLastInputType()
                local v2 = true

                if v1 ~= Input.Directional then
                    v2 = false

                    if v1 == Input.Pointer then
                        v2 = LastInputType == Enum.UserInputType.Keyboard
                    end
                end

                if v2 and u5.current then
                    GuiService.SelectedCoreObject = u5.current
                end
            end,
            {}
        )
        local v5 = {u19}
        v2 = React.useMemo(
            function()
                -- Line: 68
                -- upvalues: Cryo (upval), u19 (val), getRbxThumb (upval), ThumbnailType (upval), ThumbnailSize (upval)
                return (Cryo.List.map(
                    u19,
                    function(a1)
                        -- Line: 69
                        -- upvalues: getRbxThumb (upval), ThumbnailType (upval), ThumbnailSize (upval)
                        return {
                            placeId = a1.placeId,
                            universeId = a1.universeId,
                            name = a1.name,
                            image = getRbxThumb(ThumbnailType.GameIcon, a1.universeId, ThumbnailSize.Medium),
                            rating = a1.rating,
                        }
                    end
                ))
            end,
            v5
        )
        local v6 = {u15}
        local v7 = React.useCallback(
            function(a1) -- Line: 81; upvalues: u15 (val), default (upval), u16 (val); types: a1: number
                if #default:getUniverseHistory() <= u15 then
                    return
                end

                u16(u15 + a1)
            end,
            v6
        )
        v5 = false

        if next(v2) ~= nil then
            v5 = React.createElement(
                View,
                {
                    tag = "size-full "
                        .. (if not FFlagIntegrateTraversalHistoryInSideSheet then
                            if not FFlagTraversalExpPagePaddingFixes then "padding-large" else "padding-top-medium"
                        else
                            ""),
                },
                {
                    HistoryPage = React.createElement(
                        HistoryPage,
                        {
                            historyItems = v2,
                            onHistoryClose = function() -- Line: 93; upvalues: u29 (val)
                                u29.setCurrentReactPage(nil)
                            end,
                            onCardItemActivated = v3,
                            onLoadMoreHistory = v7,
                            ref = u5,
                        }
                    ),
                },
                {
                    Dialog = React.createElement(
                        TraversalLeaveConfirmation,
                        {
                            source = "history_landing_page",
                            isDialogOpen = Constants.NO_UNIVERSE_ID < v1,
                            onCancel = v4,
                            onClose = v4,
                            universeId = v1,
                        }
                    ),
                }
            )
        end

        return v5
    end)
)