-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.JoinLifecycle.schedulePrefetchDelay
-- Decompile time: 0.52 ms

return function(a1, a2) -- Line: 4; types: a1: number, a2: function
    task.delay(
        a1,
        function() -- Line: 5; upvalues: a2 (val)
            if not game:IsLoaded() then
                return
            end

            a2()
        end
    )
end