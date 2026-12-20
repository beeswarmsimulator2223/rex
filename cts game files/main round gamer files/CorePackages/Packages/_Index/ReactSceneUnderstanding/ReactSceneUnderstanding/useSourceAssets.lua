-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.useSourceAssets
-- Decompile time: 3.86 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local React = require(ReactSceneUnderstanding.Parent.React)
local SceneUnderstanding = require(ReactSceneUnderstanding.Parent.SceneUnderstanding)
local SceneAnalysisContext = require(ReactSceneUnderstanding.SceneAnalysisContext)
local useCurrentCamera = require(ReactSceneUnderstanding.useCurrentCamera)
local useCameraState = require(ReactSceneUnderstanding.useCameraState)
local enums = require(ReactSceneUnderstanding.enums)
local getSourceAssetsInView = SceneUnderstanding.getSourceAssetsInView
local getSourceAssetsInRange = SceneUnderstanding.getSourceAssetsInRange
local useCallback = React.useCallback
local useEffect = React.useEffect

return function(a1)
    -- Line: 18
    -- upvalues: useCurrentCamera (val), SceneAnalysisContext (val), useCameraState (val), useCallback (val)
    -- upvalues: getSourceAssetsInView (val), getSourceAssetsInRange (val), useEffect (val), SceneUnderstanding (val)
    -- upvalues: enums (val)
    -- types: a1: table?
    local u2 = useCurrentCamera()
    local u5 = SceneAnalysisContext.use()
    local u8 = useCameraState(u2)
    local u12 = useCallback(
        function(a1, a2) -- Line: 27; types: a1: table, a2: table
            if #a2 ~= #a1 then
                return true
            end

            for i, j in a1 do
                if not table.find(a2, j) then
                    return true
                end
            end

            return false
        end,
        {}
    )
    local v1 = {u2, a1, u5}
    local u19 = useCallback(
        function()
            -- Line: 41
            -- upvalues: getSourceAssetsInView (upval), u2 (val), a1 (val), u5 (val), u12 (val)
            -- upvalues: getSourceAssetsInRange (upval)
            local u9 = getSourceAssetsInView(u2, if not a1 then nil else a1.viewportQueryOptions)
            u5.setAssetsInView(function(a1) -- Line: 43; upvalues: u12 (upval), u9 (val)
                if u12(a1, u9) then
                    return u9
                end

                return a1
            end)

            local u25 = getSourceAssetsInRange(u2.CFrame.Position, if not a1 then nil else a1.rangeQueryOptions)
            u5.setAssetsInRange(function(a1) -- Line: 49; upvalues: u12 (upval), u25 (val)
                if u12(a1, u25) then
                    return u25
                end

                return a1
            end)
        end,
        v1
    )
    local v2 = {u19}

    useEffect(
        function() -- Line: 54; upvalues: SceneUnderstanding (upval), u19 (val)
            local u5 = workspace.DescendantAdded:Connect(function(a1)
                -- Line: 55
                -- upvalues: SceneUnderstanding (upval), u19 (upval)
                if SceneUnderstanding.isSourceAsset(a1) then
                    u19()
                end
            end)
            u19()

            return function() -- Line: 63; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v2
    )

    v2 = {u8}
    useEffect(
        function() -- Line: 68; upvalues: u8 (val), enums (upval), u19 (val)
            if u8 == enums.CameraState.Idle then
                u19()
            end
        end,
        v2
    )

    return {assetsInRange = u5.assetsInRange, assetsInView = u5.assetsInView}
end