-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Logger
-- Decompile time: 1.04 ms

local Parent = script.Parent
local Lumberyak = require(Parent.dependencies).Lumberyak
local Logger = Lumberyak.Logger
local v1 = game:DefineFastString("ToastNotificationEventLoggingLevel", Lumberyak.Logger.Levels.Warning)
local v2 = Logger.new(nil, "ToastNotification")

v2:setContext({prefix = "[ToastNotification] - "})

v2:addSink({
    maxLevel = v1,
    log = function(a1, a2, a3) -- Line: 16
        print(a2)
    end,
})

return v2