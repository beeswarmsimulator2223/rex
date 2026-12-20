-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.FocusNavigation.SduiFocusNavActions
-- Decompile time: 2.12 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

require(Parent.SduiCoreSystem)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: React (val), GuiService (val), ReactFocusNavigation (val)
    -- types: a1: table
    local keys = a1.focusNavActions.keys
    local events = a1.focusNavActions.events
    local useMemo = React.useMemo
    local v1 = {a1.guiObject}
    local u10 = useMemo(
        function() -- Line: 24; upvalues: a1 (val), GuiService (upval)
            if a1.guiObject then
                return a1.guiObject
            end

            return GuiService.SelectedCoreObject
        end,
        v1
    )
    local u19 = ReactFocusNavigation.useEventHandlerMap(events, (ReactFocusNavigation.useEventMap(keys)))
    local v2 = {u19, u10}

    React.useEffect(
        function() -- Line: 35; upvalues: u19 (val), u10 (val)
            if u19 then
                u19(u10)
            end

            return function() -- Line: 39; upvalues: u19 (upval)
                u19(nil)
            end
        end,
        v2
    )

    return nil
end)