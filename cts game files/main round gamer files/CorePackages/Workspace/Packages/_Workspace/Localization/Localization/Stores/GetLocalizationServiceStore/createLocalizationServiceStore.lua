-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.Stores.GetLocalizationServiceStore.createLocalizationServiceStore
-- Decompile time: 1.85 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = (script:FindFirstAncestor("Localization")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 12; upvalues: Signals (val), LocalizationService (val)
    local u0 = {}
    local v1, u6 = Signals.createSignal(LocalizationService.RobloxLocaleId)
    local PropertyChangedSignal = LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")
    u0.robloxLocaleId = PropertyChangedSignal:Connect(function()
        -- Line: 16
        -- upvalues: u6 (val), LocalizationService (upval)
        u6(LocalizationService.RobloxLocaleId)
    end)

    return {
        getRobloxLocaleId = v1,
        cleanUp = function() -- Line: 23; upvalues: u0 (ref)
            for i, j in u0 do
                j:Disconnect()
            end

            u0 = {}
        end,
    }
end