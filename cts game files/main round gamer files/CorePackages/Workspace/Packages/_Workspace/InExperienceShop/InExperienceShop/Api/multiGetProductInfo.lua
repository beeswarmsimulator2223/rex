-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.multiGetProductInfo
-- Decompile time: 2.28 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local getProductInfo = require(script.Parent.getProductInfo)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)

return function(a1)
    -- Line: 39
    -- upvalues: ShopDebugLogger (val), getProductInfo (val), Promise (val)
    -- types: a1: table
    local v1
    ShopDebugLogger.logLazy(function() -- Line: 42; upvalues: a1 (val)
        return "multiGetProductInfo: start batchSize=" .. #a1
    end)

    local u7 = ShopDebugLogger.startTimer()
    local v2 = table.create(#a1)

    for i, v in ipairs(a1) do
        v1 = (getProductInfo(v.id, v.infoType)):andThen(function(a1) -- Line: 49; upvalues: v (val)
            return {ok = true, request = v, value = a1}
        end)
        v2[i] = (v1:catch(function(a1) -- Line: 52; upvalues: v (val)
            return {ok = false, request = v, err = a1}
        end))
    end

    return ShopDebugLogger.tracePromise(
        Promise.all(v2),
        {
            onSuccess = function(a1) -- Line: 57; upvalues: ShopDebugLogger (upval), u7 (val); types: a1: table
                local u23 = 0
                local u24 = 0

                for i, v in ipairs(a1) do
                    if not v.ok then
                        u24 = u24 + 1
                    else
                        u23 = u23 + 1
                    end
                end

                ShopDebugLogger.logElapsedLazy(
                    function() -- Line: 66; upvalues: u23 (ref), u24 (ref)
                        return "multiGetProductInfo: done succeeded=" .. u23 .. " failed=" .. u24
                    end,
                    u7
                )
            end,
        }
    )
end