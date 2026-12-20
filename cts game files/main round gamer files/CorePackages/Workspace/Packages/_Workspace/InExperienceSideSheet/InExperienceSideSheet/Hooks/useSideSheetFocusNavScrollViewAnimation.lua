-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Hooks.useSideSheetFocusNavScrollViewAnimation
-- Decompile time: 3.49 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local React = require(Parent.React)
local TweenDuration = (require(InExperienceSideSheet.Common.Constants)).TweenDuration
local GetDrawerVisibleStore = require(Parent.Drawer).Stores.GetDrawerVisibleStore
local AnimateScrollViewToSelectionHelper = (require(Parent.AppBlox)).AnimateScrollViewToSelectionHelper

return function()
    -- Line: 13
    -- upvalues: React (val), GetDrawerVisibleStore (val), AnimateScrollViewToSelectionHelper (val), TweenDuration (val)
    local u3 = React.useRef({})
    local u7 = React.useRef(nil)
    local u11 = React.useRef(nil)
    local getDrawerAnimating = GetDrawerVisibleStore(false).getDrawerAnimating
    local u20 = React.useCallback(
        function() -- Line: 19; upvalues: u3 (val), u7 (val)
            if u3.current then
                for i, j in u3.current do
                    j:Disconnect()
                end

                u3.current = {}
            end

            if u7.current then
                u7.current:Cancel()

                u7.current = nil
            end
        end,
        {}
    )
    local v1 = {u3, u20, getDrawerAnimating}
    local v2 = React.useCallback(
        function(a1)
            -- Line: 32
            -- upvalues: u11 (val), u20 (val), u3 (val), u7 (val), AnimateScrollViewToSelectionHelper (upval)
            -- upvalues: TweenDuration (upval), getDrawerAnimating (val)
            -- types: a1: userdata?
            if u11.current == a1 then
                return
            end

            if not a1 then
                u11.current = nil
                u20()

                return
            end

            u20()

            u11.current = a1
            local v1, v2 = AnimateScrollViewToSelectionHelper(a1, TweenDuration, getDrawerAnimating)
            u3.current = v1
            u7.current = v2
        end,
        v1
    )
    local v3 = {u20}

    React.useEffect(
        function() -- Line: 52; upvalues: u20 (val)
            return u20
        end,
        v3
    )

    return v2
end