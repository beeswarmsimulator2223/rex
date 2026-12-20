-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.SceneAnalysisContext
-- Decompile time: 1.68 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local React = require(ReactSceneUnderstanding.Parent.React)

require(ReactSceneUnderstanding.Parent.SceneUnderstanding)

local useState = React.useState
local u16 = React.createContext(nil)

return {
    Provider = function(a1) -- Line: 102; upvalues: useState (val), React (val), u16 (val); types: a1: table
        local v1, v2 = useState({})
        local v3, v4 = useState({})
        local v5, v6 = useState({})
        local v7, v8 = useState({})

        return React.createElement(
            u16.Provider,
            {
                value = {
                    rangeQueryOptions = a1.rangeQueryOptions,
                    viewportQueryOptions = a1.viewportQueryOptions,
                    dataModelTraversalOptions = a1.dataModelTraversalOptions,
                    sourceAssets = v1,
                    setSourceAssets = v2,
                    assetsInView = v3,
                    setAssetsInView = v4,
                    assetsInRange = v5,
                    setAssetsInRange = v6,
                    audibleSounds = v7,
                    setAudibleSounds = v8,
                },
            },
            a1.children
        )
    end,
    use = function() -- Line: 129; upvalues: React (val), u16 (val)
        local v1 = React.useContext(u16)

        if v1 then
            return v1
        end

        error("attempt to use SceneAnalysisContext with no provider. Add `ReactSceneUnderstanding.SceneAnalysisProvider` to the React tree and try again")
    end,
}