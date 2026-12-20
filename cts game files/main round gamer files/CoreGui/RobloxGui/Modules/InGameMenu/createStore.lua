-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.createStore
-- Decompile time: 0.94 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = (require(CorePackages.Packages.InGameMenuDependencies)).Rodux
local Parent = script.Parent
local GlobalConfig = require(Parent.GlobalConfig)
local reducer = require(Parent.reducer)

return function() -- Line: 11; upvalues: Rodux (val), GlobalConfig (val), reducer (val)
    local v1 = {Rodux.thunkMiddleware}

    if GlobalConfig.logStore then
        table.insert(v1, Rodux.loggerMiddleware)
    end

    return Rodux.Store.new(reducer, nil, v1)
end