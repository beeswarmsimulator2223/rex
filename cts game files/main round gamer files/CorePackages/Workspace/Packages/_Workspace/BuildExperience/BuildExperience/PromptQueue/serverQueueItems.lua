-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.serverQueueItems
-- Decompile time: 2.09 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
require(Parent.DataHydration.CreatorAgentChat)
require(script.Parent.PromptQueueTypes)

local u15 = {}

function u15.toQueueItem(a1, a2) -- Line: 32; types: a1: table, a2: number?
    if a1.images ~= nil and #a1.images > 0 then
        for i, j in a1.images do
            table.insert(
                {},
                {uri = j.uri}
            )
        end
    end

    local v1 = nil

    if a1.resources ~= nil and #a1.resources > 0 then
        v1 = table.clone(a1.resources)
    end

    return {
        id = a1.id,
        text = a1.text or "",
        images = nil,
        resourceAttachments = v1,
        createdAtMs = a2 or 0,
    }
end

function u15.toQueueItems(a1) -- Line: 53; upvalues: u15 (val); types: a1: table
    local addedAt, toQueueItem
    local v1 = {}

    for i, j in a1 do
        toQueueItem = u15.toQueueItem
        addedAt = j.addedAt

        table.insert(v1, (toQueueItem(j, addedAt)))
    end

    return v1
end

function u15.toNewItem(a1, a2, a3, a4) -- Line: 62; types: a1: string, a2: table, a3: table, a4: string?
    local v1 = {}

    for i, j in a2 do
        table.insert(
            v1,
            {uri = j.uri}
        )
    end

    return {
        id = a4,
        text = a1,
        resources = if not (#a3 > 0) then nil else table.clone(a3),
        images = if not (#v1 > 0) then nil else v1,
        clientCopy = {images = a2, resourceAttachments = a3},
    }
end

function u15.countAttachments(a1) -- Line: 83; types: a1: table
    return (if a1.images == nil then 0 else #a1.images)
        + (if a1.resources == nil then 0 else #a1.resources)
end

return u15