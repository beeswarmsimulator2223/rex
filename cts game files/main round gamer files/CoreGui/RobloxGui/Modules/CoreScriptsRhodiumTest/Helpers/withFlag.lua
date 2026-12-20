-- Script path: game:GetService("CoreGui").RobloxGui.Modules.CoreScriptsRhodiumTest.Helpers.withFlag
-- Decompile time: 0.40 ms

return function(a1, a2) -- Line: 18
    local v1 = game:SetFastFlagForTesting(a1, true)
    local success, err = pcall(a2)

    game:SetFastFlagForTesting(a1, v1)
    assert(success, (tostring(err)))
end