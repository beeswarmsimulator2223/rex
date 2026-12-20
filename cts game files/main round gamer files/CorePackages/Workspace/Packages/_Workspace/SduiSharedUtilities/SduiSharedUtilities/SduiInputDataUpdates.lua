-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiInputDataUpdates
-- Decompile time: 3.27 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)

return {
    findInputData = function(a1, a2) -- Line: 15; upvalues: getSduiApiStore (val); types: a1: string, a2: function
        local u2 = nil
        ;(getSduiApiStore()).forEachInputData(
            a1,
            function(a1, a2_2) -- Line: 17; upvalues: a2 (val), u2 (ref)
                if not a2(a2_2) then
                    return false
                end

                u2 = a2_2

                return true
            end
        )

        return u2
    end,
    updateInputDataField = function(a1, a2, a3, a4)
        -- Line: 30
        -- upvalues: getSduiApiStore (val)
        -- types: a1: string, a2: function, a3: string, a4: function
        local u5 = getSduiApiStore()
        local u6 = false

        u5.forEachInputData(
            a1,
            function(a1_2, a2_2) -- Line: 38; upvalues: a2 (val), a3 (val), u6 (ref), u5 (val), a1 (val), a4 (val)
                if not a2(a2_2) then
                    return false
                end

                local v1 = a2_2[a3]

                if v1 ~= nil then
                    u6 = u5.setInputDataField(a1, a1_2, a3, a4(v1))
                end

                return true
            end
        )

        return u6
    end,
}