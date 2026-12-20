-- Script path: game:GetService("CorePackages").Packages._Index.ReactOtter.ReactOtter.useAnimatedBinding
-- Decompile time: 0.52 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

require(Parent.Otter)

local useMotor = require(script.Parent.useMotor)

return function(a1, a2) -- Line: 12; upvalues: React (val), useMotor (val)
    local v1, v2 = React.useBinding(a1)
    return v1, (useMotor(a1, v2, a2))
end