-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.publishMomentWithTags
-- Decompile time: 1.67 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsTypes)

local isStudio = require(Parent.MomentsCommon.isStudio)
local createMoment = require(MomentsCreation.Upload.createMoment)
local getTagsForMoment = require(MomentsCreation.Utils.getTagsForMoment)
local makeMomentMetadata = require(MomentsCreation.Utils.makeMomentMetadata)
local makeRegistrationInfo = require(MomentsCreation.Utils.makeRegistrationInfo)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 16
    -- upvalues: isStudio (val), makeMomentMetadata (val), makeRegistrationInfo (val), getTagsForMoment (val)
    -- upvalues: createMoment (val)
    -- types: a3: string, a4: string?, a5: number?, a6: boolean?, a7: function?
    if isStudio() then
        print((("[moments-creation] dev publish (not uploaded): \"%*\""):format(a3)))
        return false
    end

    local u23 = makeMomentMetadata(a1, a3, a2, a5, a6)
    local u30 = makeRegistrationInfo(a1, u23, getTagsForMoment(u23))

    task.spawn(function()
        -- Line: 37
        -- upvalues: createMoment (upval), a1 (val), u23 (val), u30 (val), a4 (val), a7 (val)
        if not createMoment(a1, u23, u30, a4) and a7 ~= nil then
            task.defer(function() -- Line: 42; upvalues: a7 (upval)
                a7()
            end)
        end
    end)

    return true
end