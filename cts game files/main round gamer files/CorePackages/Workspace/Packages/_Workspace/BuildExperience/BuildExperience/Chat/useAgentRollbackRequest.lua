-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useAgentRollbackRequest
-- Decompile time: 6.13 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.CreatorAgentChat)

local React = require(Parent.React)
require(script.Parent.chatTypes)

local GetAgentRollbackRequestStore = require(BuildExperience.Stores.GetAgentRollbackRequestStore)

return function(a1) -- Line: 36; upvalues: GetAgentRollbackRequestStore (val), React (val); types: a1: table
    local u3 = GetAgentRollbackRequestStore(false)
    local u7 = React.useRef({})
    local u11 = React.useRef(nil)
    local u16 = React.useCallback(
        function(a1) -- Line: 40; upvalues: u11 (val)
            local current = u11.current

            if current == nil then
                return false
            end

            u11.current = nil
            a1.stop()
            current.rejectStartup()

            return true
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v1 = {a1.session, a1.activeTurnHandleRef, a1.startRollbackTurn}
    local u24 = useCallback_2(
        function(a1_2, a2, a3) -- Line: 54; upvalues: a1 (val), u11 (val); types: a2: function, a3: function
            if a1.session ~= nil and a1.activeTurnHandleRef.current == nil then
                u11.current = {requestId = a1_2.id, rejectStartup = a3}
                a1.startRollbackTurn(
                    a1_2,
                    function() -- Line: 63; upvalues: u11 (upval), a1_2 (val), a2 (val)
                        local current = u11.current

                        if current ~= nil and current.requestId == a1_2.id then
                            u11.current = nil
                            a2()
                        end
                    end,
                    function() -- Line: 70; upvalues: u11 (upval), a1_2 (val), a3 (val)
                        local current = u11.current

                        if current ~= nil and current.requestId == a1_2.id then
                            u11.current = nil
                            a3()
                        end
                    end
                )

                return true
            end

            return false
        end,
        v1
    )
    local useLayoutEffect = React.useLayoutEffect
    local v2 = {a1.universeId, a1.placeId, a1.session, u24, u3}

    useLayoutEffect(
        function() -- Line: 84; upvalues: a1 (val), u3 (val), u7 (val), u24 (val)
            if a1.session ~= nil and a1.placeId ~= nil then
                u3.registerTurnStarter(
                    {universeId = a1.universeId, placeId = a1.placeId},
                    u7.current,
                    u24
                )
                return
            end

            u3.unregisterTurnStarter(u7.current)
        end,
        v2
    )

    v2 = {u3}
    React.useLayoutEffect(
        function() -- Line: 103; upvalues: u7 (val), u3 (val)
            local current = u7.current
            return function() -- Line: 105; upvalues: u3 (upval), current (val)
                u3.unregisterTurnStarter(current)
            end
        end,
        v2
    )

    local useEffect = React.useEffect
    v2 = {a1.activeTurnHandleRef, u16}

    useEffect(
        function() -- Line: 110; upvalues: a1 (val), u16 (val)
            return function() -- Line: 111; upvalues: a1 (upval), u16 (upval)
                local current = a1.activeTurnHandleRef.current

                if current ~= nil then
                    u16(current)
                end
            end
        end,
        v2
    )

    local useCallback_3 = React.useCallback
    v2 = {a1.placeId, u3}

    return {
        stopRequestBeforeReceipt = u16,
        cancelRequestBeforeTurnStarts = useCallback_3(
            function() -- Line: 119; upvalues: u11 (val), a1 (val), u3 (val)
                local v1 = false

                if u11.current == nil then
                    v1 = false

                    if a1.placeId ~= nil then
                        v1 = u3.cancelRequestForPlaceId(a1.placeId)
                    end
                end

                return v1
            end,
            v2
        ),
    }
end