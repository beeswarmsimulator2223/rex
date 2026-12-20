-- Script path: game:GetService("CorePackages").Packages._Index.lumberyak.lumberyak.example.app.app
-- Decompile time: 0.92 ms

local appLogger = require(script.Parent.appLogger)
local page = require(script.Parent.Parent.page.page)

appLogger:addSink(((require(script.Parent.PrintSink)).new(appLogger.Levels.Error)))

return function() -- Line: 8; upvalues: appLogger (val), page (val)
    appLogger:info("calling {root}")
    page.init(appLogger)

    return page.doSomething()
end