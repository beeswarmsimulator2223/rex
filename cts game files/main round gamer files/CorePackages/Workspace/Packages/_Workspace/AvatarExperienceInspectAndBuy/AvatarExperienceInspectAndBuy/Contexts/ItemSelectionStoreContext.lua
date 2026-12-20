-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Contexts.ItemSelectionStoreContext
-- Decompile time: 1.40 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local createItemSelectionStore = require(AvatarExperienceInspectAndBuy.Stores.createItemSelectionStore)
local u15 = React.createContext(nil)

return {
    Provider = function(a1) -- Line: 20; upvalues: React (val), createItemSelectionStore (val), u15 (val); types: a1: table
        return React.createElement(
            u15.Provider,
            {
                value = React.useMemo(
                    function() -- Line: 22; upvalues: createItemSelectionStore (upval)
                        return createItemSelectionStore()
                    end,
                    {}
                ),
            },
            a1.children
        )
    end,
    useItemSelectionStore = function() -- Line: 29; upvalues: React (val), u15 (val)
        local v1 = React.useContext(u15)

        if not v1 then
            error("useItemSelectionStore must be used within an ItemSelectionStoreProvider")
        end

        return v1
    end,
}