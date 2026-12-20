-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.JoinLifecycle.scheduleFallback
-- Decompile time: 0.89 ms

return function(a1, a2) -- Line: 7; types: a1: number, a2: function
    local function guardedCallback() -- Line: 11; upvalues: a2 (val)
        if not game:IsLoaded() then
            return
        end

        a2()
    end

    if game:IsLoaded() then
        task.delay(a1, guardedCallback)
        return
    end

    game.Loaded:Once(function() -- Line: 26; upvalues: a1 (val), guardedCallback (val)
        task.delay(a1, guardedCallback)
    end)
end