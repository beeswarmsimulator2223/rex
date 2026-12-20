-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Stores.createSplitPanePreference
-- Decompile time: 2.00 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local Signals = require(Parent.Signals)
local MockableProxyServices = require(Parent.MockableProxyServices)

return function() -- Line: 9; upvalues: MockableProxyServices (val), Signals (val)
    local AppStorageService = MockableProxyServices.AppStorageService
    local u5, u6 = Signals.createSignal(nil)
    local u7 = false
    local u8 = false

    local function persist(a1) -- Line: 15; upvalues: AppStorageService (val); types: a1: boolean
        pcall(function() -- Line: 16; upvalues: AppStorageService (upval), a1 (val)
            AppStorageService:SetItem("SplitPaneCollapsedPreference", (tostring(a1)))
            AppStorageService:Flush()
        end)
    end

    pcall(function() -- Line: 22; upvalues: AppStorageService (val), u7 (ref), u8 (ref), u5 (val), u6 (val)
        AppStorageService:WhenLoaded(function()
            -- Line: 23
            -- upvalues: u7 (upval), u8 (upval), u5 (upval), AppStorageService (upval), u6 (upval)
            u7 = true

            if u8 then
                local u4 = u5(false)
                pcall(function() -- Line: 16; upvalues: AppStorageService (upval), u4 (val)
                    AppStorageService:SetItem("SplitPaneCollapsedPreference", (tostring(u4)))
                    AppStorageService:Flush()
                end)

                return
            end

            local success_2, err = pcall(function() -- Line: 30; upvalues: AppStorageService (upval)
                return AppStorageService:GetItem("SplitPaneCollapsedPreference")
            end)

            if success_2 then
                if err == "true" or err == "false" then
                    u6(err == "true")
                end
            end
        end)
    end)

    return u5,
        function(a1)
            -- Line: 40
            -- upvalues: u8 (ref), u6 (val), u7 (ref), AppStorageService (val)
            -- types: a1: boolean
            u8 = true
            u6(a1)

            if u7 then
                pcall(function() -- Line: 16; upvalues: AppStorageService (upval), a1 (val)
                    AppStorageService:SetItem("SplitPaneCollapsedPreference", (tostring(a1)))
                    AppStorageService:Flush()
                end)
            end
        end
end