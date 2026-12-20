-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Utils.useTestId
-- Decompile time: 2.43 ms

local Parent = (script:FindFirstAncestor("RecycledInlineLayout")).Parent
local CollectionService = game:GetService("CollectionService")
local React = require(Parent.React)

return function(a1, a2, a3) -- Line: 17; upvalues: React (val), CollectionService (val); types: a2: table
    React.useLayoutEffect(function()
        -- Line: 22
        -- upvalues: a3 (val), React (upval), a1 (val), a2 (val), CollectionService (upval)
        local v1
        local u12 = {}

        local function apply(a1)
            -- Line: 29
            -- upvalues: a2 (upval), u12 (val), CollectionService (upval)
            -- types: a1: table
            local current, id
            local v1 = nil
            local v2 = nil
            local v3 = a1

            for i, j in a2, v1, v2 do
                current = j.current
                id = if v3.count == nil then
                    v3.id
                else
                    if not (i <= v3.count) then nil else v3.id

                if current ~= nil and u12[current] ~= id then
                    if u12[current] ~= nil then
                        CollectionService:RemoveTag(current, "data-testid=" .. u12[current])
                    end

                    u12[current] = id

                    if id ~= nil then
                        CollectionService:AddTag(current, "data-testid=" .. id)
                    end
                end
            end
        end

        apply(
            (if a3 == nil then a1:map(function(a1) -- Line: 25; types: a1: string?
                return {id = a1}
            end) else React.joinBindings({id = a1, count = a3})):getValue()
        )

        local u24 = React.__subscribeToBinding(v1, apply)

        return function() -- Line: 46; upvalues: u24 (val), u12 (val), CollectionService (upval)
            local v1, v2
            u24()

            for i, j in u12 do
                v1 = CollectionService
                v2 = "data-testid=" .. j

                v1:RemoveTag(i, v2)
            end
        end
    end)
end