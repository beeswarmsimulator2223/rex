-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.TestHelpers.withInt
-- Decompile time: 0.47 ms

return function(a1, a2, a3) -- Line: 4
    local v1 = game:SetFastIntForTesting(a1, a2)
    local success, err = pcall(a3)

    game:SetFastIntForTesting(a1, v1)

    if not success then
        error(err)
    end
end