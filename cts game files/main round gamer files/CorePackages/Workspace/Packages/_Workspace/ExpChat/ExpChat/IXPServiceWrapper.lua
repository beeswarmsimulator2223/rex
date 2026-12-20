-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.IXPServiceWrapper
-- Decompile time: 2.92 ms

local RunService = game:GetService("RunService")
local IXPService = game:GetService("IXPService")

game:DefineFastFlag("IXPServiceWrapperWaitRefactor", false)

local function v1() -- Line: 17
    return game:GetFastFlag("IXPServiceWrapperWaitRefactor")
end

return {
    InitializeAsync = function(a1, a2, a3) -- Line: 35; upvalues: RunService (val), IXPService (val)
        local success, err = pcall(function()
            -- Line: 36
            -- upvalues: RunService (upval), IXPService (upval), a3 (val), a2 (val), a1 (val)
            if RunService:IsStudio() then
                IXPService:ClearUserLayers()
            end

            IXPService:RegisterUserLayers(a3)
            IXPService:InitializeUserLayers(a2)

            if game:GetFastFlag("IXPServiceWrapperWaitRefactor") then
                return a1:WaitForInitialization()
            end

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
    WaitForInitialization = function(a1) -- Line: 64; upvalues: IXPService (val)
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
    GetLayerData = function(a1, a2) -- Line: 82; upvalues: IXPService (val)
        local success, err = pcall(function() -- Line: 83; upvalues: IXPService (upval), a2 (val)
            return IXPService:GetUserLayerVariables(a2)
        end)
        return success and err or nil
    end,
    LogUserLayerExposure = function(a1, a2) -- Line: 95; upvalues: IXPService (val)
        pcall(function() -- Line: 96; upvalues: IXPService (upval), a2 (val)
            IXPService:LogUserLayerExposure(a2)
        end)
    end,
    LogBrowserTrackerLayerExposure = function(a1, a2) -- Line: 106; upvalues: IXPService (val)
        pcall(function() -- Line: 107; upvalues: IXPService (upval), a2 (val)
            IXPService:LogBrowserTrackerLayerExposure(a2)
        end)
    end,
}