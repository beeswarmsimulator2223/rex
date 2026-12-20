-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCardEmphasis.createChatCardEmphasisStore
-- Decompile time: 4.61 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Signals = require(Parent.Signals)

require(script.Parent.ChatCardEmphasisPositionContext)

local function outranks(a1, a2) -- Line: 21; types: a1: table, a2: table
    if a1.priority ~= a2.priority then
        return a2.priority < a1.priority
    end

    local position = a1.position
    local position_2 = a2.position

    if position ~= nil and position_2 ~= nil then
        if position.messageOrder ~= position_2.messageOrder then
            return position_2.messageOrder < position.messageOrder
        end

        if position.segmentOrder ~= position_2.segmentOrder then
            return position_2.segmentOrder < position.segmentOrder
        end

        return position_2.childOrder < position.childOrder
    end

    return a2.order < a1.order
end

return function() -- Line: 38; upvalues: Signals (val), outranks (val)
    local u3, u4 = Signals.createSignal({})
    local v1 = Signals.createComputed(function(a1) -- Line: 41; upvalues: u3 (val), outranks (upval)
        local v1 = nil
        local v2 = nil

        for i, j in u3(a1) do
            if v2 == nil or outranks(j, v2) then
                v1 = i
                v2 = j
            end
        end

        return v1
    end)

    return {
        register = function(a1, a2, a3, a4) -- Line: 53; upvalues: u4 (val); types: a2: number, a3: number
            local u4_2 = {priority = a2, order = a3}
            u4_2.position = a4 or {segmentOrder = 0, childOrder = 0, messageOrder = a3}

            u4(function(a1_2) -- Line: 59; upvalues: a1 (val), u4_2 (val)
                local v1 = table.clone(a1_2)
                v1[a1] = u4_2

                return v1
            end)
        end,
        unregister = function(a1) -- Line: 66; upvalues: u4 (val)
            u4(function(a1_2) -- Line: 67; upvalues: a1 (val)
                if a1_2[a1] == nil then
                    return a1_2
                end

                local v1 = table.clone(a1_2)
                v1[a1] = nil

                return v1
            end)
        end,
        getEmphasizedKey = v1,
    }
end