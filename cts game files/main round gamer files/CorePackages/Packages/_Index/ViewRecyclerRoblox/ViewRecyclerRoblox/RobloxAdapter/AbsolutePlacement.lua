-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.AbsolutePlacement
-- Decompile time: 6.87 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")

require(ViewRecyclerRoblox.Parent.ViewRecycler)

local CanvasItemPlacer = require(ViewRecyclerRoblox.RobloxAdapter.CanvasItemPlacer)
local EndLimitFrame = require(ViewRecyclerRoblox.RobloxAdapter.EndLimitFrame)
local HostPresentationPhase = require(ViewRecyclerRoblox.RobloxAdapter.HostPresentationPhase)

return {
    new = function(a1, a2, a3)
        -- Line: 46
        -- upvalues: CanvasItemPlacer (val), HostPresentationPhase (val), EndLimitFrame (val)
        -- upvalues: FFlagViewRecyclerReact084 (val)
        -- types: a2: boolean, a3: function
        local u3 = {}

        local function releaseEndLimitFrame(a1) -- Line: 49; types: a1: table
            local endLimitFrame = a1.endLimitFrame

            if endLimitFrame ~= nil then
                a1.endLimitFrame = nil
                endLimitFrame.destroy()
            end
        end

        local function placeEndLimitFrame(a1_2, a2, a3, a4, a5)
            -- Line: 57
            -- upvalues: a1 (ref)
            -- types: a1_2: table, a3: userdata, a4: number, a5: number?
            local v1 = a5 or 0
            a1_2.endLimitFrame.place(a3, a1, (a2.mainAxisOffset or 0) + v1, a2.mainAxisEndLimit + v1, a4)

            a1_2.originOffset = a5
        end

        local function getGeometry(a1_2, a2_2, a3)
            -- Line: 76
            -- upvalues: CanvasItemPlacer (upval), a1 (ref), a2 (ref)
            -- types: a1_2: table, a3: number?
            local state = a1_2.state
            return CanvasItemPlacer.getGeometry(state.itemLayout, a2_2, a1, a2 or state.index == nil, if a3 ~= nil then state.contentStartOffset + a3 else 0, a1_2.geometry)
        end

        return {
            place = function(a1_2, a2_2, a3_2, a4, a5, a6)
                -- Line: 89
                -- upvalues: u3 (val), HostPresentationPhase (upval), CanvasItemPlacer (upval), a1 (ref), a2 (ref)
                -- upvalues: EndLimitFrame (upval), a3 (val)
                local v1
                local canvasPlacement = if not a5 then a4.viewportPlacement else a4.canvasPlacement
                local v2 = u3[a1_2]

                if v2 == nil then
                    u3[a1_2] = {placerState = a2_2, state = a4, geometry = {}}
                end

                v2.placerState = a2_2
                v2.state = a4
                local v3 = a6 ~= HostPresentationPhase.Hidden

                if canvasPlacement.mainAxisEndLimit ~= nil then
                    local v4
                    local v5 = {
                        mainAxisOffset = 0,
                        mainAxisLength = canvasPlacement.mainAxisLength,
                        zIndex = canvasPlacement.zIndex,
                    }
                    local state = v2.state
                    local getGeometry = CanvasItemPlacer.getGeometry
                    local itemLayout = state.itemLayout
                    local v6 = a2 or state.index == nil
                    v1 = getGeometry(itemLayout, v5, a1, v6, 0, v2.geometry)
                    local endLimitFrame = v2.endLimitFrame or EndLimitFrame.new()
                    v2.endLimitFrame = endLimitFrame

                    CanvasItemPlacer.place(a1_2, endLimitFrame.instance, v1, a2_2, v3)

                    local ZIndex = a1_2.ZIndex
                    local v7 = (if not a5 then nil else a3()) or 0

                    v2.endLimitFrame.place(a3_2, a1, (canvasPlacement.mainAxisOffset or 0) + v7, canvasPlacement.mainAxisEndLimit + v7, ZIndex)

                    v2.originOffset = v4

                    return v3
                end

                v1 = if not a5 then nil else a3()
                local place_2 = CanvasItemPlacer.place
                local state_2 = v2.state
                local getGeometry_2 = CanvasItemPlacer.getGeometry
                local itemLayout_2 = state_2.itemLayout
                local v8 = a2 or state_2.index == nil
                local v9 = if v1 ~= nil then state_2.contentStartOffset + v1 else 0

                place_2(a1_2, a3_2, getGeometry_2(itemLayout_2, canvasPlacement, a1, v8, v9, v2.geometry), a2_2, v3)

                local endLimitFrame_3 = v2.endLimitFrame

                if endLimitFrame_3 ~= nil then
                    v2.endLimitFrame = nil
                    endLimitFrame_3.destroy()
                end

                v2.originOffset = v1

                return v3
            end,
            remove = function(a1) -- Line: 132; upvalues: u3 (val), FFlagViewRecyclerReact084 (upval)
                local v1 = u3[a1]

                if v1 ~= nil then
                    u3[a1] = nil

                    if FFlagViewRecyclerReact084 then
                        local endLimitFrame = v1.endLimitFrame

                        if endLimitFrame ~= nil and a1.Parent == endLimitFrame.instance then
                            a1.Parent = endLimitFrame.instance.Parent
                        end
                    end

                    local endLimitFrame_2 = v1.endLimitFrame

                    if endLimitFrame_2 ~= nil then
                        v1.endLimitFrame = nil
                        endLimitFrame_2.destroy()
                    end
                end
            end,
            setConfiguration = function(a1_2, a2_2) -- Line: 147; upvalues: a1 (ref), a2 (ref)
                a1 = a1_2
                a2 = a2_2
            end,
            setOriginOffset = function(a1_2) -- Line: 150; upvalues: u3 (val), a1 (ref), CanvasItemPlacer (upval), a2 (ref)
                local canvasPlacement, canvasPlacement_2, endLimitFrame, geometry, getGeometry, itemLayout, state_2,
                    v1, v2, v3
                local v4 = nil
                local v5 = nil
                local v6 = a1_2

                for i, j in u3, v4, v5 do
                    if j.originOffset ~= nil and j.originOffset ~= v6 then
                        endLimitFrame = j.endLimitFrame

                        if endLimitFrame == nil then
                            canvasPlacement_2 = j.state.canvasPlacement
                            state_2 = j.state
                            getGeometry = CanvasItemPlacer.getGeometry
                            itemLayout = state_2.itemLayout
                            v2 = a2 or state_2.index == nil
                            v3 = if v6 ~= nil then state_2.contentStartOffset + v6 else 0
                            geometry = j.geometry
                            v1 = getGeometry(itemLayout, canvasPlacement_2, a1, v2, v3, geometry)

                            CanvasItemPlacer.updatePosition(i, v1, j.placerState)
                        else
                            canvasPlacement = j.state.canvasPlacement
                            v1 = v6 or 0

                            j.endLimitFrame.place(endLimitFrame.instance.Parent, a1, (canvasPlacement.mainAxisOffset or 0) + v1, canvasPlacement.mainAxisEndLimit + v1, i.ZIndex)
                        end

                        j.originOffset = v6
                    end
                end
            end,
            destroy = function() -- Line: 172; upvalues: u3 (val)
                local endLimitFrame

                for i, j in u3 do
                    endLimitFrame = j.endLimitFrame

                    if endLimitFrame ~= nil then
                        j.endLimitFrame = nil
                        endLimitFrame.destroy()
                    end
                end

                table.clear(u3)
            end,
        }
    end,
}