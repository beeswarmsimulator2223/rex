-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiPoolLayoutStoreWiring
-- Decompile time: 1.30 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local CollectionViews = require(Parent.CollectionViews)
local SduiPoolStore = (require(Parent.SduiCoreSystem)).SduiPoolStore

return function(a1) -- Line: 18; upvalues: React (val), CollectionViews (val), SduiPoolStore (val); types: a1: table
    local u5 = React.useContext(CollectionViews.CollectionLayoutStoreContext)
    local useEffect = React.useEffect
    local v1 = {a1.configKey, u5}

    useEffect(
        function() -- Line: 20; upvalues: u5 (val), SduiPoolStore (upval), a1 (val)
            if u5 == nil then
                return
            end

            local u5_2 = SduiPoolStore.getSduiPoolStore(a1.configKey)
            u5_2.setLayoutStore(u5)

            return function() -- Line: 26; upvalues: u5_2 (val)
                u5_2.setLayoutStore(nil)
            end
        end,
        v1
    )

    return nil
end