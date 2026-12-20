-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.AbuseReportFormDataProvider
-- Decompile time: 3.00 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local AbuseReportFormDataContext = require(GenericAbuseReporting.Bedui.Provider.AbuseReportFormDataContext)
local FFlagAddThumbnailSelectorReport = (require(Parent.SharedFlags)).FFlagAddThumbnailSelectorReport

return function(a1)
    -- Line: 19
    -- upvalues: React (val), AbuseReportFormDataContext (val), FFlagAddThumbnailSelectorReport (val)
    -- types: a1: table
    local v1, u5 = React.useState({})
    local v2, u10 = React.useState({})

    return React.createElement(
        AbuseReportFormDataContext.Provider,
        {
            value = {
                formData = v1,
                updateForm = React.useCallback(
                    function(a1, a2) -- Line: 23; upvalues: u5 (val); types: a1: string, a2: string
                        u5(function(a1_2) -- Line: 24; upvalues: a1 (val), a2 (val)
                            local v1 = table.clone(a1_2)
                            v1[a1] = a2

                            return v1
                        end)
                    end,
                    {}
                ),
                custom = a1.custom,
                additionalReportTags = if not FFlagAddThumbnailSelectorReport then nil else v2,
                updateAdditionalReportTags = if not FFlagAddThumbnailSelectorReport then
                    nil
                else
                    (React.useCallback(
                        function(a1, a2) -- Line: 31; upvalues: u10 (val); types: a1: string
                            u10(function(a1_2) -- Line: 32; upvalues: a1 (val), a2 (val)
                                local v1 = table.clone(a1_2)
                                v1[a1] = a2

                                return v1
                            end)
                        end,
                        {}
                    )),
            },
        },
        a1.children
    )
end