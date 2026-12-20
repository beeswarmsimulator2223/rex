-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Utils.authTimingUtil
-- Decompile time: 2.70 ms

local HttpService = game:GetService("HttpService")
local u7 = HttpService:GenerateGUID()
local u8 = nil
local u10 = os.clock()

local function getLandingPageTiming() -- Line: 12; upvalues: u8 (ref), u10 (ref), u7 (val)
    local v1 = os.clock()

    if not u8 then
        return nil
    end

    local v2 = v1 - u10

    return {app_session = u7, landing_page_session = u8, duration = v2}
end

return {
    landingPageLoadStart = function() -- Line: 32; upvalues: u8 (ref), HttpService (val), u10 (ref)
        u8 = HttpService:GenerateGUID()
        u10 = os.clock()
    end,
    landingPageLoadFinish = function() -- Line: 41; upvalues: u8 (ref), u10 (ref), u7 (val)
        local v1
        local v2 = os.clock()

        if u8 then
            local v3 = v2 - u10
            v1 = {app_session = u7, landing_page_session = u8, duration = v3}
        else
            v1 = nil
        end

        u8 = nil

        return v1
    end,
}