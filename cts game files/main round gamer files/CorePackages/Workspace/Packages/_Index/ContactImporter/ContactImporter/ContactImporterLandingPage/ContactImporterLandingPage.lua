-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactImporterLandingPage.ContactImporterLandingPage
-- Decompile time: 0.97 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local Parent = ContactImporter.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useBeginContactImporter = require(ContactImporter.Hooks.useBeginContactImporter)

return function() -- Line: 10; upvalues: useNavigation (val), useBeginContactImporter (val), React (val)
    local u11
    _, u11 = useBeginContactImporter({entryPoint = (useNavigation().getParam("extraProps") or {}).entryPoint})
    local v1 = {u11}
    local u17 = React.useCallback(
        function() -- Line: 17; upvalues: u11 (val)
            if u11 then
                u11()
            end
        end,
        v1
    )

    React.useEffect(
        function() -- Line: 23; upvalues: u17 (val)
            u17()
        end,
        {}
    )
end