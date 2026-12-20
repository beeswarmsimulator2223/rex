-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.LocalizationKeys.LocalizationKeysProvider
-- Decompile time: 2.50 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local LocalizationKeysContext = require(GenericAbuseReporting.LocalizationKeys.LocalizationKeysContext)
local DefaultLocalizationKeys = require(GenericAbuseReporting.LocalizationKeys.DefaultLocalizationKeys)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), DefaultLocalizationKeys (val), LocalizationKeysContext (val)
    -- types: a1: table
    return React.createElement(
        LocalizationKeysContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 26; upvalues: a1 (val), DefaultLocalizationKeys (upval)
                    local localizationKeys = a1.localizationKeys
                    local v1 = {}
                    local formTitle = localizationKeys and localizationKeys.formTitle
                        or DefaultLocalizationKeys.formTitle
                    v1.formTitle = formTitle
                    local formSubmit = localizationKeys and localizationKeys.formSubmit
                        or DefaultLocalizationKeys.formSubmit
                    v1.formSubmit = formSubmit
                    local completeTitle = localizationKeys and localizationKeys.completeTitle
                        or DefaultLocalizationKeys.completeTitle
                    v1.completeTitle = completeTitle
                    local completeDescription = localizationKeys and localizationKeys.completeDescription
                        or DefaultLocalizationKeys.completeDescription
                    v1.completeDescription = completeDescription
                    local completeClose = localizationKeys and localizationKeys.completeClose
                        or DefaultLocalizationKeys.completeClose
                    v1.completeClose = completeClose
                    local failedTitle = localizationKeys and localizationKeys.failedTitle
                        or DefaultLocalizationKeys.failedTitle
                    v1.failedTitle = failedTitle
                    local failedDescription = localizationKeys and localizationKeys.failedDescription
                        or DefaultLocalizationKeys.failedDescription
                    v1.failedDescription = failedDescription
                    local failedClose = localizationKeys and localizationKeys.failedClose
                        or DefaultLocalizationKeys.failedClose
                    v1.failedClose = failedClose

                    return v1
                end,
                {a1.localizationKeys}
            ),
        },
        a1.children
    )
end