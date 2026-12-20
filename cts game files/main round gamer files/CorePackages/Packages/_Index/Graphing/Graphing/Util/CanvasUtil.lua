-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Util.CanvasUtil
-- Decompile time: 15.07 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local Signals = require(Parent.Signals)
local MathUtil = require(Graphing.Util.MathUtil)
local Types = require(Graphing.Types)
local u16 = {}
local u24 = Signals.createSignal(Rect.new(0, 0, 1, 1))
local u25 = {}
u16.DEFAULT_XSCALING = {Type = Types.SCALING_LINEAR, Direction = Types.DIRECTION_FORWARD}
u16.DEFAULT_YSCALING = {Type = Types.SCALING_LINEAR, Direction = Types.DIRECTION_REVERSED}

function u16.createFunctions(a1, a2, a3, a4, a5, a6)
    -- Line: 44
    -- upvalues: u16 (val), Types (val), MathUtil (val), u24 (val)
    -- types: a1: Vector2, a2: Vector2, a6: number?
    local u10 = a4 or u16.DEFAULT_XSCALING
    local u16_2 = a5 or u16.DEFAULT_YSCALING

    assert(u10, "xAxisScaling was nil")
    assert(u16_2, "yAxisScaling was nil")

    local u28 = a6 or 0.0001
    assert(u28, "defaultEpsilon was nil")

    local function scaled(a1, a2) -- Line: 60; upvalues: Types (upval), MathUtil (upval); types: a1: number
        if a2.Type == Types.SCALING_LINEAR then
            return a1
        end

        if a2.Type == Types.SCALING_POWER then
            return MathUtil.signedPow(a1, a2.Power)
        end

        if a2.Type == Types.SCALING_LOGARITHMIC then
            return MathUtil.log(a2.Base, a1)
        end

        assert(false, (("Scaling type %* not supported"):format(a2)))

        return a1
    end

    local function unscaled(a1, a2) -- Line: 75; upvalues: Types (upval), MathUtil (upval); types: a1: number
        if a2.Type == Types.SCALING_LINEAR then
            return a1
        end

        if a2.Type == Types.SCALING_POWER then
            return MathUtil.signedPow(a1, 1 / a2.Power)
        end

        if a2.Type == Types.SCALING_LOGARITHMIC then
            return (math.pow(a2.Base, a1))
        end

        assert(false, (("Scaling type %* not supported"):format(a2)))

        return a1
    end

    local u58 = Rect.new(scaled(a1.Min.X, u10), scaled(a1.Min.Y, u16_2), scaled(a1.Max.X, u10), scaled(a1.Max.Y, u16_2))
    local u82 = Rect.new(scaled(a2.Min.X, u10), scaled(a2.Min.Y, u16_2), scaled(a2.Max.X, u10), scaled(a2.Max.Y, u16_2))

    local function graphToPlotY(a1)
        -- Line: 182
        -- upvalues: u16_2 (ref), Types (upval), unscaled (val), MathUtil (upval), u58 (val)
        -- types: a1: number
        if u16_2.Direction ~= Types.DIRECTION_FORWARD then
            a1 = 1 - a1
        end

        return unscaled(MathUtil.lerp(u58.Min.Y, u58.Max.Y, a1), u16_2)
    end

    local function plotToView(a1)
        -- Line: 225
        -- upvalues: MathUtil (upval), u82 (val), scaled (val), u10 (ref), Types (upval), u16_2 (ref)
        -- types: a1: userdata
        local new = Vector2.new
        local X = a1.X
        local v1 = MathUtil.inverseLerp(u82.Min.X, u82.Max.X, scaled(X, u10))

        if u10.Direction == Types.DIRECTION_REVERSED then
            v1 = 1 - v1
        end

        local Y = a1.Y
        local v2 = MathUtil.inverseLerp(u82.Min.Y, u82.Max.Y, scaled(Y, u16_2))

        if u16_2.Direction ~= Types.DIRECTION_FORWARD then
            v2 = 1 - v2
        end

        return new(v1, v2)
    end

    local function viewToPlotY(a1)
        -- Line: 242
        -- upvalues: u16_2 (ref), Types (upval), unscaled (val), MathUtil (upval), u82 (val)
        -- types: a1: number
        if u16_2.Direction ~= Types.DIRECTION_FORWARD then
            a1 = 1 - a1
        end

        return unscaled(MathUtil.lerp(u82.Min.Y, u82.Max.Y, a1), u16_2)
    end

    local function viewToPlot(a1)
        -- Line: 252
        -- upvalues: u10 (ref), Types (upval), MathUtil (upval), u82 (val), viewToPlotY (val)
        -- types: a1: userdata
        local v1
        local new = Vector2.new
        local X = a1.X

        if u10.Direction == Types.DIRECTION_REVERSED then
            X = 1 - X
        end

        local v2 = MathUtil.lerp(u82.Min.X, u82.Max.X, X)
        local v3 = u10

        if v3.Type == Types.SCALING_LINEAR then
            v1 = v2
        elseif v3.Type == Types.SCALING_POWER then
            local Power = v3.Power
            v1 = MathUtil.signedPow(v2, 1 / Power)
        elseif v3.Type ~= Types.SCALING_LOGARITHMIC then
            assert(false, (("Scaling type %* not supported"):format(v3)))

            v1 = v2
        else
            v1 = math.pow(v3.Base, v2)
        end

        return new(v1, viewToPlotY(a1.Y))
    end

    local function absToView(a1) -- Line: 259; upvalues: a3 (val), a2 (val), MathUtil (upval); types: a1: userdata
        local current = a3.current

        if not current then
            return a2.Min
        end

        local AbsolutePosition = current.AbsolutePosition
        local AbsoluteSize = current.AbsoluteSize

        return Vector2.new(MathUtil.inverseLerp(AbsolutePosition.X, AbsolutePosition.X + AbsoluteSize.X, a1.X), (MathUtil.inverseLerp(AbsolutePosition.Y, AbsolutePosition.Y + AbsoluteSize.Y, a1.Y)))
    end

    local function viewToAbs(a1) -- Line: 276; upvalues: a3 (val), a2 (val), MathUtil (upval); types: a1: userdata
        local current = a3.current

        if not current then
            return a2.Min
        end

        local AbsolutePosition = current.AbsolutePosition
        local AbsoluteSize = current.AbsoluteSize

        return Vector2.new(MathUtil.lerp(AbsolutePosition.X, AbsolutePosition.X + AbsoluteSize.X, a1.X), (MathUtil.lerp(AbsolutePosition.X, AbsolutePosition.X + AbsoluteSize.X, a1.Y)))
    end

    local function mouseToView(a1) -- Line: 307; upvalues: absToView (val); types: a1: vector
        return absToView(Vector2.new(a1.X, a1.Y))
    end

    return {
        getViewport = function() -- Line: 106; upvalues: a3 (val)
            return a3.current
        end,
        getGraphRect = function() -- Line: 113; upvalues: a1 (val)
            return a1
        end,
        getViewportRect = function() -- Line: 120; upvalues: a2 (val)
            return a2
        end,
        getXAxisScaling = function() -- Line: 127; upvalues: u10 (ref)
            return u10
        end,
        getYAxisScaling = function() -- Line: 134; upvalues: u16_2 (ref)
            return u16_2
        end,
        plotToGraph = function(a1)
            -- Line: 165
            -- upvalues: MathUtil (upval), u58 (val), scaled (val), u10 (ref), Types (upval), u16_2 (ref)
            -- types: a1: userdata
            local new = Vector2.new
            local X = a1.X
            local v1 = MathUtil.inverseLerp(u58.Min.X, u58.Max.X, scaled(X, u10))

            if u10.Direction == Types.DIRECTION_REVERSED then
                v1 = 1 - v1
            end

            local Y = a1.Y
            local v2 = MathUtil.inverseLerp(u58.Min.Y, u58.Max.Y, scaled(Y, u16_2))

            if u16_2.Direction ~= Types.DIRECTION_FORWARD then
                v2 = 1 - v2
            end

            return new(v1, v2)
        end,
        plotToGraphX = function(a1)
            -- Line: 141
            -- upvalues: MathUtil (upval), u58 (val), scaled (val), u10 (ref), Types (upval)
            -- types: a1: number
            local v1 = MathUtil.inverseLerp(u58.Min.X, u58.Max.X, scaled(a1, u10))

            if u10.Direction == Types.DIRECTION_REVERSED then
                v1 = 1 - v1
            end

            return v1
        end,
        plotToGraphY = function(a1)
            -- Line: 153
            -- upvalues: MathUtil (upval), u58 (val), scaled (val), u16_2 (ref), Types (upval)
            -- types: a1: number
            local v1 = MathUtil.inverseLerp(u58.Min.Y, u58.Max.Y, scaled(a1, u16_2))

            if u16_2.Direction ~= Types.DIRECTION_FORWARD then
                v1 = 1 - v1
            end

            return v1
        end,
        graphToPlot = function(a1)
            -- Line: 192
            -- upvalues: u10 (ref), Types (upval), MathUtil (upval), u58 (val), graphToPlotY (val)
            -- types: a1: userdata
            local v1
            local new = Vector2.new
            local X = a1.X

            if u10.Direction == Types.DIRECTION_REVERSED then
                X = 1 - X
            end

            local v2 = MathUtil.lerp(u58.Min.X, u58.Max.X, X)
            local v3 = u10

            if v3.Type == Types.SCALING_LINEAR then
                v1 = v2
            elseif v3.Type == Types.SCALING_POWER then
                local Power = v3.Power
                v1 = MathUtil.signedPow(v2, 1 / Power)
            elseif v3.Type ~= Types.SCALING_LOGARITHMIC then
                assert(false, (("Scaling type %* not supported"):format(v3)))

                v1 = v2
            else
                v1 = math.pow(v3.Base, v2)
            end

            return new(v1, graphToPlotY(a1.Y))
        end,
        graphToPlotX = function(a1)
            -- Line: 172
            -- upvalues: u10 (ref), Types (upval), unscaled (val), MathUtil (upval), u58 (val)
            -- types: a1: number
            if u10.Direction == Types.DIRECTION_REVERSED then
                a1 = 1 - a1
            end

            return unscaled(MathUtil.lerp(u58.Min.X, u58.Max.X, a1), u10)
        end,
        graphToPlotY = graphToPlotY,
        plotToView = plotToView,
        plotToViewX = function(a1)
            -- Line: 199
            -- upvalues: MathUtil (upval), u82 (val), scaled (val), u10 (ref), Types (upval)
            -- types: a1: number
            local v1 = MathUtil.inverseLerp(u82.Min.X, u82.Max.X, scaled(a1, u10))

            if u10.Direction == Types.DIRECTION_REVERSED then
                v1 = 1 - v1
            end

            return v1
        end,
        plotToViewY = function(a1)
            -- Line: 212
            -- upvalues: MathUtil (upval), u82 (val), scaled (val), u16_2 (ref), Types (upval)
            -- types: a1: number
            local v1 = MathUtil.inverseLerp(u82.Min.Y, u82.Max.Y, scaled(a1, u16_2))

            if u16_2.Direction ~= Types.DIRECTION_FORWARD then
                v1 = 1 - v1
            end

            return v1
        end,
        viewToPlot = viewToPlot,
        viewToPlotX = function(a1)
            -- Line: 232
            -- upvalues: u10 (ref), Types (upval), unscaled (val), MathUtil (upval), u82 (val)
            -- types: a1: number
            if u10.Direction == Types.DIRECTION_REVERSED then
                a1 = 1 - a1
            end

            return unscaled(MathUtil.lerp(u82.Min.X, u82.Max.X, a1), u10)
        end,
        viewToPlotY = viewToPlotY,
        absToView = absToView,
        viewToAbs = viewToAbs,
        absToPlot = function(a1) -- Line: 293; upvalues: viewToPlot (val), absToView (val); types: a1: userdata
            return viewToPlot(absToView(a1))
        end,
        plotToAbs = function(a1) -- Line: 300; upvalues: viewToAbs (val), plotToView (val); types: a1: userdata
            return viewToAbs(plotToView(a1))
        end,
        mouseToView = mouseToView,
        mouseToPlot = function(a1) -- Line: 314; upvalues: viewToPlot (val), mouseToView (val); types: a1: vector
            return viewToPlot(mouseToView(a1))
        end,
        isPointInViewport = function(a1, a2_2) -- Line: 337; upvalues: u28 (ref), a2 (val); types: a1: userdata, a2_2: number?
            local X = a1.X
            local v1 = a2_2 or u28
            local v2 = false

            if a2.Min.X - v1 <= X then
                v2 = X <= a2.Max.X + v1
            end

            if v2 then
                local Y = a1.Y
                v1 = a2_2 or u28
                v2 = false

                if a2.Min.Y - v1 <= Y then
                    v2 = Y <= a2.Max.Y + v1
                end
            end

            return v2
        end,
        isPointInViewportX = function(a1, a2_2) -- Line: 321; upvalues: u28 (ref), a2 (val); types: a1: number, a2_2: number?
            local v1 = a2_2 or u28
            local v2 = false

            if a2.Min.X - v1 <= a1 then
                v2 = a1 <= a2.Max.X + v1
            end

            return v2
        end,
        isPointInViewportY = function(a1, a2_2) -- Line: 329; upvalues: u28 (ref), a2 (val); types: a1: number, a2_2: number?
            local v1 = a2_2 or u28
            local v2 = false

            if a2.Min.Y - v1 <= a1 then
                v2 = a1 <= a2.Max.Y + v1
            end

            return v2
        end,
        isRectInViewport = function(a1, a2_2) -- Line: 344; upvalues: u28 (ref), a2 (val); types: a1: Vector2, a2_2: number?
            local v1 = a2_2 or u28
            local v2 = false

            if a1.Min.X <= a2.Max.X + v1 then
                v2 = false
                local X = a1.Max.X

                if a2.Min.X - v1 <= X then
                    v2 = false

                    if a1.Min.Y <= a2.Max.Y + v1 then
                        local Y = a1.Max.Y
                        v2 = a2.Min.Y - v1 <= Y
                    end
                end
            end

            return v2
        end,
        viewportRectGetter = u24,
    }
end

function u16.createStableContext(a1, a2, a3, a4, a5, a6)
    -- Line: 393
    -- upvalues: Signals (val), u16 (val)
    -- types: a2: Vector2?, a3: Vector2?, a6: number?
    local v1 = a2 or Rect.new(0, 0, 1, 1)
    local v2 = a3 or v1
    local v3, u20 = Signals.createSignal(v2)
    local u33 = u16.createFunctions(v1, v2, a1, a4, a5, a6)
    u33.viewportRectGetter = v3

    return u33,
        function(a1_2, a2, a3, a4, a5)
            -- Line: 421
            -- upvalues: u16 (upval), a1 (val), u33 (val), u20 (val)
            -- types: a1_2: Vector2, a2: Vector2, a5: number?
            for i, j in (u16.createFunctions(a1_2, a2, a1, a3, a4, a5)) do
                if i ~= "viewportRectGetter" then
                    u33[i] = j
                end
            end

            u20(a2)
        end
end

function u16.createDefaultFunctions() -- Line: 447; upvalues: u16 (val), u25 (val)
    return u16.createFunctions(Rect.new(0, 0, 1, 1), Rect.new(0, 0, 1, 1), u25)
end

return u16