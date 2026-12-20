-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DebugPanel.DebugPanel.AnalyticsFeedNoopShim
-- Decompile time: 0.91 ms

local function u0() -- Line: 11
end

local function noopRule(a1) -- Line: 17
    return nil
end

local function noopRuleFactory(...) -- Line: 20; upvalues: noopRule (val)
    return noopRule
end

local v1 = {
    fromEventName = noopRuleFactory,
    fromCtx = noopRuleFactory,
    fromField = noopRuleFactory,
    fromEnum = noopRuleFactory,
    eventNameAsLabel = noopRuleFactory,
    fixed = noopRuleFactory,
    walk = function(a1, a2) -- Line: 31
        return nil
    end,
}

local function noopFormatter(a1, a2, a3) -- Line: 36
    return nil
end

local v2 = {
    enumLabel = function(a1) -- Line: 39; upvalues: noopFormatter (val)
        return noopFormatter
    end,
    invertEnum = function(a1) -- Line: 45
        return {}
    end,
}

local function noopPreview(a1) -- Line: 50
    return nil
end

local function noopPreviewFactory(a1) -- Line: 53; upvalues: noopPreview (val)
    return noopPreview
end

local v3 = {
    rbxthumb = noopPreviewFactory,
    fromInstance = noopPreviewFactory,
    chain = noopPreviewFactory,
    isPlausibleId = function(a1) -- Line: 61
        return false
    end,
}

return {
    register = function(a1) -- Line: 12; upvalues: u0 (val)
        return u0
    end,
    notify = function(a1) -- Line: 15
    end,
    Resolvers = v1,
    Formatters = v2,
    Previews = v3,
}