-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.getPromptQueueViewKey
-- Decompile time: 1.64 ms

require(script.Parent.PromptQueueUiTypes)
return function(a1) -- Line: 9
    if a1 == nil then
        return ""
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in a1.items, v2, v3 do
        table.insert(v1, (("%*:%*:%*:%*:%*"):format(j.id, j.attachmentCount or 0, j.isPinned == true, j.isPending == true, j.text)))
    end

    if v4.paused ~= nil then
        table.insert(v1, (("paused=%*"):format(v4.paused.reason or "yes")))
    end

    if v4.isDispatching == true then
        table.insert(v1, "dispatching")
    end

    if v4.notice ~= nil then
        table.insert(v1, (("notice=%*"):format(v4.notice)))
    end

    if v4.busy ~= nil then
        table.insert(v1, (("busy=%*:%*"):format(v4.busy.kind, v4.busy.itemId or "")))
    end

    return table.concat(v1, "\n")
end