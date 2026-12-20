-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-0.1.4"].Otter.validateMotor
-- Decompile time: 0.93 ms

return function(a1) -- Line: 1
    assert(typeof(a1) == "table")
    assert(typeof(a1.start) == "function")
    assert(typeof(a1.stop) == "function")
    assert(typeof(a1.step) == "function")
    assert(typeof(a1.setGoal) == "function")
    assert(typeof(a1.onStep) == "function")
    assert(typeof(a1.onComplete) == "function")
    assert(typeof(a1.destroy) == "function")
end