-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageGate.PageGate.signalWith
-- Decompile time: 1.03 ms

return function(a1, a2, a3) -- Line: 14; types: a1: table, a2: string, a3: string
    a1.defer(function() -- Line: 17; upvalues: a1 (val), a2 (val), a3 (val)
        if not a1.isEnabled() then
            return
        end

        local success, err = pcall(a1.getService)

        if success and err ~= nil then
            local v1 = a1.resolveEnumItem("PageType", a2)
            local v2 = a1.resolveEnumItem("PageMilestoneType", a3)

            if v1 ~= nil and v2 ~= nil then
                err:TriggerOnPageMilestone(v1, v2)
                return
            end

            a1.warn((("PageGate.signal: no enum for page \"%*\" / milestone \"%*\""):format(a2, a3)))
        end
    end)
end