-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.getModalShownEventData
-- Decompile time: 0.40 ms

return function(a1, a2, a3, a4, a5) -- Line: 1; types: a1: string, a2: string?, a3: string, a4: string, a5: string?
    local v1 = a3

    if a2 then
        v1 = a2 .. v1
    end

    return {
        purchase_event_type = "ViewShown",
        purchase_flow_uuid = a1,
        purchase_flow = v1,
        view_name = a4,
        event_metadata = a5,
    }
end