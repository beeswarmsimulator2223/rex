-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.useWearTimePopoverFocusNavigationBindings
-- Decompile time: 6.31 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local PopoverFocusRestorationContext = require(script.Parent.PopoverFocusRestorationContext)
local FFlagAXTimedOptionsPopoverSkipFocusOnCursor = AvatarExperienceFlags.FFlagAXTimedOptionsPopoverSkipFocusOnCursor
local useFocusNavigableSurfaceRegistryConnection = FocusNavigationUtils.useFocusNavigableSurfaceRegistryConnection
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local getFirstFocusableDescendant = FocusNavigationUtils.getFirstFocusableDescendant
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local u37 = {}
u37[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack

return function(a1, a2, a3)
    -- Line: 26
    -- upvalues: React (val), PopoverFocusRestorationContext (val), useFocusNavigableSurfaceRegistryConnection (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FFlagAXTimedOptionsPopoverSkipFocusOnCursor (val)
    -- upvalues: useLastInputMode (val), getFirstFocusableDescendant (val), GuiService (val), ReactFocusNavigation (val)
    -- upvalues: u37 (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- types: a1: function, a2: boolean, a3: table?
    local u6 = React.useRef(nil)
    local u10, u11 = React.useState(false)
    local u15 = React.useContext(PopoverFocusRestorationContext)
    local v1 = {a2}

    React.useEffect(
        function() -- Line: 35; upvalues: u11 (val), a2 (val)
            u11(a2)
        end,
        v1
    )

    useFocusNavigableSurfaceRegistryConnection(u6 and u6.current, FocusNavigableSurfaceIdentifierEnum.PopUp, u10)

    local u35 = if not FFlagAXTimedOptionsPopoverSkipFocusOnCursor then nil else useLastInputMode()
    local u39 = React.useRef(false)
    local v2 = {u10, u15, a3, u35}

    React.useEffect(
        function()
            -- Line: 56
            -- upvalues: FFlagAXTimedOptionsPopoverSkipFocusOnCursor (upval), u35 (val), u10 (val), u39 (val), u6 (val)
            -- upvalues: getFirstFocusableDescendant (upval), GuiService (upval), u15 (val), a3 (val)
            local v1 = not FFlagAXTimedOptionsPopoverSkipFocusOnCursor or u35 == "Focus"

            if not u10 or u39.current then
                if not u10 and u39.current and u15 and v1 then
                    local current_2 = a3 and a3.current

                    if current_2 and current_2:IsDescendantOf(game) then
                        GuiService.SelectedCoreObject = current_2
                    end
                end
            elseif v1 then
                local current = u6.current

                if current and current:IsDescendantOf(game) then
                    local v2 = getFirstFocusableDescendant(current)

                    if v2 then
                        GuiService.SelectedCoreObject = v2
                    end
                end
            end

            u39.current = u10
        end,
        v2
    )

    return ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function() -- Line: 83; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), a1 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1_2) -- Line: 86; upvalues: a1 (upval)
                        a1_2.cancelled = true
                        a1()
                    end),
                }

                return v1
            end,
            {a1}
        ),
        (ReactFocusNavigation.useEventMap(u37, u6))
    )
end