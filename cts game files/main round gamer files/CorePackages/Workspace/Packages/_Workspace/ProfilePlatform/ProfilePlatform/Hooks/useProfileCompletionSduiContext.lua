-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useProfileCompletionSduiContext
-- Decompile time: 12.05 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local Foundation = require(Parent.Foundation)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local calculateItemWidth = (require(Parent.CollectionViews)).calculateItemWidth
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local useTokens = Foundation.Hooks.useTokens
local getSduiServiceDependenciesStore = SduiCoreSystem.getSduiServiceDependenciesStore

local function computePeekFraction(a1, a2, a3, a4, a5)
    -- Line: 24
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    local v1 = a5 - a4

    if v1 <= 0 then
        return 0
    end

    local v2 = a1 - a2 - (a3 - 1) * a4 - a5

    if v2 <= 0 then
        return 0
    end

    return (math.clamp(a3 * v1 / v2, 0, 0.5))
end

return function(a1)
    -- Line: 50
    -- upvalues: useTokens (val), React (val), calculateItemWidth (val), Signals (val), AppPage (val)
    -- upvalues: getSduiServiceDependenciesStore (val)
    -- types: a1: table
    local v1 = useTokens()
    local Medium = v1.Gap.Medium
    local Size_1500 = v1.Size.Size_1500
    local useMemo = React.useMemo
    local v2 = {a1.containerWidth, a1.sideMargin, Medium, Size_1500}
    local u15 = useMemo(
        function() -- Line: 55; upvalues: a1 (val), Medium (val), Size_1500 (val)
            local containerWidth = a1.containerWidth
            local sideMargin = a1.sideMargin
            local v1 = Size_1500 - Medium

            if v1 <= 0 then
                return 0
            end

            local v2 = containerWidth - sideMargin - Medium * 0 - Size_1500

            if v2 <= 0 then
                return 0
            end

            return (math.clamp(v1 * 1 / v2, 0, 0.5))
        end,
        v2
    )
    local useMemo_2 = React.useMemo
    local v3 = {Medium, a1.sideMargin, a1.containerWidth, u15}
    local u24 = useMemo_2(
        function() -- Line: 59; upvalues: calculateItemWidth (upval), Medium (val), a1 (val), u15 (val)
            return calculateItemWidth(1, Medium, a1.sideMargin, a1.containerWidth, u15)
        end,
        v3
    )
    local u29, u30 = React.useMemo(
        function() -- Line: 63; upvalues: Signals (upval), u15 (val), Medium (val), a1 (val), u24 (val)
            return Signals.createSignal({
                numColumns = 1,
                verticalPadding = 0,
                fractionalItemAmount = u15,
                columnGap = Medium,
                sideMargin = a1.sideMargin,
                itemWidth = u24,
            })
        end,
        {}
    )
    local useEffect = React.useEffect
    local v4 = {u15, Medium, a1.sideMargin, u24, u30}

    useEffect(
        function() -- Line: 74; upvalues: u30 (val), u15 (val), Medium (val), a1 (val), u24 (val)
            u30({
                numColumns = 1,
                verticalPadding = 0,
                fractionalItemAmount = u15,
                columnGap = Medium,
                sideMargin = a1.sideMargin,
                itemWidth = u24,
            })
        end,
        v4
    )

    v4 = {u29}
    local u46 = React.useCallback(
        function(a1) -- Line: 85; upvalues: Signals (upval), u29 (val)
            return Signals.createComputed(function(a1) -- Line: 86; upvalues: u29 (upval)
                return u29(a1)
            end)
        end,
        v4
    )
    local ProfilePlatform = AppPage.ProfilePlatform

    return (React.useMemo(
        function() -- Line: 92; upvalues: getSduiServiceDependenciesStore (upval), ProfilePlatform (val), u46 (val)
            return {
                dependencies = getSduiServiceDependenciesStore().getDependencies(ProfilePlatform),
                appPage = ProfilePlatform,
                getPageLayoutConfig = u46,
            }
        end,
        {ProfilePlatform, u46}
    ))
end