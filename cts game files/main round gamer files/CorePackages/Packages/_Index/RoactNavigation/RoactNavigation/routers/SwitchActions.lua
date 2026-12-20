-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.SwitchActions
-- Decompile time: 1.22 ms

local Parent = script.Parent.Parent.Parent
local Object = (require(Parent.LuauPolyfill)).Object
local JUMP_TO = require(script.Parent.Parent.NavigationSymbol)("JUMP_TO")
local v1 = {JumpTo = JUMP_TO}
local v2 = {
    __index = function(a1, a2) -- Line: 16
        error(("%q is not a valid member of SwitchActions"):format((tostring(a2))), 2)
    end,
}

setmetatable(v1, v2)

function v1.jumpTo(a1) -- Line: 22; upvalues: JUMP_TO (val), Object (val)
    local v1 = {preserveFocus = true, type = JUMP_TO}

    if a1 then
        return (Object.assign(v1, a1))
    end

    return v1
end

return v1