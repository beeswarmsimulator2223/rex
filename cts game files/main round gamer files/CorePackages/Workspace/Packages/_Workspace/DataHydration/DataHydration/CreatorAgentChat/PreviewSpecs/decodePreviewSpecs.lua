-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.PreviewSpecs.decodePreviewSpecs
-- Decompile time: 4.54 ms

local PreviewSpecsTypes = require(script.Parent.PreviewSpecsTypes)

local function optionalString(a1) -- Line: 9
    if typeof(a1) == "string" then
        return a1
    end

    return nil
end

local function decodePinned(a1) -- Line: 14; upvalues: PreviewSpecsTypes (val)
    if a1 ~= PreviewSpecsTypes.PreviewSpecPinned.Pr
        and a1 ~= PreviewSpecsTypes.PreviewSpecPinned.Hash then
        return nil
    end

    return a1
end

local function decodeItem(a1) -- Line: 21; upvalues: PreviewSpecsTypes (val)
    if typeof(a1) ~= "table" then
        return nil
    end

    local pr_number = a1.pr_number
    local override = a1.override

    if typeof(pr_number) == "number" and typeof(override) == "string" and override ~= "" then
        local v1 = {prNumber = pr_number}
        local title = a1.title
        v1.title = (if typeof(title) ~= "string" then nil else title) or ""
        v1.draft = a1.draft == true
        v1.override = override
        local published_at = a1.published_at
        v1.publishedAt = if typeof(published_at) ~= "string" then nil else published_at
        local status = a1.status
        v1.status = (if typeof(status) ~= "string" then nil else status)
            or PreviewSpecsTypes.PreviewSpecStatus.Unverified
        local pinned = a1.pinned
        v1.pinned = if pinned == PreviewSpecsTypes.PreviewSpecPinned.Pr then
            pinned
        else
            if pinned ~= PreviewSpecsTypes.PreviewSpecPinned.Hash then nil else pinned

        return v1
    end

    return nil
end

return function(a1) -- Line: 41; upvalues: decodeItem (val)
    local v1

    if typeof(a1) ~= "table" then
        error("preview-specs: response is not an object")
    end

    if a1.schema_version ~= 1 then
        error((("preview-specs: unsupported schema_version %*"):format((tostring(a1.schema_version)))))
    end

    if typeof(a1.items) ~= "table" then
        error("preview-specs: items is not an array")
    end

    local v2 = {}

    for i, v in ipairs(a1.items) do
        v1 = decodeItem(v)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    local v3 = {}
    local environment = a1.environment
    v3.environment = if typeof(environment) ~= "string" then nil else environment
    local agent = a1.agent
    v3.agent = if typeof(agent) ~= "string" then nil else agent
    local refreshed_at = a1.refreshed_at
    v3.refreshedAt = if typeof(refreshed_at) ~= "string" then nil else refreshed_at
    v3.items = v2

    return v3
end