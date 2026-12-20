-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ExternalNavigationHandler.ExternalNavigationHandler
-- Decompile time: 2.35 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local memo = React.memo
local useEffect = React.useEffect
local useRef = React.useRef
local usePrevious = RoactUtils.Hooks.usePrevious

function ExternalNavigationHandler(a1)
    -- Line: 24
    -- upvalues: useRef (val), useEffect (val), usePrevious (val)
    -- types: a1: table
    local function v1() -- Line: 25; upvalues: a1 (val)
        local screen = false

        if a1.requestId ~= a1.completedRequestId then
            screen = a1.screen
        end

        return screen
    end

    local u4 = useRef({})

    local function u5() -- Line: 31; upvalues: a1 (val), u4 (val)
        local screen = a1.screen
        local v1 = a1.navigationByScreen[screen]

        if not v1 then
            assert(u4.current, "Queue for ExternalNavigationHandler can't be nil")

            local v2 = u4.current[screen] or {}
            table.insert(v2, a1.params)

            u4.current[screen] = v2
        else
            v1(a1.params)
        end

        a1.completeExternalNavigation(a1.requestId)
    end

    local v2 = {a1.requestId, a1.completedRequestId, a1.screen}

    useEffect(
        function() -- Line: 49; upvalues: a1 (val), u5 (val)
            local screen = false

            if a1.requestId ~= a1.completedRequestId then
                screen = a1.screen
            end

            if screen then
                u5()
            end
        end,
        v2
    )

    local u15 = usePrevious(a1.navigationByScreen)
    local v3 = {a1.navigationByScreen}

    useEffect(
        function() -- Line: 57; upvalues: u4 (val), u15 (val), a1 (val)
            local v1, v2
            assert(u4.current, "Queue for ExternalNavigationHandler can't be nil")

            if u15 == nil then
                return
            end

            for k, v in pairs(u4.current) do
                assert(u15, "")

                v1 = u15[k]
                v2 = a1.navigationByScreen[k]

                if v1 ~= v2 and v2 then
                    for i, i2 in ipairs(v) do
                        v2(i2)
                    end

                    u4.current[k] = nil
                end
            end
        end,
        v3
    )

    return nil
end

return memo(ExternalNavigationHandler)