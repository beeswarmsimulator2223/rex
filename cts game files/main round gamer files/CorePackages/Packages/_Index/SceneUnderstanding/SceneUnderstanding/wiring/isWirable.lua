-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.wiring.isWirable
-- Decompile time: 0.62 ms

return function(a1) -- Line: 1; types: a1: userdata
    return (pcall(function() -- Line: 2; upvalues: a1 (val)
        a1:GetInputPins()
        a1:GetOutputPins()
        a1:GetConnectedWires("Foo")
    end))
end