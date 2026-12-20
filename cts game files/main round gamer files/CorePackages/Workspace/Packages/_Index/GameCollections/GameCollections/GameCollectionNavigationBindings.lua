-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.GameCollectionNavigationBindings
-- Decompile time: 1.65 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local u19 = {}
u19[Enum.KeyCode.ButtonX] = FocusNavigationEventNameEnum.SeeAll
u19[Enum.KeyCode.ButtonA] = FocusNavigationEventNameEnum.HoldToPlay
local v1 = {}

local function useControllerBarFocusNavigationBindings(a1, a2)
    -- Line: 23
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), ReactFocusNavigation (val)
    -- upvalues: u19 (val)
    -- types: a1: function?, a2: function?
    return ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function()
                -- Line: 24
                -- upvalues: FocusNavigationEventNameEnum (upval), a1 (val), InputHandlers (upval), a2 (val)
                local v1 = {}
                local SeeAll = FocusNavigationEventNameEnum.SeeAll
                v1[SeeAll] = if not a1 then nil else {handler = InputHandlers.onRelease(a1)}
                local v2 = if not a2 then nil else {handler = a2}
                v1[FocusNavigationEventNameEnum.HoldToPlay] = v2

                return v1
            end,
            {a1, a2}
        ),
        (ReactFocusNavigation.useEventMap(u19))
    )
end

v1.useControllerBarFocusNavigationBindings = useControllerBarFocusNavigationBindings

function v1.OnSeeAllControllerBarNavigateWrapper(a1)
    -- Line: 45
    -- upvalues: useControllerBarFocusNavigationBindings (val), React (val)
    -- types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ref = useControllerBarFocusNavigationBindings(a1.onSeeAll),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        a1.children
    )
end

return v1