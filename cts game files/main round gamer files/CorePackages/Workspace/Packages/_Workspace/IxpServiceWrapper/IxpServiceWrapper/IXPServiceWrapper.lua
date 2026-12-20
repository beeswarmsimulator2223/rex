-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.IxpServiceWrapper.IxpServiceWrapper.IXPServiceWrapper
-- Decompile time: 4.15 ms

local RunService = game:GetService("RunService")
local IXPService = game:GetService("IXPService")

return {
    InitializeAsync = function(a1, a2, a3) -- Line: 30; upvalues: RunService (val), IXPService (val)
        local success, err = pcall(function()
            -- Line: 31
            -- upvalues: RunService (upval), IXPService (upval), a3 (val), a2 (val)
            if RunService:IsStudio() then
                IXPService:ClearUserLayers()
            end

            IXPService:RegisterUserLayers(a3)
            IXPService:InitializeUserLayers(a2)

            local UserLayerLoadingStatus = IXPService:GetUserLayerLoadingStatus()

            while true do
                if UserLayerLoadingStatus == Enum.IXPLoadingStatus.None then
                    IXPService.OnUserLayerLoadingStatusChanged:Wait()

                    UserLayerLoadingStatus = IXPService:GetUserLayerLoadingStatus()
                    continue
                end

                if UserLayerLoadingStatus ~= Enum.IXPLoadingStatus.Pending then
                    break
                end

                IXPService.OnUserLayerLoadingStatusChanged:Wait()

                UserLayerLoadingStatus = IXPService:GetUserLayerLoadingStatus()
            end

            return UserLayerLoadingStatus
        end)
        return success, err
    end,
    WaitForInitialization = function(a1) -- Line: 55; upvalues: IXPService (val)
        local UserLayerLoadingStatus = IXPService:GetUserLayerLoadingStatus()

        while true do
            if UserLayerLoadingStatus == Enum.IXPLoadingStatus.None then
                IXPService.OnUserLayerLoadingStatusChanged:Wait()

                UserLayerLoadingStatus = IXPService:GetUserLayerLoadingStatus()
                continue
            end

            if UserLayerLoadingStatus ~= Enum.IXPLoadingStatus.Pending then
                break
            end

            IXPService.OnUserLayerLoadingStatusChanged:Wait()

            UserLayerLoadingStatus = IXPService:GetUserLayerLoadingStatus()
        end

        return UserLayerLoadingStatus
    end,
    GetLayerData = function(a1, a2) -- Line: 73; upvalues: IXPService (val)
        local success, err = pcall(function() -- Line: 74; upvalues: IXPService (upval), a2 (val)
            return IXPService:GetUserLayerVariables(a2)
        end)
        return success and err or nil
    end,
    GetBTIDLayerData = function(a1, a2) -- Line: 89; upvalues: IXPService (val)
        local success, err = pcall(function() -- Line: 90; upvalues: IXPService (upval), a2 (val)
            return IXPService:GetBrowserTrackerLayerVariables(a2)
        end)
        return success and err or nil
    end,
    LogUserLayerExposure = function(a1, a2) -- Line: 102; upvalues: IXPService (val)
        pcall(function() -- Line: 103; upvalues: IXPService (upval), a2 (val)
            IXPService:LogUserLayerExposure(a2)
        end)
    end,
    LogBrowserTrackerLayerExposure = function(a1, a2) -- Line: 113; upvalues: IXPService (val)
        pcall(function() -- Line: 114; upvalues: IXPService (upval), a2 (val)
            IXPService:LogBrowserTrackerLayerExposure(a2)
        end)
    end,
    LogFlagLinkedUserLayerExposure = function(a1, a2) -- Line: 124; upvalues: IXPService (val)
        if game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
            pcall(function() -- Line: 126; upvalues: IXPService (upval), a2 (val)
                IXPService:LogFlagLinkedUserLayerExposure(a2)
            end)
        end
    end,
}