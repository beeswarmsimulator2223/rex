-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Hooks.useEntityConnectionsPagination
-- Decompile time: 6.62 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local Cryo = require(Parent.Cryo)
local NetworkingSocialProof = require(SocialProof.Networking.NetworkingSocialProof)
local Constants = require(SocialProof.Common.Constants)

require(SocialProof.Common.Enums)

return function(a1)
    -- Line: 27
    -- upvalues: useDispatch (val), useState (val), useRef (val), useSelector (val), Constants (val), getDeepValue (val)
    -- upvalues: useEffect (val), Cryo (val), useCallback (val), NetworkingSocialProof (val)
    -- types: a1: table
    local u2 = useDispatch()
    local entityId = a1.entityId
    local entityType = a1.entityType
    local connectionType = a1.connectionType
    local u8, u9 = useState(false)
    local u12, u13 = useState(true)
    local v1, u17 = useState(nil)
    local u20, u21 = useState("")
    local u24, u25 = useState({})
    local u28 = useRef(true)
    local v2, u32 = useState(0)
    local u35 = useSelector(function(a1)
        -- Line: 42
        -- upvalues: Constants (upval), connectionType (val), entityType (val), entityId (val), getDeepValue (upval)
        local ConnectionsByEntityId = a1[Constants.RODUX_KEY].ConnectionsByEntityId or {}
        local v1 = string.format("%s.%s.%s", connectionType, entityType, entityId)

        return getDeepValue(ConnectionsByEntityId, v1) or {}
    end)
    local v3 = {u35.userIds, u35.totalConnections}

    useEffect(
        function()
            -- Line: 48
            -- upvalues: u35 (val), u24 (val), u32 (val), u13 (val), u21 (val), u25 (val), Cryo (upval)
            if not u35.userIds then
                return
            end

            local userIds = u35.userIds
            local v1 = #u24 + #userIds
            local v2 = u35.totalConnections or 0

            u32(v2)
            u13(v1 < v2)
            u21((tostring(v1)))

            u25(function(a1) -- Line: 65; upvalues: Cryo (upval), userIds (val)
                return Cryo.List.join(a1, userIds)
            end)
        end,
        v3
    )

    v3 = {u20, u8, u12, entityId, entityType, connectionType, u2}
    local u52 = useCallback(
        function()
            -- Line: 70
            -- upvalues: u8 (val), u12 (val), u9 (val), u17 (val), entityId (val), entityType (val)
            -- upvalues: connectionType (val), u20 (val), u2 (val), NetworkingSocialProof (upval), u28 (val)
            if not u8 and u12 then
                u9(true)
                u17(nil)

                ;((u2(
                    (NetworkingSocialProof.GetConnectionsByEntityId.API({
                        entityId = entityId,
                        entityType = entityType,
                        connectionType = connectionType,
                        cursor = u20,
                    }))
                )):andThen(function() -- Line: 86; upvalues: u28 (upval), u9 (upval)
                    if u28.current then
                        u9(false)
                    end
                end)):catch(function(a1) -- Line: 91; upvalues: u28 (upval), u9 (upval), u17 (upval)
                    if u28.current then
                        u9(false)
                        u17(a1)
                    end
                end)
            end
        end,
        v3
    )
    local v4 = useCallback(
        function() -- Line: 99; upvalues: u25 (val), u13 (val), u9 (val), u17 (val)
            u25({})
            u13(true)
            u9(false)
            u17(nil)
        end,
        {}
    )
    local v5 = {entityId, entityType, connectionType, u35.userIds}

    useEffect(
        function()
            -- Line: 107
            -- upvalues: entityId (val), entityType (val), connectionType (val), u35 (val), u52 (val)
            if entityId and entityType and connectionType and not u35.userIds then
                u52()
            end
        end,
        v5
    )

    return {
        userIds = u24,
        isLoading = u8,
        hasMore = u12,
        error = v1,
        fetchPage = u52,
        reset = v4,
        totalConnections = v2,
    }
end