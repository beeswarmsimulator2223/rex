-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.hooks.utils.useBaseQuery
-- Decompile time: 5.33 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Promise = require(Parent.Promise)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local React = require(Parent.React)
local useContext = React.useContext
local useEffect = React.useEffect
local useReducer = React.useReducer
local useRef = React.useRef

require(Parent.GraphQL)
require(Parent_2.jsutils.typedDocumentNode)
require(script.Parent.Parent.Parent.types.types)

local QueryData = (require(script.Parent.Parent.Parent.data)).QueryData
local useDeepMemo = require(script.Parent.useDeepMemo).useDeepMemo

require(script.Parent.Parent.Parent.Parent.core)

local getApolloContext = require(script.Parent.Parent.Parent.context).getApolloContext
local useAfterFastRefresh = (require(script.Parent.useAfterFastRefresh)).useAfterFastRefresh
local u73 = {__value = "nil placeholder"}

function v1.useBaseQuery(a1, a2, a3)
    -- Line: 48
    -- upvalues: useContext (val), getApolloContext (val), useReducer (val), Boolean (val), Object (val), useRef (val)
    -- upvalues: QueryData (val), Promise (val), useDeepMemo (val), useAfterFastRefresh (val), useEffect (val)
    -- upvalues: u73 (val)
    -- types: a3: boolean?
    if a3 == nil then
        a3 = false
    end

    local v1 = useContext(getApolloContext())
    local v2, u12 = useReducer(
        function(a1) -- Line: 58; types: a1: number
            return a1 + 1
        end,
        0
    )
    local v3 = Boolean.toJSBoolean(a2) and Object.assign(
        {},
        a2,
        {query = a1}
    )
        or {query = a1}
    local u29 = useRef(nil)
    local u30 = nil
    local current = u29.current

    if not current then
        u29.current = QueryData.new({
            options = v3,
            context = v1,
            onNewData = function(a1) -- Line: 70; upvalues: Boolean (upval), u30 (ref), Promise (upval), u29 (val), u12 (val)
                if not Boolean.toJSBoolean(u30:ssrInitiated()) then
                    (Promise.delay(0)):andThen(function() -- Line: 78; upvalues: u29 (upval), u12 (upval)
                        if u29.current ~= nil and u29.current.isMounted then
                            return u12(nil)
                        end
                    end)
                    return
                end

                u12(nil)
            end,
        })
        current = u29.current
    end

    u30 = current
    u30:setOptions(v3)

    u30.context = v1
    local v4 = {
        options = Object.assign(
            {},
            v3,
            {onError = Object.None, onCompleted = Object.None}
        ),
        context = v1,
        tick = v2,
    }
    local v5 = useDeepMemo(
        function() -- Line: 114; upvalues: a3 (ref), u30 (ref)
            if a3 then
                return u30:executeLazy()
            end

            return u30:execute()
        end,
        v4
    )
    local v6 = if not a3 then v5 else v5[2]

    if _G.__DEV__ then
        useAfterFastRefresh(u12)
    end

    useEffect(
        function() -- Line: 131; upvalues: u30 (ref), u29 (val)
            return function() -- Line: 132; upvalues: u30 (upval), u29 (upval)
                u30:cleanup()

                u29.current = nil
            end
        end,
        {}
    )

    useEffect(
        function() -- Line: 140; upvalues: u30 (ref), a3 (ref)
            return u30:afterExecute({lazy = a3})
        end,
        {
            not (v6.loading == nil) and v6.loading or u73,
            not (v6.networkStatus == nil) and v6.networkStatus or u73,
            not (v6.error == nil) and v6.error or u73,
            not (v6.data == nil) and v6.data or u73,
        }
    )

    return v5
end

return v1