-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Utilities.infoLog
-- Decompile time: 0.53 ms

local Parent = script.Parent.Parent.Parent
local console = require(Parent.LuauPolyfill).console

return function(...) -- Line: 18; upvalues: console (val)
    return console.log(...)
end