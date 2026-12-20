-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.TabRouter
-- Decompile time: 0.61 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Object = (require(Parent_2.LuauPolyfill)).Object
local SwitchRouter = require(Parent_3.SwitchRouter)
local BackBehavior = require(Parent.BackBehavior)

return function(a1, a2) -- Line: 11; upvalues: BackBehavior (val), Object (val), SwitchRouter (val)
    local v1 = {resetOnBlur = false, backBehavior = BackBehavior.InitialRoute}

    if a2 then
        v1 = Object.assign(v1, a2)
    end

    return SwitchRouter(a1, v1)
end