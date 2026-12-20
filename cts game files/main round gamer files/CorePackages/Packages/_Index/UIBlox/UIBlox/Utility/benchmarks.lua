-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.benchmarks
-- Decompile time: 3.00 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactUtils = require(Parent_2.ReactUtils)
local mockStyleComponent = require(Parent.Utility.mockStyleComponent)
local render = require(Parent_2.Dev.ReactTestingLibrary).render
local benchmark = require(Parent_2.Dev.JestBenchmark).benchmark

function measureFPS(a1, a2) -- Line: 14; types: a2: number?
    task.wait()
    task.wait()
    a1.start("fps")
    task.wait(a2 or 0.5)
    a1.stop()
end

function mountComponentTimes(a1, a2, a3)
    -- Line: 22
    -- upvalues: mockStyleComponent (val), benchmark (val), render (val)
    -- types: a2: number, a3: string
    local v1 = {}

    for i = 1, a2 do
        v1[i] = a1
    end

    local u19 = mockStyleComponent(v1)
    benchmark(
        ("Mount %* %* times"):format(a3, a2),
        function() -- Line: 29; upvalues: render (upval), u19 (val)
            render(u19):unmount()
        end
    )
end

function AutoScrollingFrame(a1) -- Line: 35; upvalues: ReactUtils (val), React (val)
    return React.createElement(
        "ScrollingFrame",
        {
            Size = UDim2.fromOffset(100, 100),
            CanvasSize = UDim2.fromOffset(100, 0),
            CanvasPosition = (ReactUtils.useClock()):map(function(a1) -- Line: 41; types: a1: number
                return Vector2.new(0, a1 * 10000)
            end),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
        },
        a1.children
    )
end

function scrollComponentTimes(a1, a2, a3)
    -- Line: 48
    -- upvalues: React (val), mockStyleComponent (val), benchmark (val), render (val)
    -- types: a2: number, a3: string
    local v1 = {}

    for i = 1, a2 do
        v1[i] = a1
    end

    local v2 = a2 + 1
    v1[v2] = (React.createElement(
        "UIListLayout",
        {
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            FillDirection = Enum.FillDirection.Vertical,
        }
    ))
    local u35 = mockStyleComponent(
        React.createElement(
            AutoScrollingFrame,
            {},
            v1
        )
    )

    benchmark(
        ("Scroll %* %* times"):format(a3, a2),
        function(a1) -- Line: 62; upvalues: render (upval), u35 (val)
            local v1 = render(u35)
            measureFPS(a1)
            v1:unmount()
        end
    )
end

return {
    mountComponentTimes = mountComponentTimes,
    scrollComponentTimes = scrollComponentTimes,
    measureFPS = measureFPS,
}