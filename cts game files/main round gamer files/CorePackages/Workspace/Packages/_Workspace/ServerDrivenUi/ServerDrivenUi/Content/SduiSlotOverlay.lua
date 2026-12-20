-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiSlotOverlay
-- Decompile time: 3.75 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local React = require(Parent.React)
local u14 = game:DefineFastFlag("LuaAppSduiSlotOverlayZIndex", false)
local u15 = {}
u15.topLeftSlot = {AnchorPoint = Vector2.zero, Position = UDim2.fromScale(0, 0)}
u15.topMiddleSlot = {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0)}
u15.topRightSlot = {AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0)}
u15.centerLeftSlot = {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5)}
u15.centerMiddleSlot = {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
u15.centerRightSlot = {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5)}
u15.bottomLeftSlot = {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1)}
u15.bottomMiddleSlot = {AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1)}
u15.bottomRightSlot = {AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1)}

return React.memo(function(a1) -- Line: 70; upvalues: React (val), u15 (val), u14 (val); types: a1: table
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local automaticSize = a1.automaticSize
    local size = a1.size
    local position = a1.position
    local u7 = a1.padding or 0

    return React.createElement(
        "Frame",
        {
            LayoutOrder = layoutOrder,
            AnchorPoint = anchorPoint,
            AutomaticSize = automaticSize,
            Size = size or UDim2.new(1, 0, 1, 0),
            Position = position,
            BackgroundTransparency = 1,
            ZIndex = if not u14 then nil else a1.zIndex,
            [React.Tag] = "data-testid=--sdui-slot-overlay",
        },
        (React.useMemo(
            function() -- Line: 79; upvalues: React (upval), u7 (val), u15 (upval), a1 (val)
                local createElement_2, v1, v2
                local v3 = {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, u7),
                            PaddingTop = UDim.new(0, u7),
                            PaddingRight = UDim.new(0, u7),
                            PaddingBottom = UDim.new(0, u7),
                        }
                    ),
                }

                for i, j in u15 do
                    if a1[i] ~= nil then
                        createElement_2 = React.createElement
                        v1 = {
                            AnchorPoint = j.AnchorPoint,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            Position = j.Position,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, 0, 0, 0),
                        }
                        v1[React.Tag] = (("data-testid=--sdui-slot-%*"):format(i))
                        v2 = {item = a1[i]}
                        v3[i] = (createElement_2("Frame", v1, v2))
                    end
                end

                return v3
            end,
            {
                a1.topLeftSlot,
                a1.topMiddleSlot,
                a1.topRightSlot,
                a1.centerLeftSlot,
                a1.centerMiddleSlot,
                a1.centerRightSlot,
                a1.bottomLeftSlot,
                a1.bottomMiddleSlot,
                a1.bottomRightSlot,
                u7,
            }
        ))
    )
end)