-- Script path: game:GetService("CorePackages").Packages._Index.React.React.ReactContext
-- Decompile time: 2.06 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = (require(Parent.Shared)).console
local ReactSymbols = require(Parent.Shared).ReactSymbols
local REACT_PROVIDER_TYPE = ReactSymbols.REACT_PROVIDER_TYPE
local REACT_CONTEXT_TYPE = ReactSymbols.REACT_CONTEXT_TYPE

return {
    createContext = function(a1, a2)
        -- Line: 34
        -- upvalues: REACT_CONTEXT_TYPE (val), REACT_PROVIDER_TYPE (val), ReactGlobals (val), console (val)
        -- types: a2: function?
        local u2 = {
            ["$$typeof"] = REACT_CONTEXT_TYPE,
            _calculateChangedBits = a2,
            _currentValue = a1,
            _currentValue2 = a1,
            _threadCount = 0,
            Provider = nil,
            Consumer = nil,
            displayName = nil,
            _currentRenderer = nil,
            _currentRenderer2 = nil,
        }
        u2.Provider = {["$$typeof"] = REACT_PROVIDER_TYPE, _context = u2}
        local u12 = false

        if not ReactGlobals.__DEV__ then
            u2.Consumer = u2
        else
            local v1 = {
                ["$$typeof"] = REACT_CONTEXT_TYPE,
                _context = u2,
                _calculateChangedBits = u2._calculateChangedBits,
            }
            local v2 = {
                __index = function(a1, a2) -- Line: 79; upvalues: u2 (val)
                    if a2 == "_currentValue" then
                        return u2._currentValue
                    end

                    if a2 == "_currentValue2" then
                        return u2._currentValue2
                    end

                    if a2 == "_threadCount" then
                        return u2._threadCount
                    end

                    if a2 == "displayName" then
                        return u2.displayName
                    end

                    return nil
                end,
                __newindex = function(a1, a2, a3) -- Line: 92; upvalues: u2 (val), u12 (ref), console (upval)
                    if a2 == "_currentValue" then
                        u2._currentValue = a3
                        return
                    end

                    if a2 == "_currentValue2" then
                        u2._currentValue2 = a3
                        return
                    end

                    if a2 == "_threadCount" then
                        u2._threadCount = a3
                        return
                    end

                    if a2 == "displayName" and not u12 then
                        console.warn("Setting `displayName` on Context.Consumer has no effect. " .. "You should set it directly on the context with Context.displayName = " .. a3 .. ".")

                        u12 = true
                    end
                end,
            }

            setmetatable(v1, v2)

            u2.Consumer = v1
        end

        if ReactGlobals.__DEV__ then
            u2._currentRenderer = nil
            u2._currentRenderer2 = nil
        end

        return u2
    end,
}