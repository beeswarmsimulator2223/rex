-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiInteractableTileWrapper
-- Decompile time: 6.63 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local AppBlox = require(Parent.AppBlox)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SduiTileOverflowMenu = require(SduiSharedContent.Components.SduiTileOverflowMenu)
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local useSignalState = SignalsReact.useSignalState
local useUidRefString = SduiCoreSystem.useUidRefString

local function InteractableTileWrapperMenu(a1)
    -- Line: 60
    -- upvalues: useSignalState (val), React (val), SduiTileOverflowMenu (val)
    -- types: a1: table
    return React.createElement(
        SduiTileOverflowMenu,
        {
            debugName = "SduiInteractableTileWrapper.OverflowMenu",
            zIndex = 5,
            componentConfig = a1.componentConfig,
            isHovered = useSignalState(a1.getIsHovered),
            isSelected = useSignalState(a1.getIsSelected),
            menuKey = a1.menuKey,
            parentRef = a1.parentRef,
            sduiContext = a1.sduiContext,
        }
    )
end

local function useTileMenu(a1)
    -- Line: 78
    -- upvalues: useUidRefString (val), React (val), Signals (val), getOverflowMenuSignalStore (val)
    local u7 = ("sdui-interactable-tile-wrapper-%*"):format((useUidRefString()).current)
    local u11 = React.useRef(nil)
    local u16 = React.useMemo(
        function() -- Line: 83; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(false)
            local v3, v4 = Signals.createSignal(false)

            return {getIsHovered = v1, setIsHovered = v2, getIsSelected = v3, setIsSelected = v4}
        end,
        {}
    )
    local triggerFeedback = a1.dependencies.triggerFeedback
    local appPage = a1.appPage

    return React.useMemo(
        function()
            -- Line: 97
            -- upvalues: u7 (val), u11 (val), u16 (val), getOverflowMenuSignalStore (upval), triggerFeedback (val)
            -- upvalues: appPage (val)
            return {
                menuKey = u7,
                tileRef = u11,
                getIsHovered = u16.getIsHovered,
                getIsSelected = u16.getIsSelected,
                tileHandlers = {
                    setGuiObject = function(a1) -- Line: 104; upvalues: u11 (upval); types: a1: userdata?
                        u11.current = a1
                    end,
                    onMouseEnter = function() -- Line: 108; upvalues: u16 (upval)
                        u16.setIsHovered(true)
                    end,
                    onMouseLeave = function() -- Line: 111; upvalues: u16 (upval)
                        u16.setIsHovered(false)
                    end,
                    onSelectionGained = function() -- Line: 114; upvalues: u16 (upval)
                        u16.setIsSelected(true)
                    end,
                    onSelectionLost = function() -- Line: 117; upvalues: u16 (upval)
                        u16.setIsSelected(false)
                    end,
                    onTouchLongPress = function()
                        -- Line: 120
                        -- upvalues: getOverflowMenuSignalStore (upval), triggerFeedback (upval), u7 (upval)
                        -- upvalues: appPage (upval)
                        local v1 = getOverflowMenuSignalStore()

                        if triggerFeedback and not v1.getIsMenuOpen(u7) then
                            triggerFeedback("TileLongPress", "Press", appPage or "Unknown")
                        end

                        v1.openMenu(u7)
                    end,
                },
            }
        end,
        {u7, u16, triggerFeedback, appPage}
    )
end

return React.memo(function(a1)
    -- Line: 134
    -- upvalues: useTileMenu (val), React (val), InteractableTileWrapperMenu (val), Cryo (val)
    -- types: a1: table
    local u3 = useTileMenu(a1.sduiContext)
    local overflowMenuComponent = a1.overflowMenuComponent
    local sduiContext = a1.sduiContext
    local v1 = {overflowMenuComponent, sduiContext, u3}
    local v2 = React.useMemo(
        function()
            -- Line: 139
            -- upvalues: overflowMenuComponent (val), React (upval), InteractableTileWrapperMenu (upval)
            -- upvalues: sduiContext (val), u3 (val)
            if overflowMenuComponent then
                return (React.createElement(
                    InteractableTileWrapperMenu,
                    {
                        sduiContext = sduiContext,
                        componentConfig = overflowMenuComponent,
                        menuKey = u3.menuKey,
                        parentRef = u3.tileRef,
                        getIsHovered = u3.getIsHovered,
                        getIsSelected = u3.getIsSelected,
                    }
                ))
            end

            return nil
        end,
        v1
    )
    local tileComponent = a1.tileComponent

    if not tileComponent then
        return nil
    end

    v1 = {
        size = a1.size,
        layoutOrder = a1.layoutOrder,
        selectionOrder = a1.selectionOrder,
    }

    if v2 then
        v1 = Cryo.Dictionary.join(
            v1,
            u3.tileHandlers,
            {thumbnailOverflowMenuComponent = v2}
        )
    end

    return React.cloneElement(
        tileComponent,
        {parentAnalyticsContext = a1.analyticsContext, extraLocalProps = v1}
    )
end)