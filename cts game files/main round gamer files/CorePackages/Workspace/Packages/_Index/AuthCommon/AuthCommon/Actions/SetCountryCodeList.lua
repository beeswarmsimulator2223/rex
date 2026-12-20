-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Actions.SetCountryCodeList
-- Decompile time: 0.32 ms

return require((script:FindFirstAncestor("AuthCommon")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 11
        return {countryCodeList = a1}
    end
)