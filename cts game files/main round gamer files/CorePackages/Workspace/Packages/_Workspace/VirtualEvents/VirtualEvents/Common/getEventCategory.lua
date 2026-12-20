-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.getEventCategory
-- Decompile time: 0.91 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)

return function(a1) -- Line: 7
    local eventCategories = a1.eventCategories

    if eventCategories ~= nil and #eventCategories ~= 0 then
        for i, v in ipairs(eventCategories) do
            if v ~= nil and v.rank == 0 then
                return v.category
            end
        end

        return nil
    end

    return nil
end