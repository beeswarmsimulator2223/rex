-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.BackgroundStyleContext
-- Decompile time: 1.36 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local u20 = React.createContext(nil)

function useBackgroundStyle() -- Line: 11; upvalues: React (val), u20 (val), useTokens (val)
    local v1 = React.useContext(u20)
    local v2 = useTokens()

    if v1 == nil then
        return v2.Color.Surface.Surface_0
    end

    return v1
end

return {useBackgroundStyle = useBackgroundStyle, Provider = u20.Provider}