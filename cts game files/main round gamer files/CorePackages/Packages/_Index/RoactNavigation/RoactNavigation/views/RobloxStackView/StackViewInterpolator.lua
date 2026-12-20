-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxStackView.StackViewInterpolator
-- Decompile time: 5.37 ms

local Parent = script.Parent.Parent.Parent
local getSceneIndicesForInterpolationInputRange = require(Parent.utils.getSceneIndicesForInterpolationInputRange)
local lerp = require(Parent.utils.lerp)

local function forInitial(a1) -- Line: 33
    local v1
    local v2 = if not (a1.initialPositionValue ~= a1.scene.index) then 0 else 1000000

    return {forceHidden = v1, initialPosition = UDim2.new(0, v2, 0, v2)}
end

return {
    forHorizontal = function(a1) -- Line: 48; upvalues: forInitial (val), getSceneIndicesForInterpolationInputRange (val), lerp (val)
        local initialPositionValue = a1.initialPositionValue
        local layout = a1.layout
        local scene = a1.scene

        if not layout.isMeasured then
            return (forInitial(a1))
        end

        local v1 = getSceneIndicesForInterpolationInputRange(a1)

        if not v1 then
            return {forceHidden = true, initialPosition = UDim2.new(0, 100000, 0, 100000)}
        end

        local first = v1.first
        local last = v1.last
        local index = scene.index
        local initWidth = layout.initWidth

        local function calculate(a1)
            -- Line: 75
            -- upvalues: first (val), initWidth (val), index (val), lerp (upval), last (val)
            if a1 < first then
                return initWidth
            end

            if a1 < index then
                return lerp(initWidth, 0, (a1 - first) / (index - first))
            end

            if a1 == index then
                return 0
            end

            if a1 < last then
                return lerp(0, -initWidth, (a1 - index) / (last - index))
            end

            return -initWidth
        end

        local new = UDim2.new

        return {
            initialPosition = new(0, if not (initialPositionValue < first) then if not (initialPositionValue < index) then if initialPositionValue ~= index then if not (initialPositionValue < last) then -initWidth else lerp(0, -initWidth, (initialPositionValue - index) / (last - index)) else 0 else lerp(initWidth, 0, (initialPositionValue - first) / (index - first)) else initWidth, 0, 0),
            positionStep = function(a1, a2)
                -- Line: 90
                -- upvalues: first (val), initWidth (val), index (val), lerp (upval), last (val)
                local current = a1.current

                if not current then
                    return
                end

                local Position = current.Position
                current.Position = UDim2.new(Position.X.Scale, if a2 < first then initWidth else if a2 < index then lerp(initWidth, 0, (a2 - first) / (index - first)) else if a2 == index then 0 else if not (a2 < last) then -initWidth else lerp(0, -initWidth, (a2 - index) / (last - index)), Position.Y.Scale, Position.Y.Offset)
            end,
        }
    end,
    forVertical = function(a1) -- Line: 110; upvalues: forInitial (val), getSceneIndicesForInterpolationInputRange (val), lerp (val)
        local initialPositionValue = a1.initialPositionValue
        local layout = a1.layout
        local scene = a1.scene

        if not layout.isMeasured then
            return (forInitial(a1))
        end

        local v1 = getSceneIndicesForInterpolationInputRange(a1)

        if not v1 then
            return {forceHidden = true, initialPosition = UDim2.new(0, 100000, 0, 100000)}
        end

        local first = v1.first
        local index = scene.index
        local initHeight = layout.initHeight

        local function calculate(a1) -- Line: 133; upvalues: first (val), initHeight (val), index (val), lerp (upval)
            if a1 < first then
                return initHeight
            end

            if a1 < index then
                return lerp(initHeight, 0, (a1 - first) / (index - first))
            end

            return 0
        end

        return {
            initialPosition = UDim2.new(0, 0, 0, calculate(initialPositionValue)),
            positionStep = function(a1, a2) -- Line: 144; upvalues: calculate (val)
                local current = a1.current

                if not current then
                    return
                end

                local Position = current.Position
                current.Position = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale, calculate(a2))
            end,
        }
    end,
    forFade = function(a1) -- Line: 165; upvalues: forInitial (val), getSceneIndicesForInterpolationInputRange (val)
        local initialPositionValue = a1.initialPositionValue
        local layout = a1.layout
        local scene = a1.scene

        if not layout.isMeasured then
            return (forInitial(a1))
        end

        if not getSceneIndicesForInterpolationInputRange(a1) then
            return {forceHidden = true, initialPosition = UDim2.new(0, 100000, 0, 100000)}
        end

        local index = scene.index

        local function calculate(a1) -- Line: 186; upvalues: index (val)
            return index - 0.5 <= a1
        end

        return {
            forceHidden = not (index - 0.5 <= initialPositionValue),
            initialPosition = UDim2.new(0, 0, 0, 0),
            positionStep = function(a1, a2) -- Line: 190; upvalues: index (val)
                local current = a1.current

                if not current then
                    return
                end

                current.Visible = index - 0.5 <= a2
            end,
        }
    end,
}