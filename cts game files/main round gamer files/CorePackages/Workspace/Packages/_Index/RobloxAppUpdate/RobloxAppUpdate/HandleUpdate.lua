-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppUpdate.RobloxAppUpdate.HandleUpdate
-- Decompile time: 2.16 ms

local RobloxAppUpdate = script:FindFirstAncestor("RobloxAppUpdate")
local Parent = RobloxAppUpdate.Parent

require(RobloxAppUpdate.Types)

local Thunks = require(RobloxAppUpdate.Thunks)
local GetUpdateMessageType = Thunks.GetUpdateMessageType
local OpenCentralOverlayForUpdateRequiredPrompt = Thunks.OpenCentralOverlayForUpdateRequiredPrompt
local SetNetworkingErrorToast = (require(Parent.RobloxAppToastsRodux)).Thunks.SetNetworkingErrorToast

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 9
    -- upvalues: GetUpdateMessageType (val), OpenCentralOverlayForUpdateRequiredPrompt (val)
    -- upvalues: SetNetworkingErrorToast (val)
    -- types: a3: boolean, a5: string
    ((a1((GetUpdateMessageType(a2, a3, a4, a5)))):andThen(function(a1_2)
        -- Line: 18
        -- upvalues: a1 (val), OpenCentralOverlayForUpdateRequiredPrompt (upval), a2 (val), a6 (val)
        if a1_2 then
            a1(OpenCentralOverlayForUpdateRequiredPrompt(a2:canPerformBinaryUpdate(), false, a1_2))
            return
        end

        a6()
    end)):catch(function(a1_2) -- Line: 31; upvalues: a1 (val), SetNetworkingErrorToast (upval)
        warn(a1_2)

        a1(
            SetNetworkingErrorToast({HttpError = Enum.HttpError.OK})
        )
    end)
end