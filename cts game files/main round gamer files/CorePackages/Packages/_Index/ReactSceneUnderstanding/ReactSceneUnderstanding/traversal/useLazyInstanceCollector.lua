-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.traversal.useLazyInstanceCollector
-- Decompile time: 3.25 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local Cryo = require(ReactSceneUnderstanding.Parent.Cryo)
local React = require(ReactSceneUnderstanding.Parent.React)
local ReactUtils = require(ReactSceneUnderstanding.Parent.ReactUtils)
local SceneUnderstanding = require(ReactSceneUnderstanding.Parent.SceneUnderstanding)
local DataModelTraversalOptions = SceneUnderstanding.DataModelTraversalOptions
local useEffect = React.useEffect
local useMemo = React.useMemo
local useState = React.useState
local usePrevious = ReactUtils.usePrevious

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: DataModelTraversalOptions (val), usePrevious (val), useMemo (val), SceneUnderstanding (val), Cryo (val)
    -- upvalues: useState (val), useEffect (val)
    -- types: a1: table, a2: function?
    local v1 = DataModelTraversalOptions.new(a3)
    local v2 = usePrevious(a3)
    local v3 = {a2}
    local u19 = useMemo(
        function() -- Line: 26; upvalues: SceneUnderstanding (upval), a1 (val), a2 (val), a3 (val)
            return SceneUnderstanding.createLazyInstanceCollector(a1, a2, a3)
        end,
        Cryo.List.join(a1, v3)
    )
    local v4, u23 = useState({})

    if a3 and v2 and a3.instanceProcessingLimit ~= v2.instanceProcessingLimit then
        u19.setInstancesProcessedPerFrame(v1.instanceProcessingLimit)
    end

    local v5 = {u19}
    useEffect(
        function() -- Line: 38; upvalues: u19 (val), u23 (val)
            u19.onStepped(function(a1) -- Line: 39; upvalues: u23 (upval)
                u23(table.clone(a1))
            end)

            u19.listen()

            return function() -- Line: 47; upvalues: u19 (upval)
                u19.destroy()
            end
        end,
        v5
    )

    return v4
end