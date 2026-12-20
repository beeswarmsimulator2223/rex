-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.buildUIVisibility
-- Decompile time: 2.36 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagReportBuildUIVisibility = require(BuildExperience.Flags.FFlagReportBuildUIVisibility)
local EngineFeature = game:GetEngineFeature("SSMetabuiLua")

local function getSafetyService() -- Line: 6
    local success, err = pcall(function() -- Line: 7
        return game:GetService("SafetyService")
    end)

    if success then
        return err
    end

    return nil
end

local function createBuildUIVisibility(a1) -- Line: 17
    local u1 = 0
    return {
        acquire = function() -- Line: 20; upvalues: u1 (ref), a1 (val)
            u1 = u1 + 1

            if u1 == 1 and a1 ~= nil then
                pcall(function() -- Line: 26; upvalues: a1 (upval)
                    a1:ReportBuildUIOpen()
                end)
            end
        end,
        release = function() -- Line: 31; upvalues: u1 (ref), a1 (val)
            if u1 == 0 then
                return
            end

            u1 = u1 - 1

            if u1 == 0 and a1 ~= nil then
                pcall(function() -- Line: 41; upvalues: a1 (upval)
                    a1:ReportBuildUIClose()
                end)
            end
        end,
        getOpenPanelCountForTests = function() -- Line: 46; upvalues: u1 (ref)
            return u1
        end,
    }
end

if not FFlagReportBuildUIVisibility or not EngineFeature then
    v1 = nil
else
    local success, err = pcall(function() -- Line: 7
        return game:GetService("SafetyService")
    end)
    v1 = if not success then nil else err
end

local v2 = createBuildUIVisibility(v1)

return {
    acquire = v2.acquire,
    release = v2.release,
    getOpenPanelCountForTests = v2.getOpenPanelCountForTests,
    createForTests = createBuildUIVisibility,
}