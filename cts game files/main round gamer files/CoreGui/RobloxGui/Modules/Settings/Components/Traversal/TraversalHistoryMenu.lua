-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.Traversal.TraversalHistoryMenu
-- Decompile time: 9.85 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local TraversalLeaveConfirmation = require(script.Parent.TraversalLeaveConfirmation)
local Parent = script.Parent.Parent.Parent
local EnumReactPage = require(Parent.EnumReactPage)
local ReactPageSignal = require(Parent.ReactPageSignal)
local Utility = require(Parent.Utility)
local View = Foundation.View
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local getRbxThumb = Foundation.Utility.getRbxThumb
local SettingsShowSignal = CoreScriptsCommon.SettingsShowSignal
local Traversal = CoreScriptsRoactCommon.Traversal
local default = Traversal.LocalTraversalHistory.default
local GetInputModeStore = Responsive.GetInputModeStore
local Input = Responsive.Input
local Constants = Traversal.Constants
local HistoryMenu = Traversal.HistoryMenu
local useHistoryItems = Traversal.useHistoryItems
local useTokens = Foundation.Hooks.useTokens
local FFlagAddTraversalHistoryReactMenuButtons = require(Parent.Flags.FFlagAddTraversalHistoryReactMenuButtons)

local function historyToMenuItems(a1)
    -- Line: 44
    -- upvalues: getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val)
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {
                universeId = j.universeId,
                text = j.name,
                icon = getRbxThumb(ThumbnailType.GameIcon, j.universeId, ThumbnailSize.Small),
            }
        )
    end

    return v1
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 56
        -- upvalues: React (val), FFlagAddTraversalHistoryReactMenuButtons (val), useHistoryItems (val)
        -- upvalues: historyToMenuItems (val), Constants (val), useTokens (val), SignalsReact (val)
        -- upvalues: ReactPageSignal (val), SettingsShowSignal (val), GuiService (val), UserInputService (val)
        -- upvalues: GetInputModeStore (val), Input (val), Utility (val), EnumReactPage (val), default (val), View (val)
        -- upvalues: HistoryMenu (val), TraversalLeaveConfirmation (val)
        -- types: a1: table
        local u41
        local anchorRef = React.useRef(a1.anchorParent)

        if FFlagAddTraversalHistoryReactMenuButtons and a1.anchorRef then
            anchorRef = a1.anchorRef
        end

        local u10 = useHistoryItems()
        local v1 = {u10}
        local v2 = React.useMemo(
            function() -- Line: 62; upvalues: historyToMenuItems (upval), u10 (val)
                return (historyToMenuItems(u10))
            end,
            v1
        )
        local idleButtonStateIsDown = if a1.idleButtonStateIsDown == nil then
            Constants.DEFAULT_CHEVRON_BUTTON_STATE
        else
            a1.idleButtonStateIsDown
        local u25, u26 = React.useBinding(Enum.SelectionBehavior.Stop)
        local v3 = {idleButtonStateIsDown}
        local v4 = React.useMemo(
            function() -- Line: 68; upvalues: idleButtonStateIsDown (val), u25 (val)
                return {
                    SelectionBehaviorUp = if not idleButtonStateIsDown then Enum.SelectionBehavior.Stop else u25,
                    SelectionBehaviorDown = if idleButtonStateIsDown then Enum.SelectionBehavior.Stop else u25,
                }
            end,
            v3
        )
        local u35 = useTokens()
        v3, u41 = React.useState(Constants.NO_UNIVERSE_ID)
        local u45 = SignalsReact.useSignalState(ReactPageSignal)
        local useCallback = React.useCallback
        local v5 = {a1.currentPageChangeSignal, SettingsShowSignal, GuiService.NativeClose}
        local v6 = useCallback(
            function(a1_2)
                -- Line: 77
                -- upvalues: SettingsShowSignal (upval), FFlagAddTraversalHistoryReactMenuButtons (upval), a1 (val)
                -- upvalues: GuiService (upval)
                local v1 = {
                    onSettingsVisible = SettingsShowSignal:connect(function(a1) -- Line: 79; upvalues: a1_2 (val)
                        if not a1 then
                            a1_2()
                        end
                    end),
                }
                v1.onPageChanged = if not FFlagAddTraversalHistoryReactMenuButtons then
                    a1.currentPageChangeSignal:connect(function() -- Line: 85; upvalues: a1_2 (val)
                        a1_2()
                    end)
                else
                    if not a1.currentPageChangeSignal then
                        nil
                    else
                        a1.currentPageChangeSignal:connect(function() -- Line: 85; upvalues: a1_2 (val)
                            a1_2()
                        end)
                v1.onNativeClose = GuiService.NativeClose:Connect(function() -- Line: 89; upvalues: a1_2 (val)
                    a1_2()
                end)

                return v1
            end,
            v5
        )
        local v7 = {u41}
        local v8 = React.useCallback(
            function(a1) -- Line: 96; upvalues: u41 (val), u26 (val); types: a1: number
                u41(a1)
                u26(Enum.SelectionBehavior.Stop)
            end,
            v7
        )
        v5 = React.useCallback(
            function()
                -- Line: 101
                -- upvalues: u41 (val), Constants (upval), UserInputService (upval), GetInputModeStore (upval)
                -- upvalues: Input (upval), anchorRef (ref), GuiService (upval)
                u41(Constants.NO_UNIVERSE_ID)

                local LastInputType = UserInputService:GetLastInputType()
                local v1 = GetInputModeStore().getLastInputType()
                local v2 = true

                if v1 ~= Input.Directional then
                    v2 = false

                    if v1 == Input.Pointer then
                        v2 = LastInputType == Enum.UserInputType.Keyboard
                    end
                end

                if v2 and anchorRef.current then
                    GuiService.SelectedCoreObject = anchorRef.current
                end
            end,
            {}
        )
        v7 = React.useCallback(
            function(a1) -- Line: 111; upvalues: u26 (val); types: a1: boolean
                if a1 then
                    u26(Enum.SelectionBehavior.Escape)
                    return
                end

                u26(Enum.SelectionBehavior.Stop)
            end,
            {}
        )
        local v9 = React.useMemo(
            function() -- Line: 119; upvalues: FFlagAddTraversalHistoryReactMenuButtons (upval), a1 (val), u35 (val)
                if FFlagAddTraversalHistoryReactMenuButtons and a1.isDarkOnDarkMode then
                    return u35.Color.Surface.Surface_0
                end

                return {Transparency = 0.33, Color3 = u35.Color.Stroke.Default.Color3}
            end,
            {}
        )
        local u82 = Utility:IsSmallTouchScreen()
        local v10 = {u82}
        local v11 = React.useMemo(
            function() -- Line: 132; upvalues: u82 (val)
                return {["padding-small"] = u82, ["padding-medium"] = not u82}
            end,
            v10
        )
        local v12 = {u45}
        local v13 = React.useCallback(
            function() -- Line: 139; upvalues: u45 (val), EnumReactPage (upval), u26 (val)
                u45.setCurrentReactPage(EnumReactPage.TraversalHistory)
                u26(Enum.SelectionBehavior.Stop)
            end,
            v12
        )
        v12 = React.useMemo(
            function() -- Line: 144; upvalues: default (upval)
                return #default:getUniverseHistory() > 0
            end,
            {}
        )

        if v12 then
            local createElement = React.createElement
            local v14 = {tag = "auto-xy row align-y-center size-0-full", selectionGroup = v4}
            v14.ref = if not FFlagAddTraversalHistoryReactMenuButtons then
                nil
            else
                if a1.anchorRef then nil else if a1.anchorParent then nil else anchorRef
            v12 = createElement(
                View,
                v14,
                {
                    DividerLeft = React.createElement(
                        View,
                        {
                            Size = UDim2.new(0, u35.Stroke.Thick, 1, 0),
                            backgroundStyle = v9,
                        }
                    ),
                    HistoryMenu = React.createElement(
                        HistoryMenu,
                        {
                            historyButtonTags = v11,
                            historyItems = v2,
                            onHistorySelected = v13,
                            onMenuItemSelected = v8,
                            onMenuToggled = v7,
                            closeMenuConn = v6,
                            menuSide = a1.menuSide,
                            ref = anchorRef,
                        }
                    ),
                },
                {
                    Dialog = React.createElement(
                        TraversalLeaveConfirmation,
                        {
                            source = "history_dropdown",
                            isDialogOpen = Constants.NO_UNIVERSE_ID < v3,
                            onCancel = v5,
                            onClose = v5,
                            universeId = v3,
                        }
                    ),
                }
            )
        end

        return v12
    end)
)