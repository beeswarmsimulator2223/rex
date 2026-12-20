-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.Hooks.useResponsiveImpl
-- Decompile time: 14.16 ms

local Parent = (script:FindFirstAncestor("Responsive")).Parent
local React = require(Parent.React)
local Responsive = require(script.Parent.Parent.Responsive)
local ContainerRef = require(script.Parent.Parent.Context.ContainerRef)
local u27 = game:DefineFastFlag("LuaAppResponsiveFixHookDeps", false)

function id(a1) -- Line: 9
    return a1
end

function useResponsiveImpl(a1, a2, a3)
    -- Line: 17
    -- upvalues: React (val), ContainerRef (val), Responsive (val), u27 (val)
    -- types: a3: string?
    local _id = if typeof(a1) ~= "function" then id else a1
    local u11 = React.useContext(ContainerRef)
    local v1, u20 = React.useState(_id(Responsive.DefaultKey))
    local u24 = React.useRef("")
    local u30 = React.useRef({Key = Responsive.DefaultKey})
    local u36 = nil

    if typeof(a1) == "table" then
        u36 = {}

        for i, j in a1 do
            u36[j] = true
        end
    end

    React.useEffect(
        function()
            -- Line: 34
            -- upvalues: u11 (val), Responsive (upval), a2 (val), a3 (val), u36 (ref), u24 (val), u30 (val), u20 (val)
            -- upvalues: _id (val)
            if u11 and u11.current then
                local u8 = Responsive.bindContainer(u11.current, a2)
                local u12 = u8:connect(function()
                    -- Line: 37
                    -- upvalues: u8 (val), a3 (upval), u36 (upval), u24 (upval), u30 (upval), u20 (upval), _id (upval)
                    local v1 = u8:currentKey(a3)

                    if not u36 then
                        u30.current = u8:currentRule(a3)
                        u20(_id(v1))
                    elseif u36[v1] or u24.current and u36[u24.current] then
                        u30.current = u8:currentRule(a3)
                        u20(v1)
                    end

                    u24.current = v1
                end)
                u30.current = u8:currentRule(a3)
                local v1 = u8:currentKey(a3)

                u20(_id(v1))

                u24.current = v1

                return function() -- Line: 56; upvalues: u12 (val), u8 (val)
                    u12:disconnect()
                    u8:destroy()
                end
            end

            return function() -- Line: 61
            end
        end,
        {
            u11,
            u11 and u11.current or false,
            if not u27 then nil else a2,
            if not u27 then nil else a3,
        }
    )

    return v1, u30.current
end

return useResponsiveImpl