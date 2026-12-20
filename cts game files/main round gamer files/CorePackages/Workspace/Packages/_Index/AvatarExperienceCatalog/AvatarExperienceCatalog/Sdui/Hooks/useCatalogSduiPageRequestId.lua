-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.Hooks.useCatalogSduiPageRequestId
-- Decompile time: 1.57 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local CatalogSduiPageContext = require(AvatarExperienceCatalog.Sdui.CatalogSduiPageContext)
local GetCatalogPageRequestIdStore = require(AvatarExperienceCatalog.Stores.GetCatalogPageRequestIdStore)

return function()
    -- Line: 23
    -- upvalues: React (val), CatalogSduiPageContext (val), GetCatalogPageRequestIdStore (val), useSignalState (val)
    local v1 = React.useContext(CatalogSduiPageContext)
    local identifier = if not v1 then nil else v1.identifier
    local u8 = GetCatalogPageRequestIdStore(false)
    local v2 = (useSignalState(u8.getPageRequestIdMap))[identifier or ""]
    local v3 = {identifier, u8}

    React.useEffect(
        function() -- Line: 29; upvalues: identifier (val), u8 (val)
            if identifier ~= nil then
                u8.getOrCreatePageRequestId(identifier)
            end
        end,
        v3
    )

    return identifier, v2
end