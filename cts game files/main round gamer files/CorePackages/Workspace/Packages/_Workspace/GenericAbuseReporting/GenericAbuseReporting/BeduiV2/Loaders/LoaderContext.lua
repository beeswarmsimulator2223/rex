-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Loaders.LoaderContext
-- Decompile time: 1.70 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)
local u11 = React.createContext(nil)

return {
    LoaderContext = u11,
    LoaderProvider = function(a1) -- Line: 44; upvalues: React (val), u11 (val); types: a1: table
        local u4 = React.useRef({})
        local v1 = React.useRef(a1.loaders)
        v1.current = a1.loaders
        local useEffect = React.useEffect
        local v2 = {a1.open}

        useEffect(
            function() -- Line: 49; upvalues: a1 (val), u4 (val)
                if not a1.open then
                    u4.current = {}
                end
            end,
            v2
        )

        return React.createElement(
            u11.Provider,
            {value = (React.useRef({registryRef = v1, cacheRef = u4})).current},
            a1.children
        )
    end,
    useLoaderContext = function() -- Line: 64; upvalues: React (val), u11 (val)
        local v1 = React.useContext(u11)

        if not v1 then
            error("useLoaderContext must be used within a <LoaderProvider>")
        end

        return v1
    end,
}