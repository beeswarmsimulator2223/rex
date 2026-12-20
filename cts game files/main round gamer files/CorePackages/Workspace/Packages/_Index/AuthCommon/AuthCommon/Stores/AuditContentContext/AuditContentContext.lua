-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Stores.AuditContentContext.AuditContentContext
-- Decompile time: 7.23 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local GetFFlagEnableAuditSystem = require(AuthCommon.Flags.GetFFlagEnableAuditSystem)
local useState = React.useState
local useMemo = React.useMemo
local useContext = React.useContext
local useCallback = React.useCallback
local useEffect = React.useEffect
local u29 = React.createContext({
    capturedAuditContent = {},
    additionalAuditContent = {},
    setCapturedAuditContentItem = function() -- Line: 49
    end,
    removeCapturedAuditContentItem = function() -- Line: 50
    end,
    setAdditionalAuditContentItem = function() -- Line: 51
    end,
    removeAdditionalAuditContentItem = function() -- Line: 52
    end,
})

return {
    Context = u29,
    Provider = function(a1)
        -- Line: 58
        -- upvalues: useState (val), useCallback (val), Cryo (val), useMemo (val), React (val), u29 (val)
        -- types: a1: table
        local u3, u4 = useState({})
        local u7, u8 = useState({})
        local v1 = {u4}
        local u13 = useCallback(
            function(a1, a2) -- Line: 62; upvalues: u4 (val), Cryo (upval); types: a1: string, a2: table
                u4(function(a1_2) -- Line: 63; upvalues: Cryo (upval), a1 (val), a2 (val)
                    return (Cryo.Dictionary.join(
                        a1_2,
                        {[a1] = a2}
                    ))
                end)
            end,
            v1
        )
        local v2 = {u4}
        local u18 = useCallback(
            function(a1) -- Line: 71; upvalues: u4 (val), Cryo (upval); types: a1: string
                u4(function(a1_2) -- Line: 72; upvalues: Cryo (upval), a1 (val)
                    local join = Cryo.Dictionary.join
                    local v1 = {}
                    v1[a1] = Cryo.None

                    return (join(a1_2, v1))
                end)
            end,
            v2
        )
        local v3 = {u8}
        local u23 = useCallback(
            function(a1, a2) -- Line: 80; upvalues: u8 (val), Cryo (upval); types: a1: string, a2: string
                u8(function(a1_2) -- Line: 81; upvalues: Cryo (upval), a1 (val), a2 (val)
                    return Cryo.Dictionary.join(
                        a1_2,
                        {[a1] = a2}
                    )
                end)
            end,
            v3
        )
        local v4 = {u8}
        local u28 = useCallback(
            function(a1) -- Line: 88; upvalues: u8 (val), Cryo (upval); types: a1: string
                u8(function(a1_2) -- Line: 89; upvalues: Cryo (upval), a1 (val)
                    local join = Cryo.Dictionary.join
                    local v1 = {}
                    v1[a1] = Cryo.None

                    return join(a1_2, v1)
                end)
            end,
            v4
        )

        return React.createElement(
            u29.Provider,
            {
                value = useMemo(
                    function() -- Line: 96; upvalues: u3 (val), u7 (val), u13 (val), u18 (val), u23 (val), u28 (val)
                        return {
                            capturedAuditContent = u3,
                            additionalAuditContent = u7,
                            setCapturedAuditContentItem = u13,
                            removeCapturedAuditContentItem = u18,
                            setAdditionalAuditContentItem = u23,
                            removeAdditionalAuditContentItem = u28,
                        }
                    end,
                    {u3, u7}
                ),
            },
            a1.children
        )
    end,
    useCapturedAuditContent = function(a1, a2)
        -- Line: 119
        -- upvalues: useContext (val), u29 (val), useEffect (val), GetFFlagEnableAuditSystem (val)
        -- types: a1: string?, a2: table?
        local u4 = useContext(u29)
        local v1 = {a1, a2}

        useEffect(
            function() -- Line: 123; upvalues: GetFFlagEnableAuditSystem (upval), a1 (val), a2 (val), u4 (val)
                if not GetFFlagEnableAuditSystem() then
                    return
                end

                if a1 and a2 then
                    u4.setCapturedAuditContentItem(a1, a2)
                end
            end,
            v1
        )

        v1 = {a1}
        useEffect(
            function() -- Line: 136; upvalues: GetFFlagEnableAuditSystem (upval), a1 (val), u4 (val)
                return function() -- Line: 137; upvalues: GetFFlagEnableAuditSystem (upval), a1 (upval), u4 (upval)
                    if not GetFFlagEnableAuditSystem() then
                        return
                    end

                    if a1 then
                        u4.removeCapturedAuditContentItem(a1)
                    end
                end
            end,
            v1
        )
    end,
    useAdditionalAuditContent = function(a1, a2)
        -- Line: 156
        -- upvalues: useContext (val), u29 (val), useEffect (val), GetFFlagEnableAuditSystem (val)
        -- types: a1: string?, a2: string?
        local u4 = useContext(u29)
        local v1 = {a1, a2}

        useEffect(
            function() -- Line: 160; upvalues: GetFFlagEnableAuditSystem (upval), a1 (val), a2 (val), u4 (val)
                if not GetFFlagEnableAuditSystem() then
                    return
                end

                if a1 and a2 then
                    u4.setAdditionalAuditContentItem(a1, a2)
                end
            end,
            v1
        )

        v1 = {a1}
        useEffect(
            function() -- Line: 173; upvalues: GetFFlagEnableAuditSystem (upval), a1 (val), u4 (val)
                return function() -- Line: 174; upvalues: GetFFlagEnableAuditSystem (upval), a1 (upval), u4 (upval)
                    if not GetFFlagEnableAuditSystem() then
                        return
                    end

                    if a1 then
                        u4.removeAdditionalAuditContentItem(a1)
                    end
                end
            end,
            v1
        )
    end,
    useAuditContentContext = function() -- Line: 189; upvalues: useContext (val), u29 (val)
        local v1 = useContext(u29)
        return {
            capturedAuditContent = v1.capturedAuditContent,
            additionalAuditContent = v1.additionalAuditContent,
            setCapturedAuditContentItem = v1.setCapturedAuditContentItem,
            removeCapturedAuditContentItem = v1.removeCapturedAuditContentItem,
            setAdditionalAuditContentItem = v1.setAdditionalAuditContentItem,
            removeAdditionalAuditContentItem = v1.removeAdditionalAuditContentItem,
        }
    end,
}