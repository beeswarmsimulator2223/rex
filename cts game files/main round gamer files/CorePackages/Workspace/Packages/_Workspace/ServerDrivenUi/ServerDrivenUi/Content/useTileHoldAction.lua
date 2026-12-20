-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.useTileHoldAction
-- Decompile time: 13.00 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)

require(Parent.FocusNavigationUtils)

return function(a1, a2, a3) -- Line: 44; upvalues: React (val); types: a1: table?, a2: function?, a3: function?
    local v1, u7 = React.useState(nil)
    local u11 = React.useRef(false)
    local u13 = a1 ~= nil
    local v2 = {a2, u13}
    local v3 = React.useCallback(
        function(a1) -- Line: 53; upvalues: a2 (val), u13 (val), u7 (val); types: a1: userdata?
            if a2 then
                a2(a1)
            end

            if u13 then
                u7(a1)
            end
        end,
        v2
    )
    local v4 = {a3}
    local v5 = React.useCallback(
        function() -- Line: 66; upvalues: u11 (val), a3 (val)
            if u11.current then
                return
            end

            if a3 then
                a3()
            end
        end,
        v4
    )
    local onHoldCompleted = if not a1 then nil else a1.onHoldCompleted
    local v6 = {onHoldCompleted}
    v4 = React.useCallback(
        function(a1) -- Line: 76; upvalues: onHoldCompleted (val); types: a1: userdata
            if onHoldCompleted then
                onHoldCompleted(nil, a1)
            end
        end,
        v6
    )
    local v7 = React.useCallback(
        function(a1) -- Line: 82; upvalues: u11 (val); types: a1: boolean
            u11.current = a1
        end,
        {}
    )

    return {
        tileRef = v3,
        onActivated = v5,
        holdDetectorProps = if not a1 or not v1 then
            nil
        else
            {
                guiObject = v1,
                onHoldDetected = v4,
                setDisabledForHold = v7,
                keyCode = a1.keyCode,
                focusNavigationEventName = a1.focusNavigationEventName,
            },
    }
end