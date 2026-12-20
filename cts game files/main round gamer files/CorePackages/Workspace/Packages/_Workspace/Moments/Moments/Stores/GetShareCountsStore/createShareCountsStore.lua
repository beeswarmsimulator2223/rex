-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetShareCountsStore.createShareCountsStore
-- Decompile time: 3.87 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local u14 = {shareCount = 0, hasShared = false}

return function() -- Line: 29; upvalues: createSignal (val), createComputed (val), u14 (val), Cryo (val)
    local u2, u3 = createSignal({})
    local u4 = {}

    return {
        getShareInfoByMomentId = u2,
        getShareInfo = function(a1)
            -- Line: 34
            -- upvalues: u4 (val), createComputed (upval), u2 (val), u14 (upval)
            -- types: a1: string
            if u4[a1] == nil then
                u4[a1] = (createComputed(function(a1_2) -- Line: 36; upvalues: u2 (upval), a1 (val), u14 (upval)
                    return (u2(a1_2))[a1] or u14
                end))
            end

            return u4[a1]
        end,
        setBatchShareCounts = function(a1) -- Line: 43; upvalues: u3 (val); types: a1: table
            u3(function(a1_2) -- Line: 44; upvalues: a1 (val)
                local v1, v2
                local v3 = table.clone(a1_2)
                local v4 = nil
                local v5 = nil

                for i, j in a1, v4, v5 do
                    v1 = a1_2[i]

                    if v1 == nil or not v1.hasShared or j.hasShared then
                        v3[i] = j
                    else
                        v2 = {
                            hasShared = true,
                            shareCount = math.max(v1.shareCount, j.shareCount),
                        }
                        v3[i] = v2
                    end
                end

                return v3
            end)
        end,
        setShareCount = function(a1, a2, a3)
            -- Line: 61
            -- upvalues: u3 (val), Cryo (upval)
            -- types: a1: string, a2: number, a3: boolean
            u3(function(a1_2) -- Line: 62; upvalues: Cryo (upval), a1 (val), a2 (val), a3 (val)
                return (Cryo.Dictionary.union(
                    a1_2,
                    {[a1] = {shareCount = a2, hasShared = a3}}
                ))
            end)
        end,
        markShared = function(a1) -- Line: 72; upvalues: u2 (val), u14 (upval), u3 (val), Cryo (upval); types: a1: string
            local v1 = u2(false)
            local v2 = v1[a1] or u14

            if v2.hasShared then
                return
            end

            local union = Cryo.Dictionary.union
            local v3 = {}
            v3[a1] = {hasShared = true, shareCount = v2.shareCount + 1}

            u3((union(v1, v3)))
        end,
        clear = function() -- Line: 86; upvalues: u3 (val), u4 (val)
            u3({})
            table.clear(u4)
        end,
    }
end