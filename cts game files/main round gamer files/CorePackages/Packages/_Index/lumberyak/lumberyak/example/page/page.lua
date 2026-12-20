-- Script path: game:GetService("CorePackages").Packages._Index.lumberyak.lumberyak.example.page.page
-- Decompile time: 0.92 ms

local pageLogger = require(script.Parent.pageLogger)
local component = require(script.Parent.component)

return {
    init = function(a1) -- Line: 6; upvalues: pageLogger (val)
        pageLogger:setParent(a1)
    end,
    doSomething = function() -- Line: 9; upvalues: pageLogger (val), component (val)
        pageLogger:info("calling {root} {foo}")
        return component()
    end,
}