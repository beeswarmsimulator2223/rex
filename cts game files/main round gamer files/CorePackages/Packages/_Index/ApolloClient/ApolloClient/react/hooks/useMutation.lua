-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.hooks.useMutation
-- Decompile time: 3.13 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Object = (require(Parent.LuauPolyfill)).Object

require(script.Parent.Parent.Parent.core)

local React = require(Parent.React)
local useContext = React.useContext
local useState = React.useState
local useRef = React.useRef
local useEffect = React.useEffect

require(Parent.GraphQL)
require(Parent_2.jsutils.typedDocumentNode)
require(script.Parent.Parent.types.types)

local MutationData = (require(script.Parent.Parent.data)).MutationData
local getApolloContext = (require(script.Parent.Parent.context)).getApolloContext

function v1.useMutation(a1, a2)
    -- Line: 40
    -- upvalues: useContext (val), getApolloContext (val), useState (val), Object (val), useRef (val)
    -- upvalues: MutationData (val), useEffect (val)
    local u5 = useContext(getApolloContext())
    local u8, u9 = useState({called = false, loading = false})
    local u16 = if not a2 then {mutation = a1} else Object.assign(
        {},
        a2,
        {mutation = a1}
    )
    local u19 = useRef(nil)
    local u26 = (function()
        -- Line: 52
        -- upvalues: u19 (val), MutationData (upval), u16 (val), u5 (val), u8 (val), u9 (val)
        if not u19.current then
            u19.current = MutationData.new({
                options = u16,
                context = u5,
                result = u8,
                setResult = function(a1, a2) -- Line: 58; upvalues: u9 (upval)
                    u9(a2)
                    return nil
                end,
            })
        end

        return u19.current
    end)()

    u26:setOptions(u16)

    u26.context = u5
    useEffect(function() -- Line: 72; upvalues: u26 (val)
        return u26:afterExecute()
    end)

    return u26:execute(u8)
end

return v1