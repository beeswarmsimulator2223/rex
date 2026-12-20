-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageGate.PageGate.PageGate
-- Decompile time: 1.36 ms

local v1 = game:DefineFastFlag("EnablePLTPrefetchCallbacks", false)
local resolveEnumItem = require(script.Parent.resolveEnumItem)
local signalWith = require(script.Parent.signalWith)
local v2 = {
    FFlagEnablePLTPrefetchCallbacks = v1,
    Page = {
        AvatarEditor = "AvatarEditor",
        Party = "Party",
        ExperienceDetail = "ExperienceDetail",
        AvatarMarketplace = "AvatarMarketplace",
    },
    Milestone = {
        Interactive = "Interactive",
        SurfaceMounted = "SurfaceMounted",
        FunctionallyReady = "FunctionallyReady",
        SurfaceReady = "SurfaceReady",
    },
}
local u19 = {}

function u19.isEnabled() -- Line: 28
    return game:GetEngineFeature("PageMilestoneSignalEnabled")
end

function u19.getService() -- Line: 31
    return game:GetService("AppLifecycleObserverService")
end

u19.resolveEnumItem = resolveEnumItem

function u19.defer(a1) -- Line: 35; types: a1: function
    task.defer(a1)
end

u19.warn = warn

function v2.signal(a1, a2) -- Line: 41; upvalues: signalWith (val), u19 (val); types: a1: string, a2: string
    signalWith(u19, a1, a2)
end

return v2