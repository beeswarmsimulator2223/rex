-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiProvider
-- Decompile time: 4.80 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AbuseReportBeduiContext = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiContext)
local AbuseReportBeduiContextStatus = (require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)).AbuseReportBeduiContextStatus
local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local fetchBeduiData = require(GenericAbuseReporting.Bedui.Provider.fetchBeduiData)
local validateBeduiData = require(GenericAbuseReporting.Bedui.Provider.validateBeduiData)

return function(a1)
    -- Line: 36
    -- upvalues: React (val), AbuseReportBeduiContextStatus (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: fetchBeduiData (val), validateBeduiData (val), AbuseVector (val), AbuseReportBeduiContext (val)
    -- types: a1: table
    local v1, u7 = React.useState({status = AbuseReportBeduiContextStatus.Loading})
    local u10 = useRoactService(RoactNetworking)
    local useEffect = React.useEffect
    local v2 = {a1.abuseVector}

    useEffect(
        function()
            -- Line: 42
            -- upvalues: fetchBeduiData (upval), u10 (val), a1 (val), validateBeduiData (upval), AbuseVector (upval)
            -- upvalues: u7 (val), AbuseReportBeduiContextStatus (upval)
            ((fetchBeduiData(u10, a1.abuseVector)):andThen(function(a1)
                -- Line: 44
                -- upvalues: validateBeduiData (upval), fetchBeduiData (upval), u10 (upval), AbuseVector (upval)
                -- upvalues: u7 (upval), AbuseReportBeduiContextStatus (upval)
                local v1, v2 = validateBeduiData(a1.responseBody)

                if v1 then
                    u7({
                        status = AbuseReportBeduiContextStatus.Success,
                        beduiData = a1.responseBody,
                    })
                    return
                end

                warn("Invalid Bedui data:", v2)

                ;((fetchBeduiData(u10, AbuseVector.Common)):andThen(function(a1)
                    -- Line: 50
                    -- upvalues: validateBeduiData (upval), u7 (upval), AbuseReportBeduiContextStatus (upval)
                    local v1, v2 = validateBeduiData(a1.responseBody)

                    if v1 then
                        u7({
                            status = AbuseReportBeduiContextStatus.Success,
                            beduiData = a1.responseBody,
                        })
                        return
                    end

                    warn("Invalid Bedui common data:", v2)
                    u7({status = AbuseReportBeduiContextStatus.Error, error = v2})
                end)):catch(function(a1) -- Line: 66; upvalues: u7 (upval), AbuseReportBeduiContextStatus (upval)
                    warn("Failed to get Bedui common data")
                    u7({status = AbuseReportBeduiContextStatus.Error, error = a1})
                end)
            end)):catch(function(a1) -- Line: 80; upvalues: u7 (upval), AbuseReportBeduiContextStatus (upval)
                warn("Failed to get Bedui data")
                u7({status = AbuseReportBeduiContextStatus.Error, error = a1})
            end)
        end,
        v2
    )

    return React.createElement(
        AbuseReportBeduiContext.Provider,
        {value = v1},
        a1.children
    )
end