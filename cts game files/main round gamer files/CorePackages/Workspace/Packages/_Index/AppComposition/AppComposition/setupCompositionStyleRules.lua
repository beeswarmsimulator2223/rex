-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition.setupCompositionStyleRules
-- Decompile time: 8.07 ms

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent

require(Parent.Foundation)

local Signals = require(Parent.Signals)
local CompositionConfig = require(AppComposition.CompositionConfig)
local AppCompositionEnums = require(AppComposition.AppCompositionEnums)
local CompositionTags = require(AppComposition.CompositionTags)
local getGlobalViewportBreakpoint = require(AppComposition.getGlobalViewportBreakpoint)
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local Display = require(Parent.Display)
local u36 = game:DefineFastFlag("LuaAppScaleDetailWidth", false)
local u42 = game:DefineFastFlag("LuaAppScaleDiscoveryWidth", false)
local Header = CompositionTags.ContentRegion.Header
local Body = CompositionTags.ContentRegion.Body
local Detail = CompositionTags.Layout.Detail
local ClipAtMaxWidth = CompositionTags.Utility.ClipAtMaxWidth
local Root = if not FFlagEnableSplitPane then nil else CompositionTags.SupportRegion.Root
local Collapsed = if not FFlagEnableSplitPane then nil else CompositionTags.SupportRegion.Collapsed
local u61 = if not FFlagEnableSplitPane then nil else "CompositionSupportMinSize"
local u64 = if not FFlagEnableSplitPane then nil else "CompositionSupportMaxSize"
local v1 = if not FFlagEnableSplitPane then
    nil
else
    CompositionConfig.getRegionOverrides(AppCompositionEnums.RegionName.SupportRegion)
local u79 = {}
local v2 = (".%*"):format(Header)
u79[v2] = {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0)}
u79[((".%*::UIPadding"):format(Header))] = {PaddingLeft = "$CompositionMargin", PaddingRight = "$CompositionMargin"}
u79[((".%*::UISizeConstraint"):format(Header))] = {MaxSize = "$CompositionMaxWidthDiscovery"}
v2 = (".%*"):format(Body)
u79[v2] = {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0)}
u79[((".%*::UIPadding"):format(Body))] = {PaddingLeft = "$CompositionMargin", PaddingRight = "$CompositionMargin"}
u79[((".%*::UISizeConstraint"):format(Body))] = {MaxSize = "$CompositionMaxWidthDiscovery"}
u79[((".%* >> .%*::UISizeConstraint"):format(Detail, Header))] = {MaxSize = "$CompositionMaxWidthDetail"}
u79[((".%* >> .%*::UISizeConstraint"):format(Detail, Body))] = {MaxSize = "$CompositionMaxWidthDetail"}
u79[((".%*::StyleQuery #CompositionAtMaxWidthDiscovery"):format(Body))] = {MinSize = "$CompositionClipThresholdDiscovery"}
u79[((".%*::StyleQuery #CompositionNotAtMaxWidthDiscovery"):format(Body))] = {MaxSize = "$CompositionMaxWidthDiscovery"}
u79[(("@CompositionAtMaxWidthDiscovery >> .%*"):format(ClipAtMaxWidth))] = {ClipsDescendants = true}
u79[((".%* >> .%*::StyleQuery #CompositionAtMaxWidthDetail"):format(Detail, Body))] = {MinSize = "$CompositionClipThresholdDetail"}
u79[((".%* >> .%*::StyleQuery #CompositionNotAtMaxWidthDetail"):format(Detail, Body))] = {MaxSize = "$CompositionMaxWidthDetail"}
u79[(("@CompositionAtMaxWidthDetail >> .%*"):format(ClipAtMaxWidth))] = {ClipsDescendants = true}
v2 = (".%*"):format(Root)
u79[v2] = if not FFlagEnableSplitPane or not v1 or not v1.widthScale then
    nil
else
    {Size = UDim2.new(v1.widthScale, 0, 1, 0)}
v2 = (".%*::UISizeConstraint"):format(Root)
u79[v2] = if not FFlagEnableSplitPane then nil else {MinSize = "$" .. u61, MaxSize = "$" .. u64}
v2 = (".%*"):format(Collapsed)
u79[v2] = if not FFlagEnableSplitPane then nil else {Size = UDim2.new(0, 0, 1, 0)}

local function applyRules(a1, a2) -- Line: 134; upvalues: u79 (val); types: a1: userdata, a2: table
    local StyleRule

    for i, j in u79 do
        StyleRule = Instance.new("StyleRule")
        StyleRule.Selector = i
        StyleRule.Name = i

        StyleRule:SetProperties(j)

        StyleRule.Parent = a1
        table.insert(a2, StyleRule)
    end
end

local function setupReactiveAttributes(a1, a2)
    -- Line: 148
    -- upvalues: Signals (val), getGlobalViewportBreakpoint (val), CompositionConfig (val), FFlagEnableSplitPane (val)
    -- upvalues: AppCompositionEnums (val), u42 (val), u36 (val), Display (val), u61 (val), u64 (val)
    -- types: a1: userdata
    local u5 = Signals.createComputed(function(a1)
        -- Line: 149
        -- upvalues: getGlobalViewportBreakpoint (upval), CompositionConfig (upval), a2 (val)
        local v1 = getGlobalViewportBreakpoint(a1)
        return CompositionConfig.getBaseConfig(v1, a2).margin
    end)
    local u11 = if not FFlagEnableSplitPane then
        nil
    else
        Signals.createComputed(function(a1)
            -- Line: 155
            -- upvalues: getGlobalViewportBreakpoint (upval), CompositionConfig (upval), AppCompositionEnums (upval)
            -- upvalues: a2 (val)
            return CompositionConfig.getRegionLayout(AppCompositionEnums.RegionName.SupportRegion, getGlobalViewportBreakpoint(a1), a2)
        end)

    return Signals.createEffect(function(a1_2)
        -- Line: 161
        -- upvalues: u5 (val), a1 (val), u42 (upval), u36 (upval), Display (upval), FFlagEnableSplitPane (upval)
        -- upvalues: u11 (val), u61 (upval), u64 (upval)
        local v1, v2
        local v3 = u5(a1_2)
        local v4 = v3 * 2

        a1:SetAttribute("CompositionMargin", (UDim.new(0, v3)))

        local v5 = nil

        if u42 or u36 then
            v1 = Display.GetDisplayStore(a1_2)
            v2 = if not v1.getPlatformScale then 1 else v1.getPlatformScale(a1_2)
            v5 = if not v2 then 1 else if not (v2 > 0) then 1 else v2
        end

        a1:SetAttribute("CompositionMaxWidthDiscovery", (Vector2.new((if not u42 then 1920 else v5 * 1920) + v4, (1 / 0))))
        a1:SetAttribute("CompositionClipThresholdDiscovery", (Vector2.new((if not u42 then 1920 else v5 * 1920) + v4, 0)))
        a1:SetAttribute("CompositionMaxWidthDetail", (Vector2.new((if not u36 then 848 else v5 * 848) + v4, (1 / 0))))
        a1:SetAttribute("CompositionClipThresholdDetail", (Vector2.new((if not u36 then 848 else v5 * 848) + v4, 0)))

        if FFlagEnableSplitPane then
            v1 = u11(a1_2)
            v2 = Display.GetDisplayStore(a1_2)
            local v6 = if not v2.getPlatformScale then 1 else v2.getPlatformScale(a1_2)

            if not v6 or v6 == 0 then
                v6 = 1
            end

            a1:SetAttribute(u61, (Vector2.new((v1.minWidth or 0) * v6, 0)))
            a1:SetAttribute(u64, (Vector2.new((v1.maxWidth or (1 / 0)) * v6, (1 / 0))))
        end
    end)
end

return function(a1, a2) -- Line: 225; upvalues: applyRules (val), setupReactiveAttributes (val); types: a1: userdata
    local u2 = {}
    applyRules(a1, u2)

    local u10 = setupReactiveAttributes(a1, a2)

    return function() -- Line: 232; upvalues: u10 (val), u2 (val)
        u10()

        for i, j in u2 do
            j:Destroy()
        end
    end
end