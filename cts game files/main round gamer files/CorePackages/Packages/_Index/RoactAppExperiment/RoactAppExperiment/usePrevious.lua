-- Script path: game:GetService("CorePackages").Packages._Index.RoactAppExperiment.RoactAppExperiment.usePrevious
-- Decompile time: 0.83 ms

local RoactAppExperiment = script:FindFirstAncestor("RoactAppExperiment")
local React = require(RoactAppExperiment.Parent.React)

return function(a1) -- Line: 9; upvalues: React (val)
    local u4 = React.useRef(nil)
    React.useEffect(function() -- Line: 11; upvalues: u4 (val), a1 (val)
        u4.current = a1
    end)

    return u4.current
end