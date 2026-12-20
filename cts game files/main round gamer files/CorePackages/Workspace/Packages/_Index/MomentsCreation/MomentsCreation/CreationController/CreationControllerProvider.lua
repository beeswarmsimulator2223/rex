-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.CreationController.CreationControllerProvider
-- Decompile time: 0.90 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local CreationControllerContext = require(MomentsCreation.CreationController.CreationControllerContext)
local createCreationController = require(MomentsCreation.CreationController.createCreationController)
local GetCreationFlowStore = require(MomentsCreation.Stores.GetCreationFlowStore)

require(MomentsCreation.Types.CreationFlowTypes)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), createCreationController (val), GetCreationFlowStore (val)
    -- upvalues: CreationControllerContext (val)
    -- types: a1: table
    local host = a1.host
    local excludeGallery = a1.excludeGallery
    local initialAvatarMoment = a1.initialAvatarMoment

    return React.createElement(
        CreationControllerContext.Provider,
        {
            value = React.useMemo(
                function()
                    -- Line: 30
                    -- upvalues: createCreationController (upval), GetCreationFlowStore (upval), host (val)
                    -- upvalues: excludeGallery (val), initialAvatarMoment (val)
                    return createCreationController({
                        store = GetCreationFlowStore(false),
                        host = host,
                        excludeGallery = excludeGallery,
                        initialAvatarMoment = initialAvatarMoment,
                    })
                end,
                {host, excludeGallery, initialAvatarMoment}
            ),
        },
        a1.children
    )
end