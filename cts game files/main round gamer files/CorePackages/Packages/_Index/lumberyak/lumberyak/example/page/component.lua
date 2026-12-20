-- Script path: game:GetService("CorePackages").Packages._Index.lumberyak.lumberyak.example.page.component
-- Decompile time: 0.42 ms

local u7 = require(script.Parent.pageLogger):new()
u7:setContext({bar = "bar"})

return function() -- Line: 4; upvalues: u7 (val)
    u7:info("calling {root} {foo} {bar}")
    return "done"
end