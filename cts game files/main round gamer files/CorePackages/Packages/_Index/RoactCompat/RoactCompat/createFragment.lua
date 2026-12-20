-- Script path: game:GetService("CorePackages").Packages._Index.RoactCompat.RoactCompat.createFragment
-- Decompile time: 0.51 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local React = require(Parent.React)
local warnOnce = require(script.Parent.warnOnce)

return function(a1) -- Line: 22; upvalues: ReactGlobals (val), warnOnce (val), React (val)
    if ReactGlobals.__DEV__ and ReactGlobals.__COMPAT_WARNINGS__ then
        warnOnce("createFragment", "Please instead use:\n\tReact.createElement(React.Fragment, ...)")
    end

    return React.createElement(React.Fragment, nil, a1)
end