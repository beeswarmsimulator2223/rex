-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.FilterPill
-- Decompile time: 5.91 ms

local GameFilters = script:FindFirstAncestor("GameFilters")
local Parent = GameFilters.Parent

require(Parent.DiscoveryTypes)

local Foundation = require(Parent.Foundation)
local IconPosition = Foundation.Enums.IconPosition
local ImpressionsTagUtility = require(Parent.Impressions).ImpressionsTagUtility
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local Chip = Foundation.Chip
local React = require(Parent.React)
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useTokens = Foundation.Hooks.useTokens
local FilterClickButtonName = require(GameFilters.Analytics.FilterClickButtonName)

require(GameFilters.Components.Menu.FilterMenuDropdown)

local OpenFilterMenuPeekView = require(GameFilters.OpenFilterMenuPeekView)
local shouldUsePeekView = require(GameFilters.Components.Menu.shouldUsePeekView)
local getOptionContextTag = require(GameFilters.Analytics.getOptionContextTag)
local FFlagLuaAppChartsFilterOptionTextTag = require(Parent.SharedFlags).FFlagLuaAppChartsFilterOptionTextTag

require(GameFilters.FilterCallbackTypes)

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: React (val), useDispatch (val), useTokens (val), ImpressionsTagUtility (val), shouldUsePeekView (val)
    -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (val), getOptionContextTag (val), OpenFilterMenuPeekView (val)
    -- upvalues: FilterClickButtonName (val), SetCentralOverlay (val), CentralOverlayType (val), Chip (val)
    -- upvalues: IconPosition (val)
    -- types: a1: table
    local v1, v2 = React.useState(false)
    local u9 = v2
    local u13 = React.useRef(nil)
    local u15 = useDispatch()
    local u17 = useTokens()
    local useMemo = React.useMemo
    local v3 = {a1.filter.selectedOptionId, a1.filter.inactiveOptionIds}
    local u27 = useMemo(
        function() -- Line: 48; upvalues: a1 (val)
            if a1.filter.inactiveOptionIds ~= nil and a1.filter.selectedOptionId ~= nil then
                return not a1.filter.inactiveOptionIds[a1.filter.selectedOptionId]
            end

            return false
        end,
        v3
    )
        or v1
    local useEffect = React.useEffect
    local v4 = {a1.onAbsoluteSizeChanged}

    useEffect(
        function() -- Line: 57; upvalues: u13 (val), a1 (val)
            local u13_2 = nil

            if u13.current then
                u13_2 = (u13.current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 61
                    -- upvalues: a1 (upval), u13 (upval)
                    a1.onAbsoluteSizeChanged(u13.current)
                end)
            end

            return function() -- Line: 66; upvalues: u13_2 (ref)
                if u13_2 then
                    u13_2:Disconnect()
                end
            end
        end,
        v4
    )

    local useEffect_2 = React.useEffect
    v4 = {a1.impressionsTag, a1.index}

    useEffect_2(
        function() -- Line: 73; upvalues: ImpressionsTagUtility (upval), u13 (val), a1 (val)
            ImpressionsTagUtility.AddTag(u13, a1.impressionsTag, a1.index)
            return function() -- Line: 76; upvalues: ImpressionsTagUtility (upval), u13 (upval), a1 (upval)
                ImpressionsTagUtility.RemoveTag(u13, a1.impressionsTag, a1.index)
            end
        end,
        v4
    )

    local useCallback = React.useCallback
    v4 = {a1.sendFilterClick, a1.filter.filterId}
    local u48 = useCallback(
        function(a1_2, a2, a3, a4, a5, a6)
            -- Line: 89
            -- upvalues: a1 (val)
            -- types: a1_2: string, a2: string, a3: string?, a4: string?, a5: string?, a6: boolean?
            a1.sendFilterClick(a1_2, a1.filter.filterId, a2, a3, a4, a5, a6)
        end,
        v4
    )
    local u50 = shouldUsePeekView()
    local u55 = React.useCallback(
        function() -- Line: 111; upvalues: u9 (ref)
            u9(false)
        end,
        {}
    )

    return (React.createElement(
        Chip,
        {
            icon = {name = "icons/actions/truncationExpand_small", position = IconPosition.Right},
            text = a1.filter.selectedOptionDisplayName,
            isChecked = u27,
            onActivated = React.useCallback(
                function()
                    -- Line: 115
                    -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (upval), getOptionContextTag (upval), a1 (val)
                    -- upvalues: u50 (val), u15 (val), OpenFilterMenuPeekView (upval), u55 (val), u48 (val)
                    -- upvalues: FilterClickButtonName (upval), u27 (val), u13 (val), u17 (val)
                    -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), u9 (ref)
                    local v1 = if not FFlagLuaAppChartsFilterOptionTextTag then
                        nil
                    else
                        getOptionContextTag(a1.filter, a1.filter.selectedOptionId)

                    if not u50 then
                        local v2 = {
                            openPosition = if not u13.current then
                                nil
                            else
                                Vector2.new(u13.current.AbsolutePosition.X, u13.current.AbsolutePosition.Y + u13.current.AbsoluteSize.Y + u17.Gap.Small),
                            filter = a1.filter,
                            onFilterApplied = a1.onFilterApplied,
                            onFilterMenuClosed = u55,
                            sendFilterClick = u48,
                        }
                        u15(SetCentralOverlay(CentralOverlayType.GameFilterMenuDropdown, v2))

                        local v3 = if not FFlagLuaAppChartsFilterOptionTextTag then nil else v1
                        u48(FilterClickButtonName.OpenDropdown, a1.filter.selectedOptionId, nil, v3, nil, u27)
                    else
                        u15(OpenFilterMenuPeekView(a1.filter, a1.onFilterApplied, u55, u48))

                        local v4 = if not FFlagLuaAppChartsFilterOptionTextTag then nil else v1
                        u48(FilterClickButtonName.OpenPeekView, a1.filter.selectedOptionId, nil, v4, nil, u27)
                    end

                    u9(true)
                end,
                {a1.filter, a1.onFilterApplied, u55, u48, u50, u27}
            ),
            ref = u13,
        }
    ))
end)