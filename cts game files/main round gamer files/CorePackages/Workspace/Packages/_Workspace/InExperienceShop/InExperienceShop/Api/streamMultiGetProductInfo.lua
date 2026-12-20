-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.streamMultiGetProductInfo
-- Decompile time: 2.50 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local Promise = require(Parent.Promise)
local getProductInfo = require(script.Parent.getProductInfo)

require(script.Parent.multiGetProductInfo)

return function(a1, a2) -- Line: 20; upvalues: Promise (val), getProductInfo (val); types: a1: table, a2: table
    local u2 = #a1

    if u2 == 0 then
        return Promise.resolve({})
    end

    local u9 = table.create(u2)
    local u10 = 0

    return (Promise.new(function(a1_2)
        -- Line: 32
        -- upvalues: a1 (val), getProductInfo (upval), u9 (val), a2 (val), u10 (ref), u2 (val)
        for i, v in ipairs(a1) do
            (((getProductInfo(v.id, v.infoType)):andThen(function(a1) -- Line: 35; upvalues: v (val)
                return {ok = true, request = v, value = a1}
            end)):catch(function(a1) -- Line: 38; upvalues: v (val)
                return {ok = false, request = v, err = a1}
            end)):andThen(function(a1)
                -- Line: 41
                -- upvalues: u9 (upval), i (val), a2 (upval), u10 (upval), u2 (upval), a1_2 (val)
                u9[i] = a1
                a2.onResult(a1)

                u10 = u10 + 1

                if u10 == u2 then
                    a1_2(u9)
                end
            end)
        end
    end))
end