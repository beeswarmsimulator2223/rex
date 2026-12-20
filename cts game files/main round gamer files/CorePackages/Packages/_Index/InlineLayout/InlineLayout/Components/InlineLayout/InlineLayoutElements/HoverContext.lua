-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout.InlineLayoutElements.HoverContext
-- Decompile time: 2.42 ms

local Parent_2 = (script:FindFirstAncestor("Components")).Parent.Parent
local React = require(Parent_2.React)

local function v1() -- Line: 39
    warn("Wrap the component using HoverContext with a HoverContext.Provider element")
end

local u13 = React.createContext({registerOnHoverCallback = v1, onHover = v1})

function useHoverContext(a1) -- Line: 54; upvalues: React (val), u13 (val)
    local u4 = React.useContext(u13)
    local v1, u9 = React.useState(false)

    React.useEffect(
        function() -- Line: 58; upvalues: u4 (val), a1 (val), u9 (val)
            u4.registerOnHoverCallback(a1, u9)
        end,
        {}
    )

    local v2 = {a1}

    return v1,
        (React.useCallback(
            function(a1_2) -- Line: 62; upvalues: u4 (val), a1 (val); types: a1_2: boolean
                u4.onHover(a1, a1_2)
            end,
            v2
        ))
end

function Provider(a1) -- Line: 69; upvalues: React (val), u13 (val); types: a1: table
    local u4 = React.useRef({})
    return React.createElement(
        u13.Provider,
        {
            value = {
                onHover = React.useCallback(
                    function(a1, a2) -- Line: 71; upvalues: u4 (val)
                        if not u4.current[a1] then
                            return
                        end

                        for i, j in u4.current[a1] do
                            j(a2)
                        end
                    end,
                    {}
                ),
                registerOnHoverCallback = React.useCallback(
                    function(a1, a2) -- Line: 80; upvalues: u4 (val)
                        local v1 = u4.current[a1]

                        if v1 then
                            table.insert(v1, a2)
                            return
                        end

                        u4.current[a1] = {a2}
                    end,
                    {}
                ),
            },
        },
        a1.children
    )
end

return {useHoverContext = useHoverContext, Provider = Provider}