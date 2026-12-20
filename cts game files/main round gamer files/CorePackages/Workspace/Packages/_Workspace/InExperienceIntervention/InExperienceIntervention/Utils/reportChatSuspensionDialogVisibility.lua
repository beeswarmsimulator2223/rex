-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Utils.reportChatSuspensionDialogVisibility
-- Decompile time: 0.84 ms

local EngineFeature = game:GetEngineFeature("SSUIMetaLua")
return function(a1) -- Line: 3; upvalues: EngineFeature (val); types: a1: boolean
    if EngineFeature then
        pcall(function() -- Line: 5; upvalues: a1 (val)
            local SafetyService = game:GetService("SafetyService")

            if a1 then
                SafetyService:ReportChatSuspensionDialogOpen()
                return
            end

            SafetyService:ReportChatSuspensionDialogClose()
        end)
    end
end