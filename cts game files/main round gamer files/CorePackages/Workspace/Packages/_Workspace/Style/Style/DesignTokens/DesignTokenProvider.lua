-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.DesignTokens.DesignTokenProvider
-- Decompile time: 3.22 ms

local Parent = script:FindFirstAncestor("Style").Parent
local ArgCheck = require(Parent.ArgCheck)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)

require(Parent.RobloxAppEnums)

local useUiModeInfo = RobloxAppHooks.useUiModeInfo
local Context = require(Parent.UIBlox).Style.Context
local DesignTokenContext = require(script.Parent.DesignTokenContext)

return function(a1)
    -- Line: 27
    -- upvalues: React (val), Context (val), useUiModeInfo (val), Cryo (val), ArgCheck (val), DesignTokenContext (val)
    -- types: a1: table
    local v1 = React.useContext(Context)
    local v2 = useUiModeInfo()
    local u8 = a1.uiModeInfo or v2
    local tokenMappers = a1.tokenMappers
    local v3 = Cryo.Dictionary.keys(tokenMappers)
    local Tokens = v1.style.Tokens

    ArgCheck.assert(Tokens, "Design Tokens not found, ensure AppStyleProvider has been configured correctly.")

    if not Tokens.LuaApps then
        Tokens = Cryo.Dictionary.join(
            Tokens,
            {LuaApps = {}}
        )
    end

    Tokens = Cryo.List.foldLeft(
        v3,
        function(a1, a2) -- Line: 42; upvalues: tokenMappers (val), u8 (ref), Tokens (ref), Cryo (upval)
            local v1 = table.clone(a1.LuaApps)
            v1[a2] = (tokenMappers[a2](u8, Tokens))

            return Cryo.Dictionary.join(
                a1,
                {LuaApps = v1}
            )
        end,
        Tokens
    )

    return (React.createElement(
        DesignTokenContext.Provider,
        {value = Tokens},
        a1.children
    ))
end