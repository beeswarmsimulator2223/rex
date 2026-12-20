-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.ParentContainer.useParentContainerExtents
-- Decompile time: 8.48 ms

local GuiService = game:GetService("GuiService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useBinding = React.useBinding
local useContext = React.useContext
local useEffect = React.useEffect
local useLayerCollector = require(Parent.UIBlox).Core.Layout.LayerCollector.useLayerCollector
local Responsive = require(Parent.Responsive)
local useOrientation = Responsive.useOrientation
local ParentContainerContext = require(AppChat.Contexts.ParentContainer.ParentContainerContext)
local getFFlagAppChatInExperienceTabBarAdjustment = require(AppChat.Flags.getFFlagAppChatInExperienceTabBarAdjustment)
local toScreenGuiPosition = require(AppChat.Contexts.ParentContainer.toScreenGuiPosition)
local FFlagKeepSideSheetOpenBesideMenu = (require(Parent.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu

return function()
    -- Line: 24
    -- upvalues: useContext (val), ParentContainerContext (val), useLayerCollector (val)
    -- upvalues: getFFlagAppChatInExperienceTabBarAdjustment (val), useOrientation (val), useBinding (val)
    -- upvalues: Responsive (val), useEffect (val), FFlagKeepSideSheetOpenBesideMenu (val), GuiService (val)
    -- upvalues: toScreenGuiPosition (val)
    local u4 = useContext(ParentContainerContext).getParentContainer()
    local u6 = useLayerCollector()
    local v1 = if getFFlagAppChatInExperienceTabBarAdjustment() then nil else useOrientation()
    local v2, u19 = useBinding(if not u4 then Vector2.zero else u4.AbsoluteSize)
    local v3, u27 = useBinding(if not u4 then Vector2.zero else u4.AbsolutePosition)
    local u37 = if getFFlagAppChatInExperienceTabBarAdjustment() then
        nil
    else
        v1 == Responsive.Keys.Landscape
    local v4 = {u4, u19, u27, u6.absoluteSize, u37}

    useEffect(
        function()
            -- Line: 39
            -- upvalues: u4 (val), u6 (val), FFlagKeepSideSheetOpenBesideMenu (upval), GuiService (upval)
            -- upvalues: toScreenGuiPosition (upval), getFFlagAppChatInExperienceTabBarAdjustment (upval), u37 (val)
            -- upvalues: u19 (val), u27 (val)
            if not u4 then
                return function() -- Line: 123
                end
            end

            local u51 = nil
            local u41 = nil

            local function v1(a1, a2, a3) -- Line: 43
                return Vector2.new(math.clamp(a1.X, a2.X, a3.X), (math.clamp(a1.Y, a2.Y, a3.Y)))
            end

            local function v2()
                -- Line: 47
                -- upvalues: u4 (upval), u6 (upval), FFlagKeepSideSheetOpenBesideMenu (upval), GuiService (upval)
                -- upvalues: toScreenGuiPosition (upval), getFFlagAppChatInExperienceTabBarAdjustment (upval)
                -- upvalues: u37 (upval), u19 (upval), u27 (upval)
                local v1
                local AbsoluteSize = u4.AbsoluteSize
                local AbsolutePosition = u4.AbsolutePosition
                local absoluteSize = u6.absoluteSize
                local zero = Vector2.zero

                if FFlagKeepSideSheetOpenBesideMenu then
                    v1 = u4:FindFirstAncestorWhichIsA("ScreenGui")

                    if v1 and v1.IgnoreGuiInset then
                        local GuiInset = GuiService:GetGuiInset()
                        AbsolutePosition = toScreenGuiPosition(AbsolutePosition, GuiInset)
                    end
                end

                if not getFFlagAppChatInExperienceTabBarAdjustment() and u37 then
                    zero = Vector2.new(0, GuiService:GetSafeZoneOffsets().bottom)
                end

                local v2 = absoluteSize - zero
                v1 = AbsolutePosition
                local zero_2 = Vector2.zero
                local v3 = Vector2.new(math.clamp(v1.X, zero_2.X, v2.X), (math.clamp(v1.Y, zero_2.Y, v2.Y)))
                v1 = AbsoluteSize
                local zero_3 = Vector2.zero
                local v4 = v2 - v3
                local v5 = Vector2.new(math.clamp(v1.X, zero_3.X, v4.X), (math.clamp(v1.Y, zero_3.Y, v4.Y)))

                u19(v5)
                u27(v3)
            end

            local u16 = (u4:GetPropertyChangedSignal("AbsoluteSize")):Connect(v2)
            local u26 = (u4:GetPropertyChangedSignal("AbsolutePosition")):Connect(v2)

            if FFlagKeepSideSheetOpenBesideMenu then
                local v3 = u4:FindFirstAncestorWhichIsA("ScreenGui")

                if v3 then
                    u41 = (v3:GetPropertyChangedSignal("IgnoreGuiInset")):Connect(v2)
                end
            end

            if not getFFlagAppChatInExperienceTabBarAdjustment() then
                u51 = GuiService.SafeZoneOffsetsChanged:Connect(v2)
            end

            v2()

            return function()
                -- Line: 105
                -- upvalues: u16 (ref), u26 (ref), FFlagKeepSideSheetOpenBesideMenu (upval), u41 (ref)
                -- upvalues: getFFlagAppChatInExperienceTabBarAdjustment (upval), u51 (ref)
                if u16 and u16.Connected then
                    u16:Disconnect()
                end

                if u26 and u26.Connected then
                    u26:Disconnect()
                end

                if FFlagKeepSideSheetOpenBesideMenu and u41 and u41.Connected then
                    u41:Disconnect()
                end

                if not getFFlagAppChatInExperienceTabBarAdjustment() and u51 and u51.Connected then
                    u51:Disconnect()
                end
            end
        end,
        v4
    )

    return v2, v3
end