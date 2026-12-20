-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Resources.AnalyticsReducer
-- Decompile time: 3.36 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
require(InGameAssetReporting.InGameAssetReportUI.Resources.Types)

local AnalyticsActions = require(InGameAssetReporting.InGameAssetReportUI.Resources.Constants).AnalyticsActions

return function(a1, a2) -- Line: 8; upvalues: AnalyticsActions (val)
    local v1 = table.clone(a1)
    local type = a2.type

    if type == AnalyticsActions.SetPlaceId then
        v1.place_id = a2.place_id
        return v1
    end

    if type == AnalyticsActions.AccumulateForTimeSpent then
        v1.accumulated_time_ms = a2.accumulated_time_ms
        return v1
    end

    if type == AnalyticsActions.SetReasonSelection then
        v1.reason_selection = a2.reason_selection
        return v1
    end

    if type == AnalyticsActions.SetSurfaceSelection then
        v1.surface_selection = a2.surface_selection
        return v1
    end

    if type == AnalyticsActions.SetPrefilledSurfaceSelection then
        v1.prefilled_surface_selection = a2.prefilled_surface_selection
        return v1
    end

    if type == AnalyticsActions.SetCommentAdded then
        v1.comment_added = a2.comment_added
        return v1
    end

    if type == AnalyticsActions.IncrementNextCount then
        v1.next_count = v1.next_count + 1
        return v1
    end

    if type == AnalyticsActions.IncremementAnnotationCount then
        v1.annotation_place_count = v1.annotation_place_count + 1
        return v1
    end

    if type == AnalyticsActions.IncremementAnnotationUndoCount then
        v1.annotation_undo_count = v1.annotation_undo_count + 1
        return v1
    end

    if type == AnalyticsActions.IncremementAnnotationRedoCount then
        v1.annotation_redo_count = v1.annotation_redo_count + 1
        return v1
    end

    if type ~= AnalyticsActions.SetExtractionResults then
        if type == AnalyticsActions.SetViewportInformation then
            v1.viewport_size_x = a2.viewport_size_x
            v1.viewport_size_y = a2.viewport_size_y
            v1.is_portrait_mode = a2.is_portrait_mode

            return v1
        end

        if type == AnalyticsActions.SetDidUserResize then
            v1.did_user_resize = a2.did_user_resize
            return v1
        end

        if type == AnalyticsActions.SetVariant then
            v1.variant = a2.variant
        end

        return v1
    end

    local results = a2.results
    v1.annotation_final_count = a2.final_annotation_count
    v1.avatar_final_count = results.stats.playersCount
    v1.image_asset_count = #results.extractedAssets.Image
    v1.mesh_asset_count = #results.extractedAssets.Mesh
    v1.model_asset_count = #results.extractedAssets.Model
    v1.package_asset_count = #results.extractedAssets.Package
    v1.final_raycast_target_count = results.stats.raycastTargetCount
    v1.final_raycast_completed_count = results.stats.raycastCompletedCount
    v1.final_raycast_resumption_count = results.stats.raycastResumptionCount
    v1.final_raycast_computation_time_us = math.ceil(results.stats.raycastComputeTime * 1000000)
    v1.hit_count_map_size = results.stats.hitCountMapSize
    v1.top_level_objects_size = results.stats.topLevelObjectsSize
    v1.instances_traversed_count = results.stats.instancesTraversed
    v1.traversal_task_list_size = results.stats.traversalTaskListSize
    v1.traversal_tasks_completed_count = results.stats.traversalTasksCompleted
    v1.extraction_resumption_count = results.stats.resumptionCount
    v1.extraction_computation_time_us = math.ceil(results.stats.computeTime * 1000000)
    v1.extraction_wall_time_us = math.ceil(results.stats.wallTime * 1000000)

    return v1
end