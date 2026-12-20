-- Script path: game:GetService("CorePackages").Packages._Index.React.React.ReactCreateRef
-- Decompile time: 2.57 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local enableAllocationTrims = (require(Parent.Shared)).ReactFeatureFlags.enableAllocationTrims
local u15 = require(script.Parent["ReactBinding.roblox"])
local v1 = {
    createRef = function() -- Line: 27; upvalues: u15 (val), ReactGlobals (val)
        local u3 = u15.create(nil)
        local v1 = {}

        if ReactGlobals.__DEV__ then
            u3._source = debug.traceback("Ref created at:", 1)
        end

        local v2 = {
            __index = function(a1, a2) -- Line: 45; upvalues: u3 (val)
                if a2 == "current" then
                    return u3:getValue()
                end

                return u3[a2]
            end,
            __newindex = function(a1, a2, a3) -- Line: 52; upvalues: u15 (upval), u3 (val)
                if a2 == "current" then
                    u15.update(u3, a3)
                end

                u3[a2] = a3
            end,
            __tostring = function(a1) -- Line: 63; upvalues: u3 (val)
                return string.format("Ref(%s)", (tostring((u3:getValue()))))
            end,
        }
        setmetatable(v1, v2)

        return v1
    end,
}

local function refNewIndex(a1, a2, a3) -- Line: 78; upvalues: u15 (val)
    local __index = getmetatable(a1).__index
    __index[a2] = a3

    if a2 == "current" then
        u15.update(__index, a3)
    end
end

local function refToString(a1) -- Line: 90
    return string.format("Ref(%s)", (tostring((getmetatable(a1).__index:getValue()))))
end

if enableAllocationTrims then
    function v1.createRef() -- Line: 94; upvalues: ReactGlobals (val), u15 (val), refNewIndex (val), refToString (val)
        local v1 = nil

        if ReactGlobals.__DEV__ then
            v1 = debug.traceback("Ref created at:", 1)
        end

        return (setmetatable(
            {},
            {
                __index = u15.createWithoutUpdater(nil, v1),
                __newindex = refNewIndex,
                __tostring = refToString,
            }
        ))
    end
end

return v1