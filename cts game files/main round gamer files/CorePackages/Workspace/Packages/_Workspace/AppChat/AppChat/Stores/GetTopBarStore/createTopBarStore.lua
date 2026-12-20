-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetTopBarStore.createTopBarStore
-- Decompile time: 2.52 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)

return function() -- Line: 56; upvalues: Signals (val), Cryo (val)
    local u3, u4 = Signals.createSignal({})
    local u5 = {}

    return {
        getScreenTopBar = function(a1) -- Line: 61; upvalues: u5 (val), Signals (upval), u3 (val); types: a1: string
            if u5[a1] == nil then
                u5[a1] = (Signals.createComputed(function(a1_2) -- Line: 63; upvalues: u3 (upval), a1 (val)
                    return u3(a1_2)[a1] or {}
                end))
            end

            return u5[a1]
        end,
        setScreenTopBar = function(a1, a2) -- Line: 71; upvalues: u4 (val), Cryo (upval); types: a1: string, a2: table
            u4(function(a1_2) -- Line: 72; upvalues: Cryo (upval), a1 (val), a2 (val)
                return Cryo.Dictionary.union(
                    a1_2,
                    {
                        [a1] = Cryo.Dictionary.union(
                            a1_2[a1] or {},
                            a2
                        ),
                    }
                )
            end)
        end,
        clearScreenTopBar = function(a1) -- Line: 80; upvalues: u4 (val), Cryo (upval); types: a1: string
            u4(function(a1_2) -- Line: 81; upvalues: Cryo (upval), a1 (val)
                return Cryo.Dictionary.union(
                    a1_2,
                    {[a1] = {}}
                )
            end)
        end,
        resetStore = function() -- Line: 88; upvalues: u4 (val)
            u4({})
        end,
    }
end