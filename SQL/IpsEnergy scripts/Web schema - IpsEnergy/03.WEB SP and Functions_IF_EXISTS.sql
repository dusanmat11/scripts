/****** Object:  StoredProcedure [web].[WorkCenterVisibilityInsert]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[WorkCenterVisibilityInsert]
GO
/****** Object:  StoredProcedure [web].[WorkCenterLocationVisibilityInsert]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[WorkCenterLocationVisibilityInsert]
GO
/****** Object:  StoredProcedure [web].[OHLDeletePole]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[OHLDeletePole]
GO
/****** Object:  StoredProcedure [web].[OHLAddPole]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[OHLAddPole]
GO
/****** Object:  StoredProcedure [web].[LocationVisibilityInsert]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[LocationVisibilityInsert]
GO
/****** Object:  StoredProcedure [web].[GetSystemHealthMonitorWater]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[GetSystemHealthMonitorWater]
GO
/****** Object:  StoredProcedure [web].[GetSystemHealthMonitor]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[GetSystemHealthMonitor]
GO
/****** Object:  StoredProcedure [web].[GetSystemHealthIndexWater]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[GetSystemHealthIndexWater]
GO
/****** Object:  StoredProcedure [web].[GetSystemHealthIndex]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[GetSystemHealthIndex]
GO
/****** Object:  StoredProcedure [web].[GetOfflineDataByLocation]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[GetOfflineDataByLocation]
GO
/****** Object:  StoredProcedure [web].[GetOfflineData]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[GetOfflineData]
GO
/****** Object:  StoredProcedure [web].[GetActualCimModelSvgImage]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[GetActualCimModelSvgImage]
GO
/****** Object:  StoredProcedure [web].[FDCExportLogInsert]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[FDCExportLogInsert]
GO
/****** Object:  StoredProcedure [web].[FDCExportLogDetailInsert]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[FDCExportLogDetailInsert]
GO
/****** Object:  StoredProcedure [web].[FDCExportIPS]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[FDCExportIPS]
GO
/****** Object:  StoredProcedure [web].[DeleteAssetTypeFromAssetLibraryTree]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[DeleteAssetTypeFromAssetLibraryTree]
GO
/****** Object:  StoredProcedure [web].[DeleteAssetTypeFromAssetExplorerTree]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[DeleteAssetTypeFromAssetExplorerTree]
GO
/****** Object:  StoredProcedure [web].[CreateTempTables]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[CreateTempTables]
GO
/****** Object:  StoredProcedure [web].[AssetGroupVisibilityInsert]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[AssetGroupVisibilityInsert]
GO
/****** Object:  StoredProcedure [web].[AdmATNodeMapReload]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[AdmATNodeMapReload]
GO
/****** Object:  StoredProcedure [web].[AdmAssetTypeMapReload]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[AdmAssetTypeMapReload]
GO
/****** Object:  StoredProcedure [web].[AdmAssetTypeMapAttachment]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP PROCEDURE IF EXISTS [web].[AdmAssetTypeMapAttachment]
GO
/****** Object:  View [web].[WorkOrderResourceView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[WorkOrderResourceView]
GO
/****** Object:  View [web].[WorkFlowHistoryView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[WorkFlowHistoryView]
GO
/****** Object:  View [web].[ScnProjectsView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[ScnProjectsView]
GO
/****** Object:  View [web].[ResourceItemsView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[ResourceItemsView]
GO
/****** Object:  View [web].[ResourceChangesView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[ResourceChangesView]
GO
/****** Object:  View [web].[RelaySetNomParamView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[RelaySetNomParamView]
GO
/****** Object:  View [web].[NominalRelaySettingView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[NominalRelaySettingView]
GO
/****** Object:  View [web].[MailView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[MailView]
GO
/****** Object:  View [web].[ActionResourceView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[ActionResourceView]
GO
/****** Object:  UserDefinedFunction [web].[RmiRviList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RmiRviList]
GO
/****** Object:  UserDefinedFunction [web].[ResChangeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ResChangeList]
GO
/****** Object:  UserDefinedFunction [web].[ReportObjectList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ReportObjectList]
GO
/****** Object:  UserDefinedFunction [web].[RelParEnumList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelParEnumList]
GO
/****** Object:  UserDefinedFunction [web].[RelParBlockList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelParBlockList]
GO
/****** Object:  UserDefinedFunction [web].[OhlSpansListTVA]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlSpansListTVA]
GO
/****** Object:  UserDefinedFunction [web].[OhlSpansListEE]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlSpansListEE]
GO
/****** Object:  UserDefinedFunction [web].[OhlSpansList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlSpansList]
GO
/****** Object:  UserDefinedFunction [web].[OhlProtectionWiresList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlProtectionWiresList]
GO
/****** Object:  UserDefinedFunction [web].[OhlPolesListTVA]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlPolesListTVA]
GO
/****** Object:  UserDefinedFunction [web].[OhlPolesListEE]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlPolesListEE]
GO
/****** Object:  UserDefinedFunction [web].[OhlPolesList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlPolesList]
GO
/****** Object:  UserDefinedFunction [web].[OhlPhasesList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlPhasesList]
GO
/****** Object:  UserDefinedFunction [web].[OhlLists2TVA]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlLists2TVA]
GO
/****** Object:  UserDefinedFunction [web].[OhlLists2EE]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlLists2EE]
GO
/****** Object:  UserDefinedFunction [web].[OhlLists2]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlLists2]
GO
/****** Object:  UserDefinedFunction [web].[MntTemplTaskList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntTemplTaskList]
GO
/****** Object:  UserDefinedFunction [web].[MntTemplActRespList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntTemplActRespList]
GO
/****** Object:  UserDefinedFunction [web].[MntPropGroupList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntPropGroupList]
GO
/****** Object:  UserDefinedFunction [web].[MntPropEnumListList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntPropEnumListList]
GO
/****** Object:  UserDefinedFunction [web].[MntPropEnumList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntPropEnumList]
GO
/****** Object:  UserDefinedFunction [web].[MntPropEnumItemList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntPropEnumItemList]
GO
/****** Object:  UserDefinedFunction [web].[MntNameList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntNameList]
GO
/****** Object:  UserDefinedFunction [web].[GPSLocations]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[GPSLocations]
GO
/****** Object:  UserDefinedFunction [web].[FormulaDefList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FormulaDefList]
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayTypeVerificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCRelayTypeVerificationList]
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayParameterVerificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCRelayParameterVerificationList]
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayNominalVerificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCRelayNominalVerificationList]
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayDataVerificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCRelayDataVerificationList]
GO
/****** Object:  UserDefinedFunction [web].[FDCProgressMapList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCProgressMapList]
GO
/****** Object:  UserDefinedFunction [web].[FDCAttachmentVerificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCAttachmentVerificationList]
GO
/****** Object:  UserDefinedFunction [web].[FDCAssetTypeVerificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCAssetTypeVerificationList]
GO
/****** Object:  UserDefinedFunction [web].[FDCAssetGridList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCAssetGridList]
GO
/****** Object:  UserDefinedFunction [web].[FDCAssetDataVerificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCAssetDataVerificationList]
GO
/****** Object:  UserDefinedFunction [web].[AssetGroupTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetGroupTypeList]
GO
/****** Object:  UserDefinedFunction [web].[ActionMO]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ActionMO]
GO
/****** Object:  UserDefinedFunction [web].[ActionHasMO]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ActionHasMO]
GO
/****** Object:  UserDefinedFunction [web].[ActionHistoryList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ActionHistoryList]
GO
/****** Object:  UserDefinedFunction [web].[LinkLocationsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LinkLocationsList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingRequestDependencyList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySettingRequestDependencyList]
GO
/****** Object:  UserDefinedFunction [web].[FaultRecordList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FaultRecordList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingRequestList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySettingRequestList]
GO
/****** Object:  UserDefinedFunction [web].[ExecuteGetLocationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ExecuteGetLocationList]
GO
/****** Object:  UserDefinedFunction [web].[RelayTestingResultList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayTestingResultList]
GO
/****** Object:  UserDefinedFunction [web].[RelayAsmtList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayAsmtList]
GO
/****** Object:  UserDefinedFunction [web].[AssignedAssetsLinearModelList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssignedAssetsLinearModelList]
GO
/****** Object:  UserDefinedFunction [web].[AssetSearchList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetSearchList]
GO
/****** Object:  UserDefinedFunction [web].[AssetSearch]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetSearch]
GO
/****** Object:  UserDefinedFunction [web].[AssetWorkingList_3]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetWorkingList_3]
GO
/****** Object:  UserDefinedFunction [web].[RepairsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RepairsList]
GO
/****** Object:  UserDefinedFunction [web].[PropertyDefinitionList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PropertyDefinitionList]
GO
/****** Object:  UserDefinedFunction [web].[MntPropDefList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntPropDefList]
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayParameterValueVerificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCRelayParameterValueVerificationList]
GO
/****** Object:  UserDefinedFunction [web].[SafeLoadCalculationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[SafeLoadCalculationList]
GO
/****** Object:  UserDefinedFunction [web].[DisconnectorAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[DisconnectorAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[DisconnectorAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[DisconnectorAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[DiscardedAssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[DiscardedAssetList]
GO
/****** Object:  UserDefinedFunction [web].[ScnProjectsBySelectedLocationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ScnProjectsBySelectedLocationList]
GO
/****** Object:  UserDefinedFunction [web].[ScnProjectStagesList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ScnProjectStagesList]
GO
/****** Object:  UserDefinedFunction [web].[SheddingGroupFeedersList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[SheddingGroupFeedersList]
GO
/****** Object:  UserDefinedFunction [web].[ShortGasNotificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ShortGasNotificationList]
GO
/****** Object:  UserDefinedFunction [web].[SurgerArresterAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[SurgerArresterAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[SystemChangeNotificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[SystemChangeNotificationList]
GO
/****** Object:  UserDefinedFunction [web].[ScnWfTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ScnWfTypeList]
GO
/****** Object:  UserDefinedFunction [web].[TapChangerAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[TapChangerAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[TapChangerAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[TapChangerAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[TaskList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[TaskList]
GO
/****** Object:  UserDefinedFunction [web].[VTObjectAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[VTObjectAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[VTObjectAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[VTObjectAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[DigitalItemList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[DigitalItemList]
GO
/****** Object:  UserDefinedFunction [web].[VTWindingObjectsListAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[VTWindingObjectsListAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[CTObjectAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[CTObjectAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[TransformerDataAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[TransformerDataAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[VTWindingObjectsListAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[VTWindingObjectsListAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayParameterErrorsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCRelayParameterErrorsList]
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayParametersList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCRelayParametersList]
GO
/****** Object:  UserDefinedFunction [web].[MalfunctionFmeaList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MalfunctionFmeaList]
GO
/****** Object:  UserDefinedFunction [web].[CTObjectAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[CTObjectAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[AssetNeedWorkingList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetNeedWorkingList]
GO
/****** Object:  UserDefinedFunction [web].[NotificationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[NotificationList]
GO
/****** Object:  UserDefinedFunction [web].[CTCoreObjectsListAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[CTCoreObjectsListAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[CTCoreObjectsListAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[CTCoreObjectsListAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[RelayParameterListTempList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayParameterListTempList]
GO
/****** Object:  UserDefinedFunction [web].[AssetNeedList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetNeedList]
GO
/****** Object:  UserDefinedFunction [web].[PlannedActionsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PlannedActionsList]
GO
/****** Object:  UserDefinedFunction [web].[MntTemplActionList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntTemplActionList]
GO
/****** Object:  UserDefinedFunction [web].[PlansList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PlansList]
GO
/****** Object:  UserDefinedFunction [web].[CTCoreObjectOrdinalNumberAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[CTCoreObjectOrdinalNumberAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[PowerCableAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PowerCableAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[ConfigurationItemList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ConfigurationItemList]
GO
/****** Object:  UserDefinedFunction [web].[PowerCableAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PowerCableAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[AssignedAssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssignedAssetList]
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeExplorerList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetTypeExplorerList]
GO
/****** Object:  UserDefinedFunction [web].[MntATNodeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntATNodeList]
GO
/****** Object:  UserDefinedFunction [web].[WorkOrderList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[WorkOrderList]
GO
/****** Object:  UserDefinedFunction [web].[AssetNeedWorkingList_3]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetNeedWorkingList_3]
GO
/****** Object:  View [web].[NewGUID]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[NewGUID]
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeWorkingCustomerList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetTypeWorkingCustomerList]
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeWorkingList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetTypeWorkingList]
GO
/****** Object:  UserDefinedFunction [web].[SurgerArresterAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[SurgerArresterAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[TransformerDataAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[TransformerDataAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[MntDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[UserHistoryNotificationsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[UserHistoryNotificationsList]
GO
/****** Object:  UserDefinedFunction [web].[PowerTransformerAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PowerTransformerAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[PowerTransformerAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PowerTransformerAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[CBObjectAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[CBObjectAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[MalfunctionList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MalfunctionList]
GO
/****** Object:  UserDefinedFunction [web].[CBObjectAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[CBObjectAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[PowerTransformerWindingsListAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PowerTransformerWindingsListAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[BushingAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[BushingAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[PowerTransformerWindingsListAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PowerTransformerWindingsListAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[AssetWorkingList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetWorkingList]
GO
/****** Object:  UserDefinedFunction [web].[RelayParameterComparisonList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayParameterComparisonList]
GO
/****** Object:  UserDefinedFunction [web].[ProtectionOperationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ProtectionOperationList]
GO
/****** Object:  UserDefinedFunction [web].[UsrInvisibleObjectsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[UsrInvisibleObjectsList]
GO
/****** Object:  UserDefinedFunction [web].[UsrGroupsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[UsrGroupsList]
GO
/****** Object:  UserDefinedFunction [web].[BushingAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[BushingAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[ProtectionRelayAssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ProtectionRelayAssetList]
GO
/****** Object:  UserDefinedFunction [web].[CapeRelayParameterComparisonList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[CapeRelayParameterComparisonList]
GO
/****** Object:  View [web].[TempIDView]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP VIEW IF EXISTS [web].[TempIDView]
GO
/****** Object:  UserDefinedFunction [web].[WfConditionTransitionList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[WfConditionTransitionList]
GO
/****** Object:  UserDefinedFunction [web].[OhlLists]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[OhlLists]
GO
/****** Object:  UserDefinedFunction [web].[RelayParameterList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayParameterList]
GO
/****** Object:  UserDefinedFunction [web].[FormulaAssignList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FormulaAssignList]
GO
/****** Object:  UserDefinedFunction [web].[RecloserAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RecloserAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[RecloserAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RecloserAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[FormulaList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FormulaList]
GO
/****** Object:  UserDefinedFunction [web].[LocationChangeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LocationChangeList]
GO
/****** Object:  UserDefinedFunction [web].[FolderList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FolderList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySetNomParamList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySetNomParamList]
GO
/****** Object:  UserDefinedFunction [web].[LocationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LocationList]
GO
/****** Object:  UserDefinedFunction [web].[TowerAssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[TowerAssetList]
GO
/****** Object:  UserDefinedFunction [web].[TowerAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[TowerAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[LoadSheddingGroupList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LoadSheddingGroupList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySettingList]
GO
/****** Object:  UserDefinedFunction [web].[RelResPatternList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelResPatternList]
GO
/****** Object:  UserDefinedFunction [web].[ATNodeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ATNodeList]
GO
/****** Object:  UserDefinedFunction [web].[LinkedTowersAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LinkedTowersAssetDeviceList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingComparisonDeltaList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySettingComparisonDeltaList]
GO
/****** Object:  UserDefinedFunction [web].[LoadSheddingGroupFeederList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LoadSheddingGroupFeederList]
GO
/****** Object:  UserDefinedFunction [web].[MntLocationTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntLocationTypeList]
GO
/****** Object:  UserDefinedFunction [web].[RelayParameterSetList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayParameterSetList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingComparisonDeltaTempList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySettingComparisonDeltaTempList]
GO
/****** Object:  UserDefinedFunction [web].[RelParValOrgList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelParValOrgList]
GO
/****** Object:  UserDefinedFunction [web].[RelParEnumItemList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelParEnumItemList]
GO
/****** Object:  UserDefinedFunction [web].[RelSetCompRemList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelSetCompRemList]
GO
/****** Object:  UserDefinedFunction [web].[FDCGetLocationList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCGetLocationList]
GO
/****** Object:  UserDefinedFunction [web].[RelayParameterPatternList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayParameterPatternList]
GO
/****** Object:  UserDefinedFunction [web].[RelayTechnoList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayTechnoList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingHistoryList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySettingHistoryList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySettingTypeList]
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingStatusList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelaySettingStatusList]
GO
/****** Object:  UserDefinedFunction [web].[AssignedNodesList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssignedNodesList]
GO
/****** Object:  UserDefinedFunction [web].[MntAssignedList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntAssignedList]
GO
/****** Object:  UserDefinedFunction [web].[LinkAssetTypesList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LinkAssetTypesList]
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[FDCRelParModelMappingList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[FDCRelParModelMappingList]
GO
/****** Object:  UserDefinedFunction [web].[RelParModelList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelParModelList]
GO
/****** Object:  UserDefinedFunction [web].[AssignedAssetsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssignedAssetsList]
GO
/****** Object:  UserDefinedFunction [web].[MntTechnologyList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntTechnologyList]
GO
/****** Object:  UserDefinedFunction [web].[LinkAssetsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LinkAssetsList]
GO
/****** Object:  UserDefinedFunction [web].[PowerSystemDataList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PowerSystemDataList]
GO
/****** Object:  UserDefinedFunction [web].[AssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetList]
GO
/****** Object:  UserDefinedFunction [web].[MntRefItemList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntRefItemList]
GO
/****** Object:  UserDefinedFunction [web].[MntGroupTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntGroupTypeList]
GO
/****** Object:  UserDefinedFunction [web].[MntAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntAssetTypeList]
GO
/****** Object:  UserDefinedFunction [web].[MntAssetTypeDescriptionList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntAssetTypeDescriptionList]
GO
/****** Object:  UserDefinedFunction [web].[MntFolderPathList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntFolderPathList]
GO
/****** Object:  UserDefinedFunction [web].[PowerSystemDataAssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[PowerSystemDataAssetList]
GO
/****** Object:  UserDefinedFunction [web].[MntPsGropuDataDefList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntPsGropuDataDefList]
GO
/****** Object:  UserDefinedFunction [web].[MntTextList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntTextList]
GO
/****** Object:  UserDefinedFunction [web].[MntFolderList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntFolderList]
GO
/****** Object:  UserDefinedFunction [web].[MntPhysicalValueTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MntPhysicalValueTypeList]
GO
/****** Object:  UserDefinedFunction [web].[zdelete_TestRotationAngle]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[zdelete_TestRotationAngle]
GO
/****** Object:  UserDefinedFunction [web].[uf_LastGSRWfState_StatusDescription]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_LastGSRWfState_StatusDescription]
GO
/****** Object:  UserDefinedFunction [web].[uf_GetPropertyValue]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_GetPropertyValue]
GO
/****** Object:  UserDefinedFunction [web].[uf_GetAssetTypeAttachmentFlag]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_GetAssetTypeAttachmentFlag]
GO
/****** Object:  UserDefinedFunction [web].[uf_GetAssessmentValueText]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_GetAssessmentValueText]
GO
/****** Object:  UserDefinedFunction [web].[uf_ATNodePathWeb]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_ATNodePathWeb]
GO
/****** Object:  UserDefinedFunction [web].[uf_ATNodeIDsPathWebByNodeId]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_ATNodeIDsPathWebByNodeId]
GO
/****** Object:  UserDefinedFunction [web].[uf_ATNodeIDsPathWeb]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_ATNodeIDsPathWeb]
GO
/****** Object:  UserDefinedFunction [web].[uf_AssetTypePathWeb]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_AssetTypePathWeb]
GO
/****** Object:  UserDefinedFunction [web].[uf_AssetTypeIDsPathWeb]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_AssetTypeIDsPathWeb]
GO
/****** Object:  UserDefinedFunction [web].[uf_ActionLocationPath]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[uf_ActionLocationPath]
GO
/****** Object:  UserDefinedFunction [web].[RelayParametersComparisonList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[RelayParametersComparisonList]
GO
/****** Object:  UserDefinedFunction [web].[MobAppMOList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[MobAppMOList]
GO
/****** Object:  UserDefinedFunction [web].[ManufacturerList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ManufacturerList]
GO
/****** Object:  UserDefinedFunction [web].[LambertToGPS]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[LambertToGPS]
GO
/****** Object:  UserDefinedFunction [web].[GetUserLocationsList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[GetUserLocationsList]
GO
/****** Object:  UserDefinedFunction [web].[GetUserLocations]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[GetUserLocations]
GO
/****** Object:  UserDefinedFunction [web].[GetAverageHealthScoreWater]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[GetAverageHealthScoreWater]
GO
/****** Object:  UserDefinedFunction [web].[GetAverageHealthScore]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[GetAverageHealthScore]
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeActionTemplates2]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetTypeActionTemplates2]
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeActionTemplates_test]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetTypeActionTemplates_test]
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeActionTemplates]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[AssetTypeActionTemplates]
GO
/****** Object:  UserDefinedFunction [web].[ActionTemplatesList]    Script Date: 11/6/2025 10:04:21 AM ******/
DROP FUNCTION IF EXISTS [web].[ActionTemplatesList]
GO
/****** Object:  UserDefinedFunction [web].[ActionTemplatesList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Ivan Petkoski
-- Create date: 2017-01-26
-- Description:	Get Action Templates For Asset Type
-- =============================================
CREATE FUNCTION [web].[ActionTemplatesList] 
(
	@MntTemplActionId UNIQUEIDENTIFIER,
	@language SMALLINT
)
RETURNS 
@ActionTypeTemplates TABLE 
(
	MntTemplActionID UNIQUEIDENTIFIER,
	Name NVARCHAR(250),
	Created DATETIME,
	Comment NVARCHAR(750),
	ShortName  NVARCHAR(50),
	CycleNumber NVARCHAR(50),
	CycleUnit NVARCHAR(50),
	ActionType NVARCHAR(100),
	ActionClass NVARCHAR(100),
	ActionPriority NVARCHAR(100)
)
AS
BEGIN
	-- Fill the table variable with the rows for your result se

	INSERT INTO @ActionTypeTemplates
	(
		MntTemplActionID,
		Name,
		Created,
		Comment,
		ShortName,
		CycleNumber,
		CycleUnit,
		ActionType,
		ActionClass,
		ActionPriority
	)
	SELECT 
		@MntTemplActionId,
		ta.Name,
		ta.Created,
		ta.Comment,
		ta.ShortName,
		--Cycle,
		CASE WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(RIGHT(ta.Cycle, 2), ':', '') END AS Cycle,
		CASE 
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'm', 'Month')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'y', 'Year')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'd', 'Day')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'q', 'Quarterly') END AS CycleUnit,
		tp.Description AS ActionType,
		cl.Description AS ActionClass,
		pr.Description AS ActionPriority
	FROM 
		web.MntTemplActionList(0) ta LEFT JOIN
		web.MntTextList(@language) tp ON ta.[Type] = tp.ItemIdx AND tp.ObjectName = 'ActionTemplType' LEFT JOIN
		web.MntTextList(@language) cl ON ta.[Class] = cl.ItemIdx AND cl.ObjectName = 'ActionTemplClass' LEFT JOIN
		web.MntTextList(@language) pr ON ta.[Priority] = pr.ItemIdx AND pr.ObjectName = 'ActionTemplPriority'
	WHERE 
		ta.Deleted IS NULL AND
		MntTemplActionId = @MntTemplActionId and
		cl.ItemIdx <> 2 --Commissioning


	RETURN 
END
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeActionTemplates]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Ivan Petkoski
-- Create date: 2017-01-26
-- Description:	Get Action Templates For Asset Type
-- =============================================

-- =============================================
-- Modified by:	Ivan Petkoski
-- Update date: 2022-11-16
-- Description:	
--   Added parameter OrderingTag 
--   In this case used for scheduling. Everything that starts with SCH will be taken into account for scheduling. Number (e.g. SCH1,2..)  will be used for sorting of actions.
-- =============================================

CREATE FUNCTION [web].[AssetTypeActionTemplates] 
(
	@AssetTypeID uniqueidentifier,
	@language SMALLINT
)
RETURNS 
@ActionTypeTemplates TABLE 
(
	MntTemplActionID UNIQUEIDENTIFIER,
	[Name] NVARCHAR(250),
	Created DATETIME,
	Comment NVARCHAR(750),
	ShortName  NVARCHAR(50),
	CycleNumber NVARCHAR(50),
	CycleUnit NVARCHAR(50),
	ActionType NVARCHAR(100),
	ActionClass NVARCHAR(100),
	ActionPriority NVARCHAR(100),
	OrderingTag NVARCHAR(50)
)
AS
BEGIN
	-- Fill the table variable with the rows for your result set
	

		-- Locate Active Maintenance Tree First
	DECLARE @MaintenanceTreeID AS uniqueidentifier;
	SELECT TOP 1 @MaintenanceTreeID = MntATTreeID FROM MntATTree WHERE ActiveMntStg = 1;

	DECLARE @ATNodesHavingAssetType TABLE(MntATNodeID uniqueidentifier);

	INSERT INTO @ATNodesHavingAssetType(MntATNodeID)
	SELECT MntATNodeID FROM MntATNode WHERE Deleted IS NULL AND TreeID = @MaintenanceTreeID AND AssetTypeID IS NOT NULL AND AssetTypeID = @AssetTypeID ;

	DECLARE @ATNodes TABLE(MntATNodeID uniqueidentifier, ATNodePathName nvarchar(300), ParentATNodeID uniqueidentifier, ActualMntATNodeID uniqueidentifier, HierarchyLevel int, AssetTypeIDOnNode uniqueidentifier);

	WITH ATNodeCTE (MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode ) AS
	(
	  SELECT
			MntATNodeID,
			CAST( ISNULL( DescriptionENU, (SELECT at.NameENU FROM MntAssetType at WHERE at.AssetTypeID = MntATNode.AssetTypeID ) ) AS nvarchar(300) ) AS ATNodePathName,
			ParentATNodeID,
			MntATNodeID AS ActualMntATNodeID,
			CAST( 0 AS int ) HierarchyLevel,
			AssetTypeID AS AssetTypeIDOnNode
	   FROM
		   MntATNode    
		WHERE
			Deleted IS NULL AND MntATNodeID IN (SELECT MntATNodeID FROM @ATNodesHavingAssetType)

	   UNION ALL

	   SELECT
			F.MntATNodeID,
			CAST ( ISNULL( PF.DescriptionENU, (SELECT at.NameENU FROM MntAssetType at WHERE at.AssetTypeID = PF.AssetTypeID ) ) + '/' + F.ATNodePathName AS nvarchar(300) )	AS ATNodePathName,
			PF.ParentATNodeID,
			PF.MntATNodeID AS ActualMntATNodeID,
			CAST( F.HierarchyLevel + 1 AS int) HierarchyLevel,
			PF.AssetTypeID AS AssetTypeIDOnNode
	   FROM
			MntATNode PF
			INNER JOIN ATNodeCTE F ON F.ParentATNodeID = PF.MntATNodeID 
	)
	INSERT INTO @ATNodes(MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode)
	SELECT MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode FROM ATNodeCTE;

	DECLARE @ActionTemplatesGlobal TABLE(MntTemplActionId uniqueidentifier);
	DECLARE @ATNodeID AS uniqueidentifier;

	DECLARE MyATNodes CURSOR FOR SELECT MntATNodeID FROM @ATNodesHavingAssetType;
	OPEN MyATNodes
	FETCH NEXT FROM MyATNodes INTO @ATNodeID
	WHILE @@FETCH_STATUS = 0
	BEGIN

		DECLARE @ActionTemplatesLocal TABLE(MntTemplActionId uniqueidentifier);

		INSERT INTO @ActionTemplatesLocal(MntTemplActionId)
		(
		SELECT templ_action.MntTemplActionId FROM @ATNodes atcte
		INNER JOIN MntTemplAction templ_action ON templ_action.MntATNodeID = atcte.ActualMntATNodeID
		WHERE atcte.AssetTypeIDOnNode IS NULL AND atcte.MntATNodeID = @ATNodeID AND templ_action.Deleted IS NULL
		UNION ALL 
		SELECT templ_action.MntTemplActionId FROM @ATNodes atcte 
		INNER JOIN MntTemplAction templ_action ON templ_action.AssetTypeId IS NOT NULL AND templ_action.AssetTypeId = atcte.AssetTypeIDOnNode
		WHERE atcte.AssetTypeIDOnNode IS NOT NULL AND atcte.MntATNodeID = @ATNodeID AND templ_action.MntATTreeID = @MaintenanceTreeID AND templ_action.Deleted IS NULL
		)

		INSERT INTO @ActionTemplatesGlobal(MntTemplActionId)
		SELECT MntTemplActionId FROM @ActionTemplatesLocal 
		WHERE MntTemplActionId NOT IN 
			(SELECT ie.MntTemplActionID FROM MntInheritEnd ie WHERE ie.Deleted IS NULL AND ie.MntATNodeID IN (SELECT atcte.ActualMntATNodeID FROM @ATNodes atcte WHERE atcte.MntATNodeID = @ATNodeID))
		AND MntTemplActionId NOT IN (SELECT MntTemplActionId FROM @ActionTemplatesGlobal);

		DELETE FROM @ActionTemplatesLocal;

		FETCH NEXT FROM MyATNodes INTO @ATNodeID
	END
	CLOSE MyATNodes
	DEALLOCATE MyATNodes

	INSERT INTO @ActionTypeTemplates
	(
		MntTemplActionID,
		Name,
		Created,
		Comment,
		ShortName,
		CycleNumber,
		CycleUnit,
		ActionType,
		ActionClass,
		ActionPriority,
		OrderingTag
	)
	SELECT 
		ta.MntTemplActionId,
		ta.Name,
		ta.Created,
		ta.Comment,
		ta.ShortName,
		--Cycle,
		CASE WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(RIGHT(ta.Cycle, 2), ':', '') END AS Cycle,
		CASE 
			WHEN ISNULL(ta.Cycle, '0') <> '0' AND LEFT(ta.Cycle, 1) = 'm' THEN REPLACE(LEFT(ta.Cycle, 1), 'm', 'Monthly')
			WHEN ISNULL(ta.Cycle, '0') <> '0' AND LEFT(ta.Cycle, 1) = 'y' THEN REPLACE(LEFT(ta.Cycle, 1), 'y', 'Yearly')
			WHEN ISNULL(ta.Cycle, '0') <> '0' AND LEFT(ta.Cycle, 1) = 'd' THEN REPLACE(LEFT(ta.Cycle, 1), 'd', 'Daily')
			WHEN ISNULL(ta.Cycle, '0') <> '0' AND LEFT(ta.Cycle, 1) = 'w' THEN REPLACE(LEFT(ta.Cycle, 1), 'w', 'Weekly')
			WHEN ISNULL(ta.Cycle, '0') <> '0' AND LEFT(ta.Cycle, 1) = 'q' THEN REPLACE(LEFT(ta.Cycle, 1), 'q', 'Quarterly') END AS CycleUnit,
		tp.Description AS ActionType,
		cl.Description AS ActionClass,
		pr.Description AS ActionPriority,
		ta.OrderingTag
	FROM 
		web.MntTemplActionList(@language) ta LEFT JOIN
		web.MntTextList(@language) tp ON ta.[Type] = tp.ItemIdx AND tp.ObjectName = 'ActionTemplType' LEFT JOIN
		web.MntTextList(@language) cl ON ta.[Class] = cl.ItemIdx AND cl.ObjectName = 'ActionTemplClass' LEFT JOIN
		web.MntTextList(@language) pr ON ta.[Priority] = pr.ItemIdx AND pr.ObjectName = 'ActionTemplPriority'
	WHERE 
		ta.Deleted IS NULL AND
		MntTemplActionId IN (SELECT MntTemplActionId FROM @ActionTemplatesGlobal) AND 
		cl.ItemIdx <> 2 --Commissioning


	RETURN 
END
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeActionTemplates_test]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[AssetTypeActionTemplates_test]
(
	@AssetTypeID uniqueidentifier,
	@language SMALLINT
)
RETURNS 
@ActionTypeTemplates TABLE 
(
	[TypeID] UNIQUEIDENTIFIER,
	[MntTemplActionID] UNIQUEIDENTIFIER,
	[Name] NVARCHAR(250),
	Created DATETIME,
	Comment NVARCHAR(750),
	ShortName  NVARCHAR(50),
	CycleNumber NVARCHAR(50),
	CycleUnit NVARCHAR(50),
	ActionType NVARCHAR(100),
	ActionClass NVARCHAR(100),
	ActionPriority NVARCHAR(100)
)
AS
BEGIN
	-- Fill the table variable with the rows for your result set
	

		-- Locate Active Maintenance Tree First
	DECLARE @MaintenanceTreeID AS uniqueidentifier;
	SELECT TOP 1 @MaintenanceTreeID = MntATTreeID FROM MntATTree WHERE ActiveMntStg = 1;

	DECLARE @ATNodesHavingAssetType TABLE(MntATNodeID uniqueidentifier);

	INSERT INTO @ATNodesHavingAssetType(MntATNodeID)
	SELECT MntATNodeID FROM MntATNode WHERE Deleted IS NULL AND TreeID = @MaintenanceTreeID AND AssetTypeID IS NOT NULL AND AssetTypeID = @AssetTypeID ;

	DECLARE @ATNodes TABLE(MntATNodeID uniqueidentifier, ATNodePathName nvarchar(300), ParentATNodeID uniqueidentifier, ActualMntATNodeID uniqueidentifier, HierarchyLevel int, AssetTypeIDOnNode uniqueidentifier);

	WITH ATNodeCTE (MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode ) AS
	(
	  SELECT
			MntATNodeID,
			CAST( ISNULL( DescriptionENU, (SELECT at.NameENU FROM MntAssetType at WHERE at.AssetTypeID = MntATNode.AssetTypeID ) ) AS nvarchar(300) ) AS ATNodePathName,
			ParentATNodeID,
			MntATNodeID AS ActualMntATNodeID,
			CAST( 0 AS int ) HierarchyLevel,
			AssetTypeID AS AssetTypeIDOnNode
	   FROM
		   MntATNode    
		WHERE
			Deleted IS NULL AND MntATNodeID IN (SELECT MntATNodeID FROM @ATNodesHavingAssetType)

	   UNION ALL

	   SELECT
			F.MntATNodeID,
			CAST ( ISNULL( PF.DescriptionENU, (SELECT at.NameENU FROM MntAssetType at WHERE at.AssetTypeID = PF.AssetTypeID ) ) + '/' + F.ATNodePathName AS nvarchar(300) )	AS ATNodePathName,
			PF.ParentATNodeID,
			PF.MntATNodeID AS ActualMntATNodeID,
			CAST( F.HierarchyLevel + 1 AS int) HierarchyLevel,
			PF.AssetTypeID AS AssetTypeIDOnNode
	   FROM
			MntATNode PF
			INNER JOIN ATNodeCTE F ON F.ParentATNodeID = PF.MntATNodeID 
	)
	INSERT INTO @ATNodes(MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode)
	SELECT MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode FROM ATNodeCTE;

	DECLARE @ActionTemplatesGlobal TABLE(MntTemplActionId uniqueidentifier);
	DECLARE @ATNodeID AS uniqueidentifier;

	DECLARE MyATNodes CURSOR FOR SELECT MntATNodeID FROM @ATNodesHavingAssetType;
	OPEN MyATNodes
	FETCH NEXT FROM MyATNodes INTO @ATNodeID
	WHILE @@FETCH_STATUS = 0
	BEGIN

		DECLARE @ActionTemplatesLocal TABLE(MntTemplActionId uniqueidentifier);

		INSERT INTO @ActionTemplatesLocal(MntTemplActionId)
		(
		SELECT templ_action.MntTemplActionId FROM @ATNodes atcte
		INNER JOIN MntTemplAction templ_action ON templ_action.MntATNodeID = atcte.ActualMntATNodeID
		WHERE atcte.AssetTypeIDOnNode IS NULL AND atcte.MntATNodeID = @ATNodeID AND templ_action.Deleted IS NULL
		UNION ALL 
		SELECT templ_action.MntTemplActionId FROM @ATNodes atcte 
		INNER JOIN MntTemplAction templ_action ON templ_action.AssetTypeId IS NOT NULL AND templ_action.AssetTypeId = atcte.AssetTypeIDOnNode
		WHERE atcte.AssetTypeIDOnNode IS NOT NULL AND atcte.MntATNodeID = @ATNodeID AND templ_action.MntATTreeID = @MaintenanceTreeID AND templ_action.Deleted IS NULL
		)

		INSERT INTO @ActionTemplatesGlobal(MntTemplActionId)
		SELECT MntTemplActionId FROM @ActionTemplatesLocal 
		WHERE MntTemplActionId NOT IN 
			(SELECT ie.MntTemplActionID FROM MntInheritEnd ie WHERE ie.Deleted IS NULL AND ie.MntATNodeID IN (SELECT atcte.ActualMntATNodeID FROM @ATNodes atcte WHERE atcte.MntATNodeID = @ATNodeID))
		AND MntTemplActionId NOT IN (SELECT MntTemplActionId FROM @ActionTemplatesGlobal);

		DELETE FROM @ActionTemplatesLocal;

		FETCH NEXT FROM MyATNodes INTO @ATNodeID
	END
	CLOSE MyATNodes
	DEALLOCATE MyATNodes

	INSERT INTO @ActionTypeTemplates
	(
		TypeID,
		MntTemplActionID,
		Name,
		Created,
		Comment,
		ShortName,
		CycleNumber,
		CycleUnit,
		ActionType,
		ActionClass,
		ActionPriority
	)
	SELECT 
		@AssetTypeID,
		ta.MntTemplActionId,
		ta.Name,
		ta.Created,
		ta.Comment,
		ta.ShortName,
		--Cycle,
		CASE WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(RIGHT(ta.Cycle, 2), ':', '') END AS Cycle,
		CASE 
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'm', 'Month')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'y', 'Year')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'd', 'Day')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'q', 'Quarterly') END AS CycleUnit,
		tp.Description AS ActionType,
		cl.Description AS ActionClass,
		pr.Description AS ActionPriority
	FROM 
		web.MntTemplActionList(@language) ta LEFT JOIN
		web.MntTextList(@language) tp ON ta.[Type] = tp.ItemIdx AND tp.ObjectName = 'ActionTemplType' LEFT JOIN
		web.MntTextList(@language) cl ON ta.[Class] = cl.ItemIdx AND cl.ObjectName = 'ActionTemplClass' LEFT JOIN
		web.MntTextList(@language) pr ON ta.[Priority] = pr.ItemIdx AND pr.ObjectName = 'ActionTemplPriority'
	WHERE 
		ta.Deleted IS NULL AND
		MntTemplActionId IN (SELECT MntTemplActionId FROM @ActionTemplatesGlobal) AND 
		cl.ItemIdx <> 2 --Commissioning


	RETURN 
END
GO
/****** Object:  UserDefinedFunction [web].[AssetTypeActionTemplates2]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[AssetTypeActionTemplates2] 
(
	@AssetTypeID uniqueidentifier,
	@language SMALLINT
)
RETURNS 
@ActionTypeTemplates TABLE 
(
	[TypeID] UNIQUEIDENTIFIER,
	[MntTemplActionID] UNIQUEIDENTIFIER,
	[Name] NVARCHAR(250),
	Created DATETIME,
	Comment NVARCHAR(750),
	ShortName  NVARCHAR(50),
	CycleNumber NVARCHAR(50),
	CycleUnit NVARCHAR(50),
	ActionType NVARCHAR(100),
	ActionClass NVARCHAR(100),
	ActionPriority NVARCHAR(100)
)
AS
BEGIN
	-- Fill the table variable with the rows for your result set
	

		-- Locate Active Maintenance Tree First
	DECLARE @MaintenanceTreeID AS uniqueidentifier;
	SELECT TOP 1 @MaintenanceTreeID = MntATTreeID FROM MntATTree WHERE ActiveMntStg = 1;

	DECLARE @ATNodesHavingAssetType TABLE(MntATNodeID uniqueidentifier);

	INSERT INTO @ATNodesHavingAssetType(MntATNodeID)
	SELECT MntATNodeID FROM MntATNode WHERE Deleted IS NULL AND TreeID = @MaintenanceTreeID AND AssetTypeID IS NOT NULL AND AssetTypeID = @AssetTypeID ;

	DECLARE @ATNodes TABLE(MntATNodeID uniqueidentifier, ATNodePathName nvarchar(300), ParentATNodeID uniqueidentifier, ActualMntATNodeID uniqueidentifier, HierarchyLevel int, AssetTypeIDOnNode uniqueidentifier);

	WITH ATNodeCTE (MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode ) AS
	(
	  SELECT
			MntATNodeID,
			CAST( ISNULL( DescriptionENU, (SELECT at.NameENU FROM MntAssetType at WHERE at.AssetTypeID = MntATNode.AssetTypeID ) ) AS nvarchar(300) ) AS ATNodePathName,
			ParentATNodeID,
			MntATNodeID AS ActualMntATNodeID,
			CAST( 0 AS int ) HierarchyLevel,
			AssetTypeID AS AssetTypeIDOnNode
	   FROM
		   MntATNode    
		WHERE
			Deleted IS NULL AND MntATNodeID IN (SELECT MntATNodeID FROM @ATNodesHavingAssetType)

	   UNION ALL

	   SELECT
			F.MntATNodeID,
			CAST ( ISNULL( PF.DescriptionENU, (SELECT at.NameENU FROM MntAssetType at WHERE at.AssetTypeID = PF.AssetTypeID ) ) + '/' + F.ATNodePathName AS nvarchar(300) )	AS ATNodePathName,
			PF.ParentATNodeID,
			PF.MntATNodeID AS ActualMntATNodeID,
			CAST( F.HierarchyLevel + 1 AS int) HierarchyLevel,
			PF.AssetTypeID AS AssetTypeIDOnNode
	   FROM
			MntATNode PF
			INNER JOIN ATNodeCTE F ON F.ParentATNodeID = PF.MntATNodeID 
	)
	INSERT INTO @ATNodes(MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode)
	SELECT MntATNodeID, ATNodePathName, ParentATNodeID, ActualMntATNodeID, HierarchyLevel, AssetTypeIDOnNode FROM ATNodeCTE;

	DECLARE @ActionTemplatesGlobal TABLE(MntTemplActionId uniqueidentifier);
	DECLARE @ATNodeID AS uniqueidentifier;

	DECLARE MyATNodes CURSOR FOR SELECT MntATNodeID FROM @ATNodesHavingAssetType;
	OPEN MyATNodes
	FETCH NEXT FROM MyATNodes INTO @ATNodeID
	WHILE @@FETCH_STATUS = 0
	BEGIN

		DECLARE @ActionTemplatesLocal TABLE(MntTemplActionId uniqueidentifier);

		INSERT INTO @ActionTemplatesLocal(MntTemplActionId)
		(
		SELECT templ_action.MntTemplActionId FROM @ATNodes atcte
		INNER JOIN MntTemplAction templ_action ON templ_action.MntATNodeID = atcte.ActualMntATNodeID
		WHERE atcte.AssetTypeIDOnNode IS NULL AND atcte.MntATNodeID = @ATNodeID AND templ_action.Deleted IS NULL
		UNION ALL 
		SELECT templ_action.MntTemplActionId FROM @ATNodes atcte 
		INNER JOIN MntTemplAction templ_action ON templ_action.AssetTypeId IS NOT NULL AND templ_action.AssetTypeId = atcte.AssetTypeIDOnNode
		WHERE atcte.AssetTypeIDOnNode IS NOT NULL AND atcte.MntATNodeID = @ATNodeID AND templ_action.MntATTreeID = @MaintenanceTreeID AND templ_action.Deleted IS NULL
		)

		INSERT INTO @ActionTemplatesGlobal(MntTemplActionId)
		SELECT MntTemplActionId FROM @ActionTemplatesLocal 
		WHERE MntTemplActionId NOT IN 
			(SELECT ie.MntTemplActionID FROM MntInheritEnd ie WHERE ie.Deleted IS NULL AND ie.MntATNodeID IN (SELECT atcte.ActualMntATNodeID FROM @ATNodes atcte WHERE atcte.MntATNodeID = @ATNodeID))
		AND MntTemplActionId NOT IN (SELECT MntTemplActionId FROM @ActionTemplatesGlobal);

		DELETE FROM @ActionTemplatesLocal;

		FETCH NEXT FROM MyATNodes INTO @ATNodeID
	END
	CLOSE MyATNodes
	DEALLOCATE MyATNodes

	INSERT INTO @ActionTypeTemplates
	(
		TypeID,
		MntTemplActionID,
		Name,
		Created,
		Comment,
		ShortName,
		CycleNumber,
		CycleUnit,
		ActionType,
		ActionClass,
		ActionPriority
	)
	SELECT 
		@AssetTypeID,
		ta.MntTemplActionId,
		ta.Name,
		ta.Created,
		ta.Comment,
		ta.ShortName,
		--Cycle,
		CASE WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(RIGHT(ta.Cycle, 2), ':', '') END AS Cycle,
		CASE 
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'm', 'Month')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'y', 'Year')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'd', 'Day')
			WHEN ISNULL(ta.Cycle, '0') <> '0' THEN REPLACE(LEFT(ta.Cycle, 1), 'q', 'Quarterly') END AS CycleUnit,
		tp.Description AS ActionType,
		cl.Description AS ActionClass,
		pr.Description AS ActionPriority
	FROM 
		web.MntTemplActionList(@language) ta LEFT JOIN
		web.MntTextList(@language) tp ON ta.[Type] = tp.ItemIdx AND tp.ObjectName = 'ActionTemplType' LEFT JOIN
		web.MntTextList(@language) cl ON ta.[Class] = cl.ItemIdx AND cl.ObjectName = 'ActionTemplClass' LEFT JOIN
		web.MntTextList(@language) pr ON ta.[Priority] = pr.ItemIdx AND pr.ObjectName = 'ActionTemplPriority'
	WHERE 
		ta.Deleted IS NULL AND
		MntTemplActionId IN (SELECT MntTemplActionId FROM @ActionTemplatesGlobal) AND 
		cl.ItemIdx <> 2 --Commissioning


	RETURN 
END
GO
/****** Object:  UserDefinedFunction [web].[GetAverageHealthScore]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[GetAverageHealthScore]
(
	@Group NVARCHAR(50)
)
RETURNS FLOAT
AS
BEGIN
	
	DECLARE @AvgScore FLOAT 

	SELECT	
		@AvgScore = ROUND(AVG(CAST(h.AlertClassIndex AS FLOAT)), 1) 
	FROM
		CmHealthIndex h INNER JOIN
		MntAsset a ON h.HealthIndexId = a.AssetId INNER JOIN
		MntAssetType t ON a.AssetTypeId = t.AssetTypeId INNER JOIN
		MntGroupType g ON t.MntGroupTypeId = g.MntGroupTypeId INNER JOIN
		MntFolderPath f ON a.FolderId = f.FolderID LEFT JOIN
		MntDevice d ON a.assetId = d.assetId 
	WHERE
		a.Deleted IS NULL AND
		f.Deleted IS NULL AND
		g.GroupType IN ('CB', 'PT')


	RETURN @AvgScore

END
GO
/****** Object:  UserDefinedFunction [web].[GetAverageHealthScoreWater]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[GetAverageHealthScoreWater]
(
	@Group NVARCHAR(50)
)
RETURNS FLOAT
AS
BEGIN
	
	DECLARE @AvgScore FLOAT 

	SELECT	
		@AvgScore = ROUND(AVG(CAST(h.AlertClassIndex AS FLOAT)), 1) 
	FROM
		CmHealthIndex h INNER JOIN
		MntAsset a ON h.HealthIndexId = a.AssetId INNER JOIN
		MntAssetType t ON a.AssetTypeId = t.AssetTypeId INNER JOIN
		MntGroupType g ON t.MntGroupTypeId = g.MntGroupTypeId INNER JOIN
		MntFolderPath f ON a.FolderId = f.FolderID LEFT JOIN
		MntDevice d ON a.assetId = d.assetId 
	WHERE
		a.Deleted IS NULL AND
		f.Deleted IS NULL AND
		g.GroupType IN ('CB', 'PT')


	RETURN @AvgScore

END
GO
/****** Object:  UserDefinedFunction [web].[GetUserLocations]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[GetUserLocations] (@UserId UNIQUEIDENTIFIER)
RETURNS  @Finall TABLE (LocationId UNIQUEIDENTIFIER)
AS BEGIN 

	DECLARE @Tot INT,@Ref INT,@Cmd NVARCHAR(MAX),@Br INT , @UK INT ,@LocationID UNIQUEIDENTIFIER
	DECLARE @Group TABLE (GroupId UNIQUEIDENTIFIER)
	DECLARE @Check TABLE (GroupId UNIQUEIDENTIFIER)
	DECLARE @Filter TABLE (RN INT IDENTITY(1,1),LocationId UNIQUEIDENTIFIER  )

	INSERT INTO @Group (GroupId)
		SELECT DISTINCT	
			GroupId
		FROM UsrUsersGroups WHERE UserID = @UserId

	INSERT INTO @Check (GroupId)
		SELECT DISTINCT 
			GroupID 
		FROM UsrInvisibleObjects  
		WHERE TypeId = 'E15FF72B-51BB-43A4-B1E5-8D6FD71E7D3F'
			AND ObjectInvisible=0 
			AND  GroupID IN 
				(SELECT GroupId FROM UsrUsersGroups WHERE UserID =  @UserId)
	
	SELECT @Tot = COUNT(*) FROM @Check
	IF @Tot > 0 
		BEGIN 
			--DELETE FROM @Group WHERE GroupID NOT IN (SELECT GroupId FROM @Check)

			INSERT INTO @Finall (LocationId)
			SELECT DISTINCT 
				LocationId
			FROM web.LocationVisibilityWorking 
			WHERE UserGroupId IN 
				(SELECT GroupId FROM @Check)
			
			INSERT INTO @Filter (LocationId)
			SELECT DISTINCT 
				ObjectID
			FROM UsrInvisibleObjects  
			WHERE TypeId = 'E15FF72B-51BB-43A4-B1E5-8D6FD71E7D3F' 
			AND ObjectInvisible=1
			AND GroupID IN 
				(SELECT GroupId FROM @Group)

			SET @Br =0
			SELECT @UK =MAX(RN) FROM @Filter
			WHILE @Br<@Uk
				BEGIN
					SET @Br =@Br+1
					SELECT @LocationID = LocationId  FROM @Filter WHERE RN=@Br

					DELETE FROM @Finall WHERE LocationId IN 
						(SELECT FolderId FROM dbo.MntFolderPath WHERE FolderPath LIKE '%'+CAST(@LocationID AS VARCHAR(500))+'%')
				END

			RETURN
		END	
	ELSE 
		BEGIN
			INSERT INTO @Finall (LocationId)
			SELECT DISTINCT 
				LocationId
			FROM web.LocationVisibilityWorking 
			WHERE UserGroupId IN 
				(SELECT GroupId FROM @Group)

			INSERT INTO @Filter (LocationId)
			SELECT DISTINCT 
				ObjectID
			FROM UsrInvisibleObjects  
			WHERE TypeId = 'E15FF72B-51BB-43A4-B1E5-8D6FD71E7D3F' 
			AND ObjectInvisible=1
			AND GroupID IN 
				(SELECT GroupId FROM @Group)

			SET @Br =0
			SELECT @UK =MAX(RN) FROM @Filter
			WHILE @Br<@Uk
				BEGIN
					SET @Br =@Br+1
					SELECT @LocationID = LocationId  FROM @Filter WHERE RN=@Br

					DELETE FROM @Finall WHERE LocationId IN 
						(SELECT FolderId FROM dbo.MntFolderPath WHERE FolderPath LIKE '%'+CAST(@LocationID AS VARCHAR(500))+'%')
				END
				RETURN
		END 

		RETURN
END
GO
/****** Object:  UserDefinedFunction [web].[GetUserLocationsList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[GetUserLocationsList] (@UserId UNIQUEIDENTIFIER)
RETURNS  @Finall TABLE (LocationId UNIQUEIDENTIFIER)
AS BEGIN 

	DECLARE @Tot INT,@Ref INT,@Cmd NVARCHAR(MAX),@Br INT , @UK INT ,@LocationID UNIQUEIDENTIFIER
	DECLARE @Group TABLE (GroupId UNIQUEIDENTIFIER)
	DECLARE @Check TABLE (GroupId UNIQUEIDENTIFIER)
	DECLARE @Filter TABLE (RN INT IDENTITY(1,1),LocationId UNIQUEIDENTIFIER  )

	INSERT INTO @Group (GroupId)
		SELECT DISTINCT	
			GroupId
		FROM UsrUsersGroups WHERE UserID = @UserId

	INSERT INTO @Check (GroupId)
		SELECT DISTINCT 
			GroupID 
		FROM UsrInvisibleObjects  
		WHERE TypeId = 'E15FF72B-51BB-43A4-B1E5-8D6FD71E7D3F'
			AND ObjectInvisible=0 
			AND  GroupID IN 
				(SELECT GroupId FROM UsrUsersGroups WHERE UserID =  @UserId)
	
	SELECT @Tot = COUNT(*) FROM @Check
	IF @Tot > 0 
		BEGIN 
			--DELETE FROM @Group WHERE GroupID NOT IN (SELECT GroupId FROM @Check)

			INSERT INTO @Finall (LocationId)
			SELECT DISTINCT 
				LocationId
			FROM web.LocationVisibilityWorking 
			WHERE UserGroupId IN 
				(SELECT GroupId FROM @Check)
			
			INSERT INTO @Filter (LocationId)
			SELECT DISTINCT 
				ObjectID
			FROM UsrInvisibleObjects  
			WHERE TypeId = 'E15FF72B-51BB-43A4-B1E5-8D6FD71E7D3F' 
			AND ObjectInvisible=1
			AND GroupID IN 
				(SELECT GroupId FROM @Group)

			SET @Br =0
			SELECT @UK =MAX(RN) FROM @Filter
			WHILE @Br<@Uk
				BEGIN
					SET @Br =@Br+1
					SELECT @LocationID = LocationId  FROM @Filter WHERE RN=@Br

					DELETE FROM @Finall WHERE LocationId IN 
						(SELECT FolderId FROM dbo.MntFolderPath WHERE FolderPath LIKE '%'+CAST(@LocationID AS VARCHAR(500))+'%')
				END

			RETURN
		END	
	ELSE 
		BEGIN
			INSERT INTO @Finall (LocationId)
			SELECT DISTINCT 
				LocationId
			FROM web.LocationVisibilityWorking 
			WHERE UserGroupId IN 
				(SELECT GroupId FROM @Group)

			INSERT INTO @Filter (LocationId)
			SELECT DISTINCT 
				ObjectID
			FROM UsrInvisibleObjects  
			WHERE TypeId = 'E15FF72B-51BB-43A4-B1E5-8D6FD71E7D3F' 
			AND ObjectInvisible=1
			AND GroupID IN 
				(SELECT GroupId FROM @Group)

			SET @Br =0
			SELECT @UK =MAX(RN) FROM @Filter
			WHILE @Br<@Uk
				BEGIN
					SET @Br =@Br+1
					SELECT @LocationID = LocationId  FROM @Filter WHERE RN=@Br

					DELETE FROM @Finall WHERE LocationId IN 
						(SELECT FolderId FROM dbo.MntFolderPath WHERE FolderPath LIKE '%'+CAST(@LocationID AS VARCHAR(500))+'%')
				END
				RETURN
		END 

		RETURN
END
GO
/****** Object:  UserDefinedFunction [web].[LambertToGPS]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LambertToGPS] (@Xlambert FLOAT , @YLambert FLOAT , @LambertVersion INT )


RETURNS 
@Coordinates TABLE 
	(
		Longitude FLOAT,
		Latitude FLOAT
	)
AS

BEGIN
/*
' |--------------------------------------------------------------------------------------------------------------------------------|
' | Const | 1 'Lambert I | 2 'Lambert II | 3 'Lambert III | 4 'Lambert IV | 5 'Lambert II Etendue | 6 'Lambert 93 | 7 'Lambert72   |
' |-------|--------------|---------------|----------------|---------------|-----------------------|---------------|----------------|
' |    n  | 0.7604059656 |  0.7289686274 |   0.6959127966 | 0.6712679322  |    0.7289686274       |  0.7256077650 |  0.7716421928  |
' |-------|--------------|---------------|----------------|---------------|-----------------------|---------------|----------------|
' |    c  | 11603796.98  |  11745793.39  |   11947992.52  | 12136281.99   |    11745793.39        |  11754255.426 |11565915.812935 |
' |-------|--------------|---------------|----------------|---------------|-----------------------|---------------|----------------|
' |    Xs |   600000.0   |    600000.0   |   600000.0     |      234.358  |    600000.0           |     700000.0  | 150000.01256   |
' |-------|--------------|---------------|----------------|---------------|-----------------------|---------------|----------------|
' |    Ys | 5657616.674  |  6199695.768  |   6791905.085  |  7239161.542  |    8199695.768        | 12655612.050  | 5400088.4378   |
' |---------------------------------------------------------------------------------------------------------------|----------------|
*/



DECLARE  @a FLOAT, @f FLOAT, @b FLOAT,@e FLOAT, @he FLOAT,@n FLOAT,@c FLOAT,
	@Xs FLOAT , @Ys FloAT, @LambdaC FLOAT,@Lambda FLOAT, @Gamma FLOAT ,@Phi FLOAT,@NN FLOAT, @NHeCosPhi FLOAT,@X FLOAT, 
	@Y FLOAT, @Z FLOAT,@FX FLOAT, @FY FLOAT ,@FZ FLOAT,@D FLOAT,@Rx FLOAT, @Ry FLOAT , @Rz FLOAT, @Tx FLOAT, @Ty FLOAT,
	@Tz FLOAT,@Dp1 FLOAT,@R2 FLOAT, @R3 FLOAT , @ae2 FLOAT ,@Phi0 FLOAT, @Phi1 FLOAT, @R FLOAT,@L FLOAT,
	@ExpLi FLOAT,@Phiim1 FLOAT,@ESinP FLOAT,@Miaou FLOAT,@Phiip1 FLOAT


SET @a = 6378249.2   
SET @f =  1/293.466021 
SET @b = @a*(1-@f)
SET @e = SQRT((@a*@a - @b*@b)/(@a*@a))

SET @he = 0.0

SET @n= CASE 
			WHEN @LambertVersion = 1 THEN 0.7604059656
			WHEN @LambertVersion = 2 THEN 0.7289686274
			WHEN @LambertVersion = 3 THEN 0.6959127966
			WHEN @LambertVersion = 4 THEN 0.6712679322
			WHEN @LambertVersion = 5 THEN 0.7289686274   
			WHEN @LambertVersion = 6 THEN 0.7256077650
			WHEN @LambertVersion = 7 THEN 0.7716421928
			ELSE 0
		END

SET @c  = CASE 
			WHEN @LambertVersion = 1 THEN 11603796.98
			WHEN @LambertVersion = 2 THEN 11745793.39
			WHEN @LambertVersion = 3 THEN 11947992.52 
			WHEN @LambertVersion = 4 THEN 12136281.99
			WHEN @LambertVersion = 5 THEN 11745793.39    
			WHEN @LambertVersion = 6 THEN 11754255.426
			WHEN @LambertVersion = 7 THEN 11565915.812935
			ELSE 0
		END

SET @Xs = CASE 
			WHEN @LambertVersion = 1 THEN 600000.0
			WHEN @LambertVersion = 2 THEN 600000.0
			WHEN @LambertVersion = 3 THEN 600000.0
			WHEN @LambertVersion = 4 THEN 234.358
			WHEN @LambertVersion = 5 THEN 600000.0   
			WHEN @LambertVersion = 6 THEN 700000.0
			WHEN @LambertVersion = 7 THEN 150000.01256
			ELSE 0 
		END

SET @Ys = CASE 
			WHEN @LambertVersion = 1 THEN 5657616.674
			WHEN @LambertVersion = 2 THEN 6199695.768
			WHEN @LambertVersion = 3 THEN 6791905.085
			WHEN @LambertVersion = 4 THEN 7239161.542
			WHEN @LambertVersion = 5 THEN 8199695.768
			WHEN @LambertVersion = 6 THEN 12655612.050
			WHEN @LambertVersion = 7 THEN 5400088.4378
			ELSE 0
		END

SET @LambdaC = 2.337229167 * PI()/180.00
SET @Gamma = ATAN ((@XLambert-@Xs)/(@Ys-@YLambert))
SET @Lambda =  CASE WHEN @LambertVersion = 7 THEN 0.076042943+(1 / @n) * (0.000142043 + @Gamma) ELSE @LambdaC + @Gamma /@n END 

SET @R = SQRT((POWER (@XLambert-@Xs,2)	+ POWER (@YLambert-@Ys,2)))
SET @L = (-1.00/@n)*LOG(ABS(@R/@c))

SET @ExpLi = EXP(@L)
SET @Phiim1 = 2.00*ATAN(@ExpLi)-PI()/2.00
SET @ESinP = @e * SIN(@Phiim1)
SET @Miaou = (1.00+@ESinP)/(1.00-@ESinP)
SET @Miaou = POWER (@Miaou, @e/2)
SET @Phi = 2.00*ATAN(@Miaou*@ExpLi)-PI()/2.00

 WHILE(ABS(@Phi-@Phiim1)>=0.00000000001)
 BEGIN
	SET @ESinP = @e * SIN(@Phi)
    SET @Miaou = (1.00+@ESinP)/(1.00-@ESinP)
    SET @Miaou = POWER(@Miaou, @e/2.00)
    SET @Phiip1 = 2.00*ATAN((@Miaou)*@ExpLi)-PI()/2.00
    SET @Phiim1 = @Phi
    SET @Phi = @Phiip1
 END


SET @NN= @a/SQRT(1.00-POWER(@e*SIN(@Phi),2.00))

SET @NHeCosPhi = (@NN+@he)*COS(@Phi)
SET @X = @NHeCosPhi*COS(@Lambda)
SET @Y = @NHeCosPhi*SIN(@Lambda)
SET @Z = (@NN*(1.00-@e*@e)+@he)*SIN(@Phi)


SET @D = 0.00
SET @Rx = 0.00
SET @Ry= 0.00
SET @Rz = 0.00
SET @Tx = -168.00
SET @Ty = -060.00
SET @Tz =  320.00


SET @Dp1 = 1.00 + @D
SET @FX = @Tx+@X*@Dp1+@Z*@Ry-@Y*@Rz
SET @FY =@Ty+@Y*@Dp1+@X*@Rz-@Z*@Rx
SET @FZ =@Tz+@Z*@Dp1+@Y*@Rx-@X*@Ry

SET @a = CASE WHEN @LambertVersion = 7 THEN 6378388.0 ELSE 6378137.0 END     
SET @f = CASE WHEN @LambertVersion = 7 THEN 1.00 / 297.0 ELSE 1.00/298.257223563 END
SET @b = @a*(1.00-@f)
SET @e = SQRT((@a*@a - @b*@b)/(@a*@a))


SET @Lambda = ATAN(@FY/@FX)
SET @R2 = SQRT((@FX*@FX)+(@FY*@FY))
SET @R3 = SQRT((@R2*@R2)+(@FZ*@FZ))
SET @ae2 = @a*@e*@e

SET @Phi0 = ATAN(@FZ/(@R2*(1.00-@ae2/@R3)))
SET @Phi1 = ATAN((@FZ/@R2)*1.00/(1.00-@ae2*COS(@Phi0)/(@R2*SQRT(1.00-(@e*SIN(@Phi0))*(@e*SIN(@Phi0))))))


WHILE(ABS(@Phi1-@Phi0)>0.00000000001)
	BEGIN
         SET @Phi1 = ATAN((@FZ/@R2)*1/(1-@ae2*COS(@Phi0)/(@R2*SQRT(1-(@e*SIN(@Phi0))*(@e*SIN(@Phi0))))))
         SET @Phi0 = @Phi1
    END
SET @Phi = @Phi1

INSERT INTO @Coordinates (Longitude,Latitude)
SELECT @Lambda * 180.00 / PI()  AS Longitude , @Phi * 180.00 / PI() AS Latitude


RETURN

END 

GO
/****** Object:  UserDefinedFunction [web].[ManufacturerList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ManufacturerList] (@mntGroupTypeID UNIQUEIDENTIFIER)
RETURNS @tbl TABLE
(
	RecordID INT PRIMARY KEY,
	Manufacturer NVARCHAR(200),
	MntGroupTypeID UNIQUEIDENTIFIER
)
AS

BEGIN

	INSERT INTO @tbl
	(
		RecordID, 
		Manufacturer,
		MntGroupTypeID
	)
	SELECT 
		ROW_NUMBER() OVER (ORDER BY (SELECT 0)),
		tbl.Manufacturer, 
		tbl.MntGroupTypeID
	FROM
		(
			SELECT DISTINCT
				at.Manufacturer,
				at.MntGroupTypeID
			FROM
				dbo.MntAssetType at
			WHERE 
				at.Deleted IS NULL AND 
				at.Manufacturer IS NOT NULL AND
				at.MntGroupTypeID = ISNULL(@mntGroupTypeID, at.MntGroupTypeID)
		) tbl


	RETURN

END
GO
/****** Object:  UserDefinedFunction [web].[MobAppMOList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--*** SQL Script for CREATE Function ***--

CREATE FUNCTION [web].[MobAppMOList]
(
       @MntActionId UNIQUEIDENTIFIER
)
RETURNS @MO_List TABLE
(
       LocationPath NVARCHAR(750), 
       OrderNr NVARCHAR(50), 
       CreateDate DATETIME, 
       Comment NVARCHAR(500), 
       [Description] NVARCHAR(500), 
       AssetId UNIQUEIDENTIFIER, 
       FolderId UNIQUEIDENTIFIER, 
       MntWorkOrderID UNIQUEIDENTIFIER
)
AS
BEGIN

    DECLARE @ActionFolderId UNIQUEIDENTIFIER, @ActionAssetId UNIQUEIDENTIFIER, @SelectedWorkOrderId UNIQUEIDENTIFIER, @StationId UNIQUEIDENTIFIER
       
       SELECT 
              @ActionFolderId = a.FolderId, 
              @ActionAssetId = a.AssetId, 
              @SelectedWorkOrderId = a.MntWorkOrderId
       FROM 
              MntAction a 
       WHERE 
              a.Deleted IS NULL AND
              a.MntActionId = @MntActionId 


       IF (@ActionAssetId IS NOT NULL AND @ActionFolderId IS NULL)
       BEGIN
              
              SELECT
                     @StationId = f.StationId
              FROM
                     MntAsset a INNER JOIN
                     MntFolder f ON a.FolderId = f.FolderId
              WHERE
                     a.Deleted IS NULL AND
                     f.Deleted IS NULL AND
                     a.AssetId = @ActionAssetId

              
              --Get Corrective Orders for Asset from the Action
              INSERT INTO @MO_List
              SELECT 
                     REPLACE(REPLACE(REPLACE(f.LocationPathENU, '__IPS/HV South Pilot/', ''), '110 kV - 220 kV/', ''), '38 kV/', '') AS LocationPath,
                     w.WorkOrderNr,
                     w.CreateDate,
                     w.Comment,
                     w.[Description],
                     w.AssetID,
                     w.FolderID,
                     w.MntWorkOrderId
              FROM
                     MntWorkOrder w INNER JOIN
                     MntAsset a ON w.AssetID = a.AssetId INNER JOIN
                     MntFolderPath f ON a.FolderID = f.FolderID
              WHERE
                     w.Deleted IS NULL AND
                     f.Deleted IS NULL AND
                     a.Deleted IS NULL AND
                     w.AssetID IS NOT NULL AND
                     w.ExecutedDate IS NULL AND
                     w.AssetID = @ActionAssetId AND
                     w.WorkOrderTypeId = '13B7562C-6A2D-4A2F-9E89-FE223F6902DD' AND
                     w.MntWorkOrderId <> ISNULL(@SelectedWorkOrderId, '00000000-0000-0000-0000-000000000000')
       END
       ELSE IF (@ActionAssetId IS NULL AND @ActionFolderId IS NOT NULL)
       BEGIN
              
              SELECT
                     @StationId = f.StationId
              FROM
                     MntFolder f 
              WHERE
                     f.Deleted IS NULL AND
                     f.FolderId = @ActionFolderId

              
              --Get Corrective Orders for Location from the Action
              INSERT INTO @MO_List
              SELECT 
                     REPLACE(REPLACE(REPLACE(f.LocationPathENU, '__IPS/HV South Pilot/', ''), '110 kV - 220 kV/', ''), '38 kV/', '') AS LocationPath,
                     w.WorkOrderNr,
                     w.CreateDate,
                     w.Comment,
                     w.[Description],
                     w.AssetID,
                     w.FolderID,
                     w.MntWorkOrderId
              FROM
                     MntWorkOrder w INNER JOIN
                     MntFolderPath f ON w.FolderID = f.FolderID
              WHERE
                     w.Deleted IS NULL AND
                     f.Deleted IS NULL AND
                     w.AssetID IS NULL AND
                     w.FolderID IS NOT NULL AND
                     w.ExecutedDate IS NULL AND
                     w.FolderID = @ActionFolderId AND
                     w.WorkOrderTypeId = '13B7562C-6A2D-4A2F-9E89-FE223F6902DD' AND
                     w.MntWorkOrderId <> ISNULL(@SelectedWorkOrderId, '00000000-0000-0000-0000-000000000000')
       END

       --Get Corrective Orders for Station of WO Asset/Location
       INSERT INTO @MO_List
       SELECT 
              REPLACE(REPLACE(REPLACE(f.LocationPathENU, '__IPS/HV South Pilot/', ''), '110 kV - 220 kV/', ''), '38 kV/', '') AS LocationPath,
              w.WorkOrderNr,
              w.CreateDate,
              w.Comment,
              w.[Description],
              w.AssetID,
              w.FolderID,
              w.MntWorkOrderId
       FROM
              MntWorkOrder w INNER JOIN
              MntFolderPath f ON w.FolderID = f.FolderID
       WHERE
              w.Deleted IS NULL AND
              f.Deleted IS NULL AND
              w.AssetID IS NULL AND
              w.FolderID IS NOT NULL AND
              w.ExecutedDate IS NULL AND
              w.FolderID = @StationId AND
              w.WorkOrderTypeId = '13B7562C-6A2D-4A2F-9E89-FE223F6902DD' AND
              w.MntWorkOrderId <> ISNULL(@SelectedWorkOrderId, '00000000-0000-0000-0000-000000000000') AND
              w.MntWorkOrderId NOT IN (SELECT x.MntWorkOrderId FROM @MO_List x)

       --Get Corrective Orders for all child Locations and Assets from Station
       INSERT INTO @MO_List
       SELECT 
              REPLACE(REPLACE(REPLACE(f.LocationPathENU, '__IPS/HV South Pilot/', ''), '110 kV - 220 kV/', ''), '38 kV/', '') AS LocationPath,
              w.WorkOrderNr,
              w.CreateDate,
              w.Comment,
              w.[Description],
              w.AssetID,
              w.FolderID,
              w.MntWorkOrderId
       FROM
              MntWorkOrder w INNER JOIN
              MntFolderPath f ON w.FolderID = f.FolderID
       WHERE
              w.Deleted IS NULL AND
              f.Deleted IS NULL AND
              w.ExecutedDate IS NULL AND
              w.WorkOrderTypeId = '13B7562C-6A2D-4A2F-9E89-FE223F6902DD' AND
              w.MntWorkOrderId <> ISNULL(@SelectedWorkOrderId, '00000000-0000-0000-0000-000000000000') AND
              w.FolderID IN (SELECT x.FolderId FROM MntWorkOrder x, MntFolder f WHERE x.FolderID = f.FolderID AND f.StationID = @StationId AND w.Deleted IS NULL AND x.Deleted IS NULL) AND
              w.MntWorkOrderId NOT IN (SELECT x.MntWorkOrderId FROM @MO_List x)


       UPDATE @MO_List SET LocationPath = LEFT(LocationPath, LEN(LocationPath)-1) WHERE RIGHT(LocationPath, 1) = '/'
       
    RETURN
END
GO
/****** Object:  UserDefinedFunction [web].[RelayParametersComparisonList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelayParametersComparisonList] (@relayParameterSetID UNIQUEIDENTIFIER, @useOnlyImportRelayParameter AS BIT)
RETURNS @RelayParametersComparison TABLE
(
	[ComparisonDeltaID] [uniqueidentifier] PRIMARY KEY,
	[AssetID] [uniqueidentifier] NULL,
	[RelayParameterID] [uniqueidentifier] NOT NULL,
	[RelayParameterModelID] [uniqueidentifier] NULL,
	[RelayParameterBlockID] [uniqueidentifier] NULL,
	[RelayParameterPath] [nvarchar](1024) NULL,
	[Sheet] [bit] NULL,
	[Origin] [nvarchar](500) NULL,
	[RelayParameterName] [nvarchar](500) NULL,
	[RelayParameterDescription] [nvarchar](1000) NULL,
	[Remark] [varchar](100) NOT NULL,
	[ValueDB] [nvarchar](500) NULL,
	[ValueDBDouble] [float] NULL,
	[ValueSite] [nvarchar](500) NULL,
	[ValueSiteDouble] [float] NULL
)
AS

BEGIN

	DECLARE @rowTypeExisting INT = 0;
	DECLARE @rowTypeNewOrImport INT = 1;
	DECLARE @rowTypeCompare INT = 2;

	DECLARE @hasImportRelayParametersExecuted BIT;

	IF EXISTS(SELECT * FROM web.RelayParamTemp t WHERE t.RelayParamSetID = @relayParameterSetID AND t.RowType = @rowTypeCompare)
		SET @hasImportRelayParametersExecuted = 1;
	ELSE
		SET @hasImportRelayParametersExecuted = 0;

		
	INSERT INTO @RelayParametersComparison
	SELECT
		(SELECT TOP 1 v.RecordID FROM web.TempIDView v) AS ComparisonDeltaID,
		rp.AssetID AS AssetID,
		rp.RelayParamID AS RelayParameterID,
		RelayParameterModelID = rp.RelParModelID,
		rp.RelParBlockID AS RelayParameterBlockID,
		rp.BlockPath AS RelayParameterPath,
		rp.SheetFlag AS Sheet,
		rp.OrgName AS Origin,
		rp.ParamName AS RelayParameterName,
		rp.ParamDesc AS RelayParameterDescription,
		'' AS Remark,
		rp.ValueColumn AS ValueDB,
		rp.ValueColumnDecimal AS ValueDBDouble,
		rpt.ValueColumn AS ValueSite,
		rpt.ValueColumnDecimal AS ValueSiteDouble
	FROM 
		web.RelayParameterListTempList(0) rp INNER JOIN
		web.RelayParameterListTempList(0) rpt ON rp.RelParModelID = rpt.RelParModelID
	WHERE
		rp.RowType = (CASE WHEN @useOnlyImportRelayParameter = 1 THEN @rowTypeNewOrImport ELSE @rowTypeExisting END) AND
		rp.Deleted IS NULL AND 
		rpt.Deleted IS NULL AND
		(rp.VisibleFlag IS NULL OR (rp.VisibleFlag IS NOT NULL AND rp.VisibleFlag = 1)) AND
		(rp.HelperFlag IS NULL OR (rp.HelperFlag IS NOT NULL AND rp.HelperFlag = 0)) AND
		rp.RelayParamSetID = @relayParameterSetId AND rpt.RelayParamSetID = @relayParameterSetId AND
		rpt.RowType = @rowTypeCompare AND
		(
			-- String values
			(
				(
					rp.ValueColumn IS NOT NULL AND rpt.ValueColumn IS NOT NULL AND CAST(rp.ValueColumn AS VARCHAR(500)) <> CAST(rpt.ValueColumn AS VARCHAR(500)) AND rp.ValueColumnDecimal IS NULL AND rpt.ValueColumnDecimal IS NULL 
				)
				OR
				(
					rp.ValueColumn IS NULL AND rpt.ValueColumn IS NOT NULL AND rp.ValueColumnDecimal IS NULL AND rpt.ValueColumnDecimal IS NULL
				)
			)
			OR	-- Decimal values
			(
				(
					rp.ValueColumn IS NULL AND  rpt.ValueColumn IS NULL AND rp.ValueColumnDecimal IS NOT NULL AND rpt.ValueColumnDecimal IS NOT NULL AND rp.ValueColumnDecimal <> rpt.ValueColumnDecimal
					AND NOT (ABS(rp.ValueColumnDecimal) >= (1.79E+308) AND ABS(rpt.ValueColumnDecimal) >= (1.79E+308)) 
				)
				OR
				(
					rp.ValueColumn IS NULL AND rpt.ValueColumn IS NULL AND rp.ValueColumnDecimal IS NULL AND rpt.ValueColumnDecimal IS NOT NULL
				)
			)
			OR -- Comparing String and Decimal values - part 1
			(
				rp.ValueColumn IS NOT NULL AND rp.ValueColumnDecimal IS NULL AND rpt.ValueColumn IS NULL AND rpt.ValueColumnDecimal IS NOT NULL AND
                        
				-- For some unknown reasons, SQL function "ISNUMERIC" treats charachter '-' as Numeric, so it needs to be handled in the Condition. 
				-- Adding value "e0" to the StringValue which is checking is it the Numeric value fixes the problem, beacues SQL Server needs to compute StringValue with "e0" in order to check is it the Numeric value

				(
					(
						ISNUMERIC(rp.ValueColumn + 'e0') IS NOT NULL AND ISNUMERIC(rp.ValueColumn + 'e0') = 1 AND  CAST(rp.ValueColumn AS DECIMAL(38,2)) != CAST(rp.ValueColumnDecimal AS FLOAT)
					)
					OR
					(
						ISNUMERIC(rp.ValueColumn) IS NOT NULL AND ISNUMERIC(rp.ValueColumn) = 0
					)
				)
			)
			OR -- Comparing String and Decimal values - part 2
			(
				rp.ValueColumn IS NULL AND rp.ValueColumnDecimal IS NOT NULL AND rpt.ValueColumn IS NOT NULL AND rpt.ValueColumnDecimal IS NULL AND
                               
				-- For some unknown reasons, SQL function "ISNUMERIC" treats charachter '-' as Numeric, so it needs to be handled in the Condition. 
				-- Adding value "e0" to the StringValue which is checking is it the Numeric value fixes the problem, beacues SQL Server needs to compute StringValue with "e0" in order to check is it the Numeric value

				(
					(
						ISNUMERIC(rpt.ValueColumn + 'e0') IS NOT NULL AND ISNUMERIC(rpt.ValueColumn + 'e0') = 1 AND CAST(rpt.ValueColumn AS FLOAT) != CAST(rp.ValueColumnDecimal AS FLOAT)
					)
					OR
					(
						ISNUMERIC(rpt.ValueColumn) IS NOT NULL AND ISNUMERIC(rpt.ValueColumn) = 0
					)
				)
			)
		)

	-- Setting query for RelayParameters not found in Import RelayParameters file
	if (@hasImportRelayParametersExecuted = 1)
	BEGIN
		INSERT INTO @RelayParametersComparison
		SELECT
			(SELECT TOP 1 v.RecordID FROM web.TempIDView v) AS ComparisonDeltaID,
			rp.AssetID AS AssetID,
			rp.RelayParamID AS RelayParameterID,
			rp.RelParModelID AS RelayParameterModelID,
			rp.RelParBlockID AS RelayParameterBlockID,
			rp.BlockPath AS RelayParameterPath,
			rp.SheetFlag AS Sheet,
			rp.OrgName AS Origin,
			rp.ParamName AS RelayParameterName,
			rp.ParamDesc AS RelayParameterDescription,
			'Not found in Relay' AS Remark,
			rp.ValueColumn AS ValueDB,
			rp.ValueColumnDecimal AS ValueDBDouble,
			NULL AS ValueSite,
			NULL AS ValueSiteDouble
		FROM 
			web.RelayParameterList(0) rp LEFT JOIN
			web.RelayParamTemp rpt ON rp.RelParModelID = rpt.RelParModelID AND rpt.RelayParamSetID = @relayParameterSetID AND 
				(rpt.VisibleFlag IS NULL OR (rpt.VisibleFlag IS NOT NULL AND rpt.VisibleFlag = 1)) AND rpt.RowType = @rowTypeCompare
		WHERE
			rp.RelayParamSetID = @relayParameterSetId AND
			rpt.RelayParamID IS NULL AND
			(rp.VisibleFlag IS NULL OR (rp.VisibleFlag IS NOT NULL AND rp.VisibleFlag = 1)) AND
			(rp.HelperFlag IS NULL OR (rp.HelperFlag IS NOT NULL AND rp.HelperFlag = 0))
								
	END


RETURN ;

END

GO
/****** Object:  UserDefinedFunction [web].[uf_ActionLocationPath]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[uf_ActionLocationPath]
(
	@FolderID uniqueidentifier,
    @AssetFolderID uniqueidentifier,
    @sLang smallint
)
RETURNS nvarchar(1024)
AS
BEGIN
    DECLARE @sPath as nvarchar(1024);
    DECLARE @Type as int;

    IF @FolderID IS NOT NULL 
	BEGIN
		IF EXISTS (SELECT * FROM MntFolder WHERE FolderID = @FolderID AND (Type IS NULL OR Type = 0))
		BEGIN
			BEGIN
				SELECT @sPath = LocationPath FROM web.MntFolderPathList(@sLang) WHERE FolderID = @FolderID;
			END
		END
		ELSE 
		BEGIN
			SET @sPath = NULL;
		END
		
		RETURN @sPath;
    END

    IF @AssetFolderID IS NOT NULL
    BEGIN
    	IF EXISTS (SELECT * FROM MntFolder WHERE FolderID = @AssetFolderID AND (Type IS NULL OR Type = 0))
		BEGIN
			BEGIN
				SELECT @sPath = LocationPath FROM web.MntFolderPathList(@sLang) WHERE FolderID = @AssetFolderID;
			END
		END
		ELSE 
		BEGIN
			SET @sPath = NULL;
		END
		
		RETURN @sPath;
    END

	RETURN @sPath
END



GO
/****** Object:  UserDefinedFunction [web].[uf_AssetTypeIDsPathWeb]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
CREATE FUNCTION [web].[uf_AssetTypeIDsPathWeb] 
(
	@AssetTypeID uniqueidentifier,
	@Path nvarchar(4000),
	@NestingLevel int
)
-- Returns a path of AssetTypeIDs from the passed AssetTypeID to the Root.
--
-- This function is making recursive calls until root is reached.
-- WARNING: SQL Server has a maximum limit of 32 recursively nested function invocations.
--   Typical error message:
--   "Maximum stored procedure, function, trigger, or view nesting level exceeded (limit 32)."
--
RETURNS nvarchar(4000)
AS
BEGIN

	IF (@Path <> '')
	BEGIN
		SET @Path = CONVERT(nvarchar(36), @AssetTypeID) + '_' + @Path
	END
	ELSE
	BEGIN
		SET @Path = CONVERT(nvarchar(36), @AssetTypeID)
	END
	

	SELECT
		@AssetTypeID = ParentAssetTypeID
	FROM MntAssetType
	WHERE AssetTypeID = @AssetTypeID
	
	SET @NestingLevel = @NestingLevel + '1'

	IF ((@AssetTypeID IS NOT NULL) AND (LEN(@Path) < 4000) AND (@NestingLevel < 31))
	BEGIN
		SET @Path = web.[uf_AssetTypeIDsPathWeb](@AssetTypeID, @Path, @NestingLevel)
	END

	RETURN @Path

END


GO
/****** Object:  UserDefinedFunction [web].[uf_AssetTypePathWeb]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
CREATE FUNCTION [web].[uf_AssetTypePathWeb] 
(
	@AssetTypeID uniqueidentifier,
	@Path nvarchar(4000),
	@NestingLevel int
)
-- Returns a path of AssetTypes from the passed AssetTypeID to the Root.
--
-- This function is making recursive calls until root is reached.
-- WARNING: SQL Server has a maximum limit of 32 recursively nested function invocations.
--   Typical error message:
--   "Maximum stored procedure, function, trigger, or view nesting level exceeded (limit 32)."
--
RETURNS nvarchar(4000)
AS
BEGIN

	DECLARE @AssetTypeName nvarchar(100)

	SELECT @AssetTypeID = ParentAssetTypeID,
		   @AssetTypeName = NameENU
	FROM MntAssetType
	WHERE AssetTypeID = @AssetTypeID
	
	SET @Path = @AssetTypeName + '/' + @Path
	SET @NestingLevel = @NestingLevel + '1'

	IF ((@AssetTypeID IS NOT NULL) AND (LEN(@Path) < 4000) AND (@NestingLevel < 31))
	BEGIN
		SET @Path = [web].[uf_AssetTypePathWeb](@AssetTypeID, @Path, @NestingLevel)
	END

	RETURN @Path

END



GO
/****** Object:  UserDefinedFunction [web].[uf_ATNodeIDsPathWeb]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
CREATE FUNCTION [web].[uf_ATNodeIDsPathWeb] 
(
	@AssetTypeID uniqueidentifier,
	@MntATNodeID uniqueidentifier,
	@CustomerTreeID uniqueidentifier,
	@Path nvarchar(4000),
	@NestingLevel int
)
-- Returns a path of MntATNodeIDs from the passed MntATNodeID to the Root.
--
-- This function is making recursive calls until root is reached.
-- WARNING: SQL Server has a maximum limit of 32 recursively nested function invocations.
--   Typical error message:
--   "Maximum stored procedure, function, trigger, or view nesting level exceeded (limit 32)."
--
RETURNS nvarchar(4000)
AS
BEGIN
	
	DECLARE @pomID uniqueidentifier

	IF (@MntATNodeID IS NULL)
	BEGIN
		SELECT @MntATNodeID = MntATNodeID
		FROM MntATNode
		WHERE AssetTypeID = @AssetTypeID AND TreeID = @CustomerTreeID AND DELETED IS NULL
		
		-- There is no set ATNode for the passed AssetType
		IF (@MntATNodeID IS NULL)
		BEGIN
			RETURN @Path
		END
	END
	
	IF (@Path <> '')
	BEGIN
		SET @Path = CONVERT(nvarchar(36), @MntATNodeID) + '_' + @Path
	END
	ELSE
	BEGIN
		SET @Path = CONVERT(nvarchar(36), @MntATNodeID)
	END
	
	SET @pomID = @MntATNodeID

	SELECT @MntATNodeID = ParentATNodeID
	FROM MntATNode 
	WHERE MntATNodeID = @MntATNodeID AND TreeID = @CustomerTreeID AND DELETED IS NULL
	
	IF (@pomID = @MntATNodeID)
	BEGIN
		SET @Path = ''
		
		RETURN @Path
	END
	
	SET @NestingLevel = @NestingLevel + '1'

	IF ((@MntATNodeID IS NOT NULL) AND (LEN(@Path) < 4000) AND (@NestingLevel < 31))
	BEGIN
		SET @Path = web.[uf_ATNodeIDsPathWeb](@AssetTypeID, @MntATNodeID, @CustomerTreeID, @Path, @NestingLevel)
	END

	RETURN @Path

END




GO
/****** Object:  UserDefinedFunction [web].[uf_ATNodeIDsPathWebByNodeId]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
CREATE FUNCTION [web].[uf_ATNodeIDsPathWebByNodeId] 
(
	@MntATNodeID uniqueidentifier,
	@CustomerTreeID uniqueidentifier,
	@Path nvarchar(4000),
	@NestingLevel int
)
-- Returns a path of MntATNodeIDs from the passed MntATNodeID to the Root.
--
-- This function is making recursive calls until root is reached.
-- WARNING: SQL Server has a maximum limit of 32 recursively nested function invocations.
--   Typical error message:
--   "Maximum stored procedure, function, trigger, or view nesting level exceeded (limit 32)."
--
RETURNS nvarchar(4000)
AS
BEGIN
	
	DECLARE @pomID uniqueidentifier

	IF (@MntATNodeID IS NULL)
	BEGIN
		SELECT @MntATNodeID = MntATNodeID
		FROM MntATNode
		WHERE MntATNodeID = @MntATNodeID AND TreeID = @CustomerTreeID AND DELETED IS NULL
		
		-- There is no set ATNode for the passed AssetType
		IF (@MntATNodeID IS NULL)
		BEGIN
			RETURN @Path
		END
	END
	
	IF (@Path <> '')
	BEGIN
		SET @Path = CONVERT(nvarchar(36), @MntATNodeID) + '_' + @Path
	END
	ELSE
	BEGIN
		SET @Path = CONVERT(nvarchar(36), @MntATNodeID)
	END
	
	SET @pomID = @MntATNodeID

	SELECT @MntATNodeID = ParentATNodeID
	FROM MntATNode 
	WHERE MntATNodeID = @MntATNodeID AND TreeID = @CustomerTreeID AND DELETED IS NULL
	
	IF (@pomID = @MntATNodeID)
	BEGIN
		SET @Path = ''
		
		RETURN @Path
	END
	
	SET @NestingLevel = @NestingLevel + '1'

	IF ((@MntATNodeID IS NOT NULL) AND (LEN(@Path) < 4000) AND (@NestingLevel < 31))
	BEGIN
		SET @Path = web.[uf_ATNodeIDsPathWebByNodeId](@MntATNodeID, @CustomerTreeID, @Path, @NestingLevel)
	END

	RETURN @Path

END




GO
/****** Object:  UserDefinedFunction [web].[uf_ATNodePathWeb]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[uf_ATNodePathWeb]
(
	@ATNodeID uniqueidentifier,
	@Path nvarchar(4000),
	@NestingLevel int)

RETURNS nvarchar(4000)
AS
BEGIN

	DECLARE @ATNodeName nvarchar(100)

	SELECT @ATNodeID = ParentATNodeID,
		   @ATNodeName = 
		   CASE WHEN atn.DescriptionENU IS NULL THEN at.NameENU ELSE atn.DescriptionENU END 
	FROM MntATNode AS atn LEFT JOIN MntAssetType AS at ON atn.AssetTypeID = at.AssetTypeID 
	WHERE MntATNodeID = @ATNodeID
	and atn.Deleted is null and at.Deleted is null

	SET @Path = @ATNodeName + '/' + @Path
	SET @NestingLevel = @NestingLevel + '1'

	IF ((@ATNodeID IS NOT NULL) AND (LEN(@Path) < 4000) AND (@NestingLevel < 31))
	BEGIN
		SET @Path = [web].[uf_ATNodePathWeb](@ATNodeID, @Path, @NestingLevel)
	END

	RETURN @Path

END
GO
/****** Object:  UserDefinedFunction [web].[uf_GetAssessmentValueText]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[uf_GetAssessmentValueText]
(
	@assessmentValue nvarchar(1000), 
	@type SMALLINT, 
	@templEnterMask nvarchar(50), 
	@nominalValue nvarchar(1000), 
	@lang SMALLINT
)
RETURNS NVARCHAR(1000)
AS
BEGIN
	
	DECLARE @assessmentValueText NVARCHAR(1000)
	SET @assessmentValueText = @assessmentValue
	
	DECLARE @decodedAssessmentValue AS nvarchar(100);
	DECLARE @assessmentValueGuid AS uniqueidentifier;
	SET @assessmentValueGuid = NULL;

	IF ( @AssessmentValue IS NULL ) 
		SET @decodedAssessmentValue = NULL
	ELSE
	BEGIN
		SET @decodedAssessmentValue = LTRIM(RTRIM(@assessmentValue));
		IF ( LEN( @decodedAssessmentValue ) = 36 AND PATINDEX( '%-%', @decodedAssessmentValue ) = 9 )
			SET @assessmentValueGuid = CONVERT( uniqueidentifier, @decodedAssessmentValue );		
	END
	
	IF @type = 9 --'select value'
		SELECT @assessmentValueText = i.DisplayLocalised FROM web.MntPropEnumItemList(@lang) i WHERE i.MntPropEnumItemID = @assessmentValueGuid
	ELSE IF @type = 1 -- 'enter value'
	BEGIN
		IF @templEnterMask <> '{{d}}'
			SET @assessmentValueText = ISNULL(@assessmentValue, @templEnterMask)
	END
	ELSE IF @type = 2 --'enter value against nominal'
	BEGIN
		IF LEFT(@nominalValue, 2) = '@@' 
		BEGIN
			IF @assessmentValueGuid IS NOT NULL
				IF SUBSTRING(@nominalValue, 3, 3) = '002' --AssetCustomProp
					SELECT @assessmentValueText = p.DisplayLocalised FROM web.MntPropEnumItemList(@lang) p WHERE p.MntPropEnumItemID = @assessmentValueGuid
				ELSE 
					SELECT @assessmentValueText = r.Display FROM web.MntRefItemList(@lang) r WHERE r.RefItemID = @assessmentValueGuid
		END
		ELSE
		BEGIN
		IF @templEnterMask <> '{{d}}'
			SET @assessmentValueText = ISNULL(@assessmentValue, @templEnterMask)
		END
	END

	RETURN @assessmentValueText

END
GO
/****** Object:  UserDefinedFunction [web].[uf_GetAssetTypeAttachmentFlag]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[uf_GetAssetTypeAttachmentFlag]
(
	@AssetTypeId uniqueidentifier,
	@NestingLevel int 
)
RETURNS BIT
AS

BEGIN

	DECLARE @HasAssetTypeAttachment BIT = 0
	
	IF NOT EXISTS (SELECT * FROM MntAttachment WHERE RowID = @AssetTypeId)
	BEGIN
		IF EXISTS (SELECT * FROM MntAssetType WHERE AssetTypeID = @AssetTypeId)
		BEGIN
			SELECT TOP 1 @AssetTypeID = ParentAssetTypeID FROM MntAssetType WHERE AssetTypeID = @AssetTypeId
				SET @NestingLevel = @NestingLevel + '1'
				IF (@NestingLevel < 5)
				BEGIN
					SET @HasAssetTypeAttachment = [web].[uf_GetAssetTypeAttachmentFlag](@AssetTypeID, @NestingLevel)
				END
		END
	END 
	ELSE
	BEGIN
		SET @HasAssetTypeAttachment = 1
	END

	RETURN @HasAssetTypeAttachment
END



GO
/****** Object:  UserDefinedFunction [web].[uf_GetPropertyValue]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[uf_GetPropertyValue]
(
	@ObjectId uniqueidentifier, @PropertyName varchar(50)
)
RETURNS NVARCHAR(200)
AS
BEGIN
	
	DECLARE @RegistrationBy NVARCHAR(200)
	
	SET @RegistrationBy = (
	SELECT p.PropValue FROM MntPropValue p, MntPropDef d 
	WHERE p.MntPropDefID = d.MntPropDefID AND p.ObjectID = @ObjectId AND d.Name = @PropertyName)

	RETURN @RegistrationBy

END
GO
/****** Object:  UserDefinedFunction [web].[uf_LastGSRWfState_StatusDescription]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[uf_LastGSRWfState_StatusDescription]
(	
	@GlobSetReqID uniqueidentifier,
	@lang SMALLINT,
	@ObjectName nvarchar(50),
	@TableName nvarchar(50)
)
RETURNS nvarchar(100) 
AS
BEGIN

	DECLARE @StatusWfState as int
	DECLARE @StatusScnRelSetReq as int

	DECLARE @Status as int
		
	SET @StatusWfState = 	 
		(
			SELECT TOP(1) Status 
			FROM ScnWfState wfs LEFT JOIN ScnWfStateDef ON ScnWfStateDef.WfStateDefID = wfs.WfDefID 
			WHERE wfs.GlobSetReqID = @GlobSetReqID AND wfs.Deleted IS NULL 
			ORDER BY CreateTime DESC
		)

	IF @TableName ='SCN' SET @StatusScnRelSetReq = (SELECT TOP(1) Status FROM ScnNotification sn WHERE sn.NotificationID = @GlobSetReqID and sn.Deleted IS NULL)
	IF @TableName = 'RSR' SET @StatusScnRelSetReq = (SELECT TOP(1) Status FROM ScnRelSetReq rq WHERE rq.RelSetReqID = @GlobSetReqID and rq.Deleted IS NULL)

	SET @Status = ISNULL(@StatusWfState, @StatusScnRelSetReq + 100)

	DECLARE @Description as nvarchar(100)

	SET @Description =
		(
			SELECT TOP(1) Description FROM [web].[MntTextList](@lang) t WHERE t.ObjectName = @ObjectName AND t.ItemIdx = @Status
		)

	RETURN @Description


END

GO
/****** Object:  UserDefinedFunction [web].[zdelete_TestRotationAngle]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[zdelete_TestRotationAngle] (@RotationAngle INT)
RETURNS INT 
AS 
BEGIN 
	DECLARE @Step INT = 1 , @LastValue INT = 0, @StartValue INT = 15 ,@BR  INT  = 0 
IF @RotationAngle IS NULL
RETURN NULL	
ELSE IF  @RotationAngle BETWEEN 0 AND 15 
RETURN 0 
ELSE 
WHILE @RotationAngle > @LastValue
BEGIN 
	IF @Step = 1 AND @Br = 0
	BEGIN 
		SET @LastValue = @StartValue + 28
	END 
	ELSE IF  @Step = 1 AND @Br <> 0
	BEGIN
		SET @LastValue = @LastValue + 28
	END 
	ELSE
	BEGIN
		SET @LastValue = @LastValue + 30
	END
	
	SET @Step = CASE WHEN  @Step = 2 THEN 1 ELSE 2 END 
	SET  @BR = @BR+ 1 

	IF @LastValue > @RotationAngle 
	BREAK
	
END
RETURN  @BR

END 


GO
/****** Object:  UserDefinedFunction [web].[MntPhysicalValueTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntPhysicalValueTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [PhysicalValueTypeID]
		,[TagName]
		,CASE WHEN @lang = 0 THEN COALESCE(NameENU, NameA, NameB) 
			 WHEN @lang = 1 THEN COALESCE(NameA, NameENU, NameB) 
			 WHEN @lang = 2 THEN COALESCE(NameB, NameENU, NameA) END AS Name
		,[Unit]
		,[Designation]
		,[Deleted]
		,[LastUpdate]
		,[ItemIndex]
		,CASE WHEN @lang = 0 THEN COALESCE(DescriptionENU, DescriptionA, DescriptionB) 
			 WHEN @lang = 1 THEN COALESCE(DescriptionA, DescriptionENU, DescriptionB) 
			 WHEN @lang = 2 THEN COALESCE(DescriptionB, DescriptionENU, DescriptionA) END AS [Description]
		,[CollectionType]
		,[UserDefined]
		,[MachineName]
		,[UserLogIn]
		,[DefaultValue]
		,[ResultType]
		,[FormulaPsd]
		,[FormulaData]
	FROM 
		[dbo].[MntPhysicalValueType]
)
GO
/****** Object:  UserDefinedFunction [web].[MntFolderList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntFolderList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		 [FolderId]
		,[ParentFolderId]
		,[Type]
		,[LocationTypeID]
		,[Deleted]
		,CASE WHEN @language = 0 THEN COALESCE(NameENU, NameA, NameB) 
				WHEN @language = 1 THEN COALESCE(NameA, NameENU, NameB) 
				WHEN @language = 2 THEN COALESCE(NameB, NameENU, NameA) END AS Name
		,CASE WHEN @language = 0 THEN COALESCE(DescriptionENU, [DescriptionA], [DescriptionB]) 
				WHEN @language = 1 THEN COALESCE(DescriptionA, [DescriptionENU], [DescriptionB]) 
				WHEN @language = 2 THEN COALESCE(DescriptionB, [DescriptionENU], [DescriptionA]) END AS [Description]
		,[SapTPLNR]
		,[CreationDate]
		,[CreationOrigin]
		,[CreatedByLogin]
		,[CreatedOnMachine]
		,[ExcludedFromSAP]
		,[GPS_Latitude]
		,[GPS_Longitude]
		,[GPS_InitData]
		,[StationID]
		,[PlantID]
		,[FeederID]
		,[PanelID]
		,[RegionID]
		,[TestFlag]
		,[MainStatus]
		,[PlannedCommissioningDate]
		,[ActualCommissioningDate]
		,[PlannedDecommissioningDate]
		,[ActualDecommissioningDate]
		,[WorkAreaID]
	FROM 
		[dbo].[MntFolder]

)
GO
/****** Object:  UserDefinedFunction [web].[MntTextList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntTextList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
	   [ItemId]
      ,[ObjectName]
      ,[ItemIdx]
      ,CASE WHEN @language = 0 THEN COALESCE(DescriptionENU, [DescriptionA], [DescriptionB]) 
			 WHEN @language = 1 THEN COALESCE(DescriptionA, [DescriptionENU], [DescriptionB]) 
			 WHEN @language = 2 THEN COALESCE(DescriptionB, [DescriptionENU], [DescriptionA]) END AS [Description]
	FROM 
		[dbo].MntText
);


GO
/****** Object:  UserDefinedFunction [web].[MntPsGropuDataDefList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntPsGropuDataDefList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[MntPsGropuDataDefID]
		,[TypeID]
		,[TypeDescriptorID]
		,[MntPsDataTypeGroupID]
		,[ItemIndex]
		,[Designation]
		,CASE 
			WHEN @language = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
			WHEN @language = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
			WHEN @language = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS [Display]
		,CASE 
			WHEN @language = 0 THEN COALESCE(DescriptionENU, DescriptionA, DescriptionB) 
			WHEN @language = 1 THEN COALESCE(DescriptionA, DescriptionENU, DescriptionB) 
			WHEN @language = 2 THEN COALESCE(DescriptionB, DescriptionENU, DescriptionA) END AS [Description]
		,[FormulaType]
		,[FormulaCode]
		,[LastUpdate]
		,[UserName]
		,[MachineName]
		,[Deleted]
		,[DateCreated]
		,[IpsUserNameCreated]
		,[CreatedLogin]
		,[CreatedMachine]
		,[DateLastUpdate]
		,[UpdatedLogin]
		,[UpdatedMachine]
		,[UpdatedIpsUserName]
	FROM 
		[dbo].[MntPsGropuDataDef]
)
GO
/****** Object:  UserDefinedFunction [web].[PowerSystemDataAssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[PowerSystemDataAssetList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		pv.ObjectID,
		gd.TypeID,
		gd.TypeDescriptorID,
		td.Description AS TypeDescriptor,
		gd.Description AS GroupName,
		gd.ItemIndex AS GroupIndex,
		pv.ItemIndex AS [Index],
		CASE WHEN f.FolderId IS NOT NULL THEN f.Name ELSE al.Name END AS Location,
		pt.Name AS PowerSystemData, 
		pv.ActualValue AS Value, 
		pt.Unit, 
		CASE pv.ObjectTable WHEN 'MntFolder' THEN 'Feeder' ELSE 'Asset' END AS Source,
		pv.LastUpdate
	FROM 
		dbo.MntPhysicalValue AS pv
		INNER JOIN web.MntPhysicalValueTypeList(@language) AS pt ON pv.PhysicalValueTypeID = pt.PhysicalValueTypeID
		LEFT JOIN dbo.MntAsset AS a ON pv.ObjectId = a.AssetID
		LEFT JOIN web.MntFolderList(@language) AS al ON a.FolderId = al.FolderId
		LEFT JOIN web.MntFolderList(@language) AS f ON pv.ObjectID = f.FolderID
		LEFT JOIN dbo.MntPsGroupLinks AS gl ON pt.PhysicalValueTypeID = gl.PhysicalValueTypeID AND gl.Deleted IS NULL
		LEFT JOIN dbo.MntPsDataTypeGroup AS tg ON gl.MntPsDataTypeGroupID = tg.MntPsDataTypeGroupID AND tg.Deleted IS NULL
		LEFT JOIN web.MntPsGropuDataDefList(@language) AS gd ON tg.MntPsDataTypeGroupID = gd.MntPsDataTypeGroupID AND gd.Deleted IS NULL
		LEFT JOIN web.MntTextList(@language) AS td on td.ItemId = gd.TypeDescriptorID
	WHERE 
		pv.Deleted IS NULL
		AND pt.Deleted IS NULL

	UNION

	SELECT 
		pv.ObjectID,
		gd.TypeID,
		gd.TypeDescriptorID,
		td.Description AS TypeDescriptor,
		gd.Description AS GroupName,
		gd.ItemIndex AS GroupIndex,
		pv.ItemIndex AS [Index],
		CASE WHEN f.FolderId is not null THEN f.Name ELSE al.Name END AS Location,
		pt.Name AS PowerSystemData, 
		pv.ActualValue AS Value, 
		pt.Unit, 
		'Mapping' AS Source,
		pv.LastUpdate
	FROM 
		dbo.MntRelayMapping AS m
		INNER JOIN dbo.MntPhysicalValue AS pv ON m.PhysicalValueID = pv.PhysicalValueID
		INNER JOIN web.MntPhysicalValueTypeList(@language) AS pt ON m.MappingID = pt.PhysicalValueTypeID
		LEFT JOIN dbo.MntAsset AS a on pv.ObjectId = a.AssetID
		LEFT JOIN web.MntFolderList(@language) AS al ON a.FolderId = al.FolderId
		LEFT JOIN web.MntFolderList(@language) AS f ON pv.ObjectID = f.FolderID
		LEFT JOIN dbo.MntPsGroupLinks AS gl ON pt.PhysicalValueTypeID = gl.PhysicalValueTypeID AND gl.Deleted IS NULL
		LEFT JOIN dbo.MntPsDataTypeGroup AS tg ON gl.MntPsDataTypeGroupID = tg.MntPsDataTypeGroupID AND tg.Deleted IS NULL
		LEFT JOIN web.MntPsGropuDataDefList(@language) AS gd ON tg.MntPsDataTypeGroupID = gd.MntPsDataTypeGroupID AND gd.Deleted IS NULL
		LEFT JOIN web.MntTextList(@language) AS td ON td.ItemId = gd.TypeDescriptorID
	WHERE 
		pv.Deleted IS NULL
		AND pt.Deleted IS NULL
)
GO
/****** Object:  UserDefinedFunction [web].[MntFolderPathList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntFolderPathList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		 [FolderId]
		,[FolderPath]
		,[Deleted]
		,CASE WHEN @language = 0 THEN COALESCE(LocationPathENU, LocationPathA, LocationPathB) 
				WHEN @language = 1 THEN COALESCE(LocationPathA, LocationPathENU, LocationPathB) 
				WHEN @language = 2 THEN COALESCE(LocationPathB, LocationPathENU, LocationPathA) END AS LocationPath
	FROM 
		[dbo].[MntFolderPath]

)

GO
/****** Object:  UserDefinedFunction [web].[MntAssetTypeDescriptionList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntAssetTypeDescriptionList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		[MntAssetTypeDescriptionID]
		,CASE WHEN @language = 0 THEN COALESCE(DescriptionENU, [DescriptionA], [DescriptionB]) 
			 WHEN @language = 1 THEN COALESCE(DescriptionA, [DescriptionENU], [DescriptionB]) 
			 WHEN @language = 2 THEN COALESCE(DescriptionB, [DescriptionENU], [DescriptionA]) END AS [Description]
		,[GroupType]
		,[UserDefined]
		,[Deleted]
	FROM 
		[dbo].[MntAssetTypeDescription]
);

GO
/****** Object:  UserDefinedFunction [web].[MntAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntAssetTypeList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [AssetTypeID]
		,[ParentAssetTypeID]
		,[MntGroupTypeID]
		,[MntAssetTypeDescriptionID]
		,[Manufacturer]
		,[Deleted]
		,[RelayTypeID]
		,[RelayModNumID]
		,CASE WHEN @language = 0 THEN COALESCE(NameENU, NameA, NameB) 
				WHEN @language = 1 THEN COALESCE(NameA, NameENU, NameB) 
				WHEN @language = 2 THEN COALESCE(NameB, NameENU, NameA) END AS [Name]
		,[SafetyTestSupport]
		,[MntTechnologyID]
		,[AssignedAssets]
		,[CreatedDate]
		,[CreatedLogin]
		,[CreatedMachine]
		,[UpdatedDate]
		,[UpdatedLogin]
		,[UpdatedMachine]
		,[UpdatedRelayInfoDate]
		,[UpdatedRelayInfoLogin]
		,[UpdatedRelayInfoMachine]
		,[IpsRelayTypeID]
		,[IpsRelayModNumID]
		,[UserDefined]
		,[ManufacturerID]
		,[CreatedIpsUserName]
		,[UpdatedIpsUserName]
	FROM 
		[dbo].[MntAssetType]
	WHERE [Deleted] IS NULL
)

GO
/****** Object:  UserDefinedFunction [web].[MntGroupTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntGroupTypeList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [MntGroupTypeID]
		,[GroupType]
		,CASE WHEN @language = 0 THEN COALESCE([DescriptionENU], [DescriptionA], [DescriptionB]) 
				WHEN @language = 1 THEN COALESCE([DescriptionA], [DescriptionENU], [DescriptionB]) 
				WHEN @language = 2 THEN COALESCE([DescriptionB], [DescriptionENU], [DescriptionA]) END AS [Description]
		,[BitmapBLOB]
		,[SizeBitmapBLOB]
		,[UserDefined]
		,[Deleted]
		,[AssetFamilyID]
		,[Device]
		,[Technology]
		,[SAP]
		,[HasObjectNames]
		,[ValidationTableID]
		,[AssignedAssets]
		,[NotUsed]
	FROM 
		[dbo].[MntGroupType]
)

GO
/****** Object:  UserDefinedFunction [web].[MntRefItemList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntRefItemList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [RefItemID]
		,[TypeID]
		,[ItemIndex]
		,[UserDefined]
		,[Deleted]
		,[ShortName]
		,[Disabled]
		,[Obsolete]
		,CASE WHEN @lang = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
				WHEN @lang = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
				WHEN @lang = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS Display
	FROM 
		[dbo].[MntRefItem]
)
GO
/****** Object:  UserDefinedFunction [web].[AssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[AssetList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		a.AssetId,
		a.FolderId, 
		o.Display AS Owner,
		fm.LocationPath AS FolderPath,
		a.Name, 
		t.Name AS AssetTypeName,
		dv.Serial,
		t.Manufacturer,
		g.[Description] AS AssetGroupName, 
		d.[Description],
		a.InternalRefNumber,
		a.SapEQUNR,
		a.CreationOrigin,
		a.Barcode, 
		a.Comment,
		t.MntGroupTypeID,
		g.GroupType,
		a.BookkeepingNumber, 
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment, 
		atm.HasAssetTypeAttachment,
		CAST(CASE WHEN attGroup.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAssetGroupAttachment, 
		a.AssetTypeId,
		f.LocationTypeID, 
		t.MntAssetTypeDescriptionID,
		t.MntTechnologyID,
		fm.FolderPath AS FolderIDsPath,
		a.CreationDate, 
		a.GPS_Latitude, 
		a.GPS_Longitude, 
		a.ParentAssetId,
		atm.AssetTypeIDsPath, 
		co.[Description] AS CreationOriginText, 
		a.ExcludedFromSAP,
		a.LastUpdate, 
		a.DiscardDate,
		a.OwnerID,
		(SELECT COUNT(*) FROM MntNotification WHERE SourceObjectID = a.AssetId AND Deleted IS NULL) AS NotCount,
		a.VerifiedBy,
		a.VerifyDate,
		dv.ManufacturingYear
	FROM
		dbo.MntAsset AS a INNER JOIN
		web.MntFolderPathList(@language) AS fm ON a.FolderId = fm.FolderID INNER JOIN
		web.MntAssetTypeList(@language) AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntAssetTypeDescriptionList(@language) AS d ON t.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID LEFT OUTER JOIN
		dbo.MntDevice AS dv ON a.AssetId = dv.AssetID AND (dv.Deleted IS NULL) LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON a.AssetId = att.RowID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS attGroup ON t.MntGroupTypeID = attGroup.RowID LEFT OUTER JOIN
		dbo.MntFolder AS f ON f.FolderId = fm.FolderID AND (f.Deleted IS NULL) LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = t.AssetTypeID LEFT OUTER JOIN
		web.MntTextList(@language) AS co ON a.CreationOrigin = co.ItemIdx AND co.ObjectName = 'CreationOrigin' LEFT OUTER JOIN
		web.MntRefItemList(@language) AS o ON a.OwnerID = o.RefItemID
	WHERE     
		(a.Deleted IS NULL) 
)

GO
/****** Object:  UserDefinedFunction [web].[PowerSystemDataList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[PowerSystemDataList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		pv.ObjectID,
		pv.PhysicalValueTypeID,
		gd.TypeID,
		gd.TypeDescriptorID,
		td.Description AS TypeDescriptor,
		gd.Description AS GroupName,
		gd.ItemIndex AS GroupIndex,
		pv.ItemIndex AS [Index],
		CASE WHEN f.FolderId IS NOT NULL THEN f.Name ELSE al.Name END AS Location,
		pt.Name AS PowerSystemData, 
		pt.TagName,
		pv.ActualValue AS Value, 
		pt.Unit, 
		CASE pv.ObjectTable WHEN 'MntFolder' THEN 'Feeder' ELSE 'Asset' END AS Source,
		pv.LastUpdate
	FROM 
		dbo.MntPhysicalValue AS pv
		INNER JOIN web.MntPhysicalValueTypeList(0) AS pt ON pv.PhysicalValueTypeID = pt.PhysicalValueTypeID
		LEFT JOIN dbo.MntAsset AS a ON pv.ObjectId = a.AssetID
		LEFT JOIN web.MntFolderList(0) AS al ON a.FolderId = al.FolderId
		LEFT JOIN web.MntFolderList(0) AS f ON pv.ObjectID = f.FolderID
		LEFT JOIN dbo.MntPsGroupLinks AS gl ON pt.PhysicalValueTypeID = gl.PhysicalValueTypeID AND gl.Deleted IS NULL
		LEFT JOIN dbo.MntPsDataTypeGroup AS tg ON gl.MntPsDataTypeGroupID = tg.MntPsDataTypeGroupID AND tg.Deleted IS NULL
		LEFT JOIN web.MntPsGropuDataDefList(0) AS gd ON tg.MntPsDataTypeGroupID = gd.MntPsDataTypeGroupID AND gd.Deleted IS NULL
		LEFT JOIN web.MntTextList(0) AS td on td.ItemId = gd.TypeDescriptorID
	WHERE 
		pv.Deleted IS NULL
		AND pt.Deleted IS NULL
		--AND ObjectID IN ('888929D7-A262-4D2D-9296-8587F1F2A45A', '1f1ddd72-384a-4420-8c2f-00d9f63712a7')
	--	and td.Description in ('GroupType', 'General')

	UNION

	SELECT 
		pv.ObjectID,
		pv.PhysicalValueTypeID,
		gd.TypeID,
		gd.TypeDescriptorID,
		td.Description AS TypeDescriptor,
		gd.Description AS GroupName,
		gd.ItemIndex AS GroupIndex,
		pv.ItemIndex AS [Index],
		CASE WHEN f.FolderId is not null THEN f.Name ELSE al.Name END AS Location,
		pt.Name AS PowerSystemData, 
		pt.TagName,
		pv.ActualValue AS Value, 
		pt.Unit, 
		'Mapping' AS Source,
		pv.LastUpdate
	FROM 
		dbo.MntRelayMapping AS m
		INNER JOIN dbo.MntPhysicalValue AS pv ON m.PhysicalValueID = pv.PhysicalValueID
		INNER JOIN web.MntPhysicalValueTypeList(0) AS pt ON m.MappingID = pt.PhysicalValueTypeID
		LEFT JOIN dbo.MntAsset AS a on pv.ObjectId = a.AssetID
		LEFT JOIN web.MntFolderList(0) AS al ON a.FolderId = al.FolderId
		LEFT JOIN web.MntFolderList(0) AS f ON pv.ObjectID = f.FolderID
		LEFT JOIN dbo.MntPsGroupLinks AS gl ON pt.PhysicalValueTypeID = gl.PhysicalValueTypeID AND gl.Deleted IS NULL
		LEFT JOIN dbo.MntPsDataTypeGroup AS tg ON gl.MntPsDataTypeGroupID = tg.MntPsDataTypeGroupID AND tg.Deleted IS NULL
		LEFT JOIN web.MntPsGropuDataDefList(0) AS gd ON tg.MntPsDataTypeGroupID = gd.MntPsDataTypeGroupID AND gd.Deleted IS NULL
		LEFT JOIN web.MntTextList(0) AS td ON td.ItemId = gd.TypeDescriptorID
	WHERE 
		pv.Deleted IS NULL
		AND pt.Deleted IS NULL
		--AND ObjectID IN ('888929D7-A262-4D2D-9296-8587F1F2A45A')
		--and td.Description in ('GroupType', 'General')
)
GO
/****** Object:  UserDefinedFunction [web].[LinkAssetsList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LinkAssetsList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT   
		link.MntLinkID,
		link.ItemIndex,
		link.ObjectSrcID,
		link.LinkTypeID,
		link.SystemLinkType, 
		asset.AssetId AS ObjectID, 
		asset.FolderId,
		asset.Owner AS ObjectOwner,
		asset.Name AS ObjectName, 
		folderPath.LocationPath AS ObjectPath,
		asset.AssetTypeId AS ObjectTypeID,
		asset.AssetTypeName AS ObjectType,
		asset.Serial,
		asset.Manufacturer,
		asset.MntGroupTypeID AS AssetGroupID,
		asset.AssetGroupName AS ObjectAssetGroup,
		asset.Description AS ObjectDescription,
		asset.InternalRefNumber,
		asset.Barcode,
		asset.BookkeepingNumber,
		asset.Comment
	FROM    
		dbo.MntLink AS link JOIN    
		web.AssetList(@lang) AS asset ON link.ObjectDstID = asset.AssetId LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS folderPath ON asset.FolderId = folderPath.FolderId
	WHERE
		link.Deleted IS NULL AND asset.DiscardDate IS NULL
)
GO
/****** Object:  UserDefinedFunction [web].[MntTechnologyList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntTechnologyList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [MntTechnologyID]
		,[MntGroupTypeID]
		,[UserDefined]
		,[ShortName]
		,[Deleted]
		,CASE WHEN @language = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB)
			  WHEN @language = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB)
			  WHEN @language = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS Display
		,[IsFirmware]
		,[ConfigItemFlag]
	FROM 
		[dbo].[MntTechnology]
)


GO
/****** Object:  UserDefinedFunction [web].[AssignedAssetsList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[AssignedAssetsList](@AssetID UNIQUEIDENTIFIER, @language SMALLINT)
RETURNS TABLE
AS

--Created: 2/11/2015 SinBog 
--Returning all Assets assigned to the Asset, both active and discarded

RETURN
(
	WITH AssignedAssetsList AS (

		SELECT a.AssetID
		FROM MntAsset AS a
		WHERE a.AssetId = @AssetID

		UNION ALL

		SELECT a.AssetID
		FROM MntAsset AS a
		JOIN assignedAssetsList AS al ON al.AssetID = a.ParentAssetId
		WHERE a.ParentAssetId <> a.AssetId)

	SELECT
		a.AssetID,
		h.AlertClassIndex AS HealthIndex,
		a.AssetTypeID,
		at.MntGroupTypeID,
		a.FolderID,
		f.LocationTypeID,
		a.ParentAssetId,
		a.OwnerID,
		o.Display AS Owner,
		fm.LocationPath AS LocationPanth,
		fm.FolderPath AS FolderPath,
		a.Name,
		at.Name AS AssetTypeName,
		dv.Serial,
		at.Manufacturer,
		gt.[Description] AS AssetGroupName, 
		d.[Description],
		t.Display AS Technology,
		a.InternalRefNumber,
		a.BookkeepingNumber,
		a.SapEQUNR,
		a.CreationDate,
		co.[Description] AS CreationOriginText, 
		a.Barcode,
		a.Comment,
		(SELECT COUNT(*) FROM MntNotification WHERE SourceObjectID = a.AssetId AND Deleted IS NULL) AS NotCount,
		CASE 
			WHEN a.DiscardDate IS NOT NULL THEN 1
			ELSE 0
		END AS IsDiscarded
	FROM
	    AssignedAssetsList AS aa 
		INNER JOIN dbo.MntAsset AS a ON aa.AssetID = a.AssetID 
		INNER JOIN web.MntAssetTypeList(@language) AS at ON a.AssetTypeId = at.AssetTypeID 
		LEFT OUTER JOIN web.MntFolderPathList(@language) AS fm ON a.FolderId = fm.FolderID 
		LEFT OUTER JOIN web.MntGroupTypeList(@language) AS gt ON at.MntGroupTypeID = gt.MntGroupTypeID 
		LEFT OUTER JOIN web.MntAssetTypeDescriptionList(@language) AS d ON at.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID 
		LEFT OUTER JOIN dbo.MntDevice AS dv ON a.AssetId = dv.AssetID 
		LEFT OUTER JOIN (SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON a.AssetId = att.RowID 
		LEFT OUTER JOIN (SELECT DISTINCT RowID FROM dbo.MntAttachment) AS attGroup ON at.MntGroupTypeID = attGroup.RowID 
		LEFT OUTER JOIN web.MntFolderList(@language) AS f ON f.FolderId = fm.FolderID 
		LEFT OUTER JOIN web.AssetTypeMap AS atm ON atm.AssetTypeID = at.AssetTypeID 
		LEFT OUTER JOIN web.MntTextList(@language) AS co ON a.CreationOrigin = co.ItemIdx AND co.ObjectName = 'CreationOrigin' 
		LEFT OUTER JOIN web.MntRefItemList(@language) AS o ON a.OwnerID = o.RefItemID AND o.TypeID = 'C12CB81A-D3C6-E211-ABCA-E06995AC567B'
		LEFT OUTER JOIN web.MntTechnologyList(@language) AS t ON at.MntTechnologyID = t.MntTechnologyID LEFT JOIN
		dbo.CmHealthIndex h ON a.AssetID = h.HealthIndexID
	WHERE     
		a.Deleted IS NULL 
		AND f.Deleted IS NULL
		AND d.Deleted IS NULL
)

					
GO
/****** Object:  UserDefinedFunction [web].[RelParModelList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelParModelList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		 [RelParModelID]
		,[Deleted]
		,[RelParPatternID]
		,[RelParBlockID]
		,[RelParEnumID]
		,[XRioID]
		,[UserFlag]
		,[HelperFlag]
		,[LockedFlag]
		,[RequiredFlag]
		,[SheetFlag]
		,[Address]
		,[ParamTag]
		,[MappingTag]
		,[DataType]
		,CASE WHEN @lang = 0 THEN COALESCE([UnitENU], [UnitA], [UnitB]) 
			 WHEN @lang = 1 THEN COALESCE([UnitA], [UnitENU], [UnitB]) 
			 WHEN @lang = 2 THEN COALESCE([UnitB], [UnitENU], [UnitA]) END AS [Unit]
		,CASE WHEN @lang = 0 THEN COALESCE([ParamNameENU], [ParamNameA], [ParamNameB]) 
			 WHEN @lang = 1 THEN COALESCE([ParamNameA], [ParamNameENU], [ParamNameB]) 
			 WHEN @lang = 2 THEN COALESCE([ParamNameB], [ParamNameENU], [ParamNameA]) END AS [ParamName]
		,CASE WHEN @lang = 0 THEN COALESCE([ParamDescENU], [ParamDescA], [ParamDescB]) 
			 WHEN @lang = 1 THEN COALESCE([ParamDescA], [ParamDescENU], [ParamDescB]) 
			 WHEN @lang = 2 THEN COALESCE([ParamDescB], [ParamDescENU], [ParamDescA]) END AS [ParamDesc]
		,CASE WHEN @lang = 0 THEN COALESCE([ParamPathENU], [ParamPathA], [ParamPathB]) 
			 WHEN @lang = 1 THEN COALESCE([ParamPathA], [ParamPathENU], [ParamPathB]) 
			 WHEN @lang = 2 THEN COALESCE([ParamPathB], [ParamPathENU], [ParamPathA]) END AS [ParamPath]
		,[Sort]
		,CAST(DefVal AS NVARCHAR(500)) AS [DefVal]
		,[LinkToXRIO]
		,[LinkNamePath]
		,[LinkIDsPath]
		,[XRioFlag]
		,[CapeTag]
		,[LoginName]
		,[DateLastUpdate]
		,[PhysicalValueTypeID]
		,[FormulaFlag]
		,[ReportFlag]
		,[FormulaPrim2Sec]
		,[FormulaSec2Prim]
		,[FormulaData]
		,[UnitMultiplier]
		,[MachineName]
		,[DateCreated]
		,[Obsolete]
		,[FormulaSec]
		,[FormulaActual]
		,[CalcOrderActual]
		,[IpsUserName]
		,[MinValue]
		,[MaxValue]
		,[Step]
		,[AspenTag]
		,[IEC61850Tag]
		,[NeplanTag]
		,[IpsTag]
		,[DobleTag]
		,[HintText]
	FROM 
		[dbo].[RelParModel]
)

GO
/****** Object:  UserDefinedFunction [web].[FDCRelParModelMappingList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[FDCRelParModelMappingList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		 rm.*, 
		p.PatternName
	FROM 
		RelParModelList(@lang) rm inner join
		[dbo].[RelParPattern] p on rm.RelParPatternID = p.RelParPatternID
)


GO
/****** Object:  UserDefinedFunction [web].[AssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[AssetTypeList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT DISTINCT
		at.AssetTypeID,	
		at.MntGroupTypeID, 
		at.Name, 
		at.Manufacturer, 
		atd.[Description],

		atm.AssetTypePath,
		atm.AssetTypeIDsPath, 
		atm.HasAssetTypeAttachment, 
		--at.Name AS NameNullHandled,
		ag.[Description] AS AssetGroupName,
		atd.MntAssetTypeDescriptionID, 
		t.MntTechnologyID, 
		t.Display AS TechnologyName, 
		at.AssignedAssets, 
		at.SafetyTestSupport, 
		at.ParentAssetTypeID, 
		at.RelayTypeID, 
		at.RelayModNumID, 
		rm.ModelNumber AS RelayModNum,
		rt.RelayName, 
		rt.RelayVersion, 
		rt.RelParPatternID, 
		rpt.PatternName
	FROM  
		web.MntAssetTypeList(@language) AS at INNER JOIN
		web.AssetTypeMap AS atm ON at.AssetTypeID = atm.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS ag ON at.MntGroupTypeID = ag.MntGroupTypeID LEFT OUTER JOIN
		web.MntAssetTypeDescriptionList(@language) AS atd ON at.MntAssetTypeDescriptionID = atd.MntAssetTypeDescriptionID LEFT OUTER JOIN
		web.MntTechnologyList(@language) AS t ON at.MntTechnologyID = t.MntTechnologyID LEFT OUTER JOIN
		dbo.RelayType AS rt ON at.RelayTypeID = rt.RelayTypeID LEFT OUTER JOIN
		dbo.RelayModNum AS rm ON at.RelayModNumID = rm.RelayModNumID LEFT OUTER JOIN
		dbo.RelParPattern AS rpt ON rt.RelParPatternID = rpt.RelParPatternID
	WHERE 
		(at.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[LinkAssetTypesList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LinkAssetTypesList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT   
		link.MntLinkID,
		link.ObjectSrcID,
		link.LinkTypeID,
		link.SystemLinkType,
		link.ItemIndex, 
		assetType.AssetTypeID AS ObjectID, 
		assetType.Name AS ObjectName, 
		assetType.Manufacturer,
		assetType.MntGroupTypeID AS AssetGroupID,
		assetType.AssetGroupName,
		assetType.Description AS ObjectDescription,
		assetType.AssetTypePath AS ObjectPath
	FROM    
		dbo.MntLink AS link JOIN     
		web.AssetTypeList(@lang) AS assetType ON link.ObjectDstID = assetType.AssetTypeID
	WHERE
		link.Deleted IS NULL
)

GO
/****** Object:  UserDefinedFunction [web].[MntAssignedList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntAssignedList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
	   [MntAssignedID]
      ,[ParentAssignedID]
      ,[AssignedToID]
      ,[AssignedToName]
      ,[TypeID]
      ,[TypeName]
      ,[TabPage]
      ,CASE WHEN @language = 0 THEN COALESCE(DescriptionENU, [DescriptionA], [DescriptionB]) 
			 WHEN @language = 1 THEN COALESCE(DescriptionA, [DescriptionENU], [DescriptionB]) 
			 WHEN @language = 2 THEN COALESCE(DescriptionB, [DescriptionENU], [DescriptionA]) END AS [Description]
      ,[LastUpdate]
      ,[UserName]
      ,[MachineName]
      ,[Deleted]
      ,[ItemIndex]
	FROM 
		[dbo].[MntAssigned]

);
GO
/****** Object:  UserDefinedFunction [web].[AssignedNodesList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[AssignedNodesList](@language SMALLINT) 
RETURNS TABLE
AS

RETURN
(
	SELECT
		a.AssignedToID, 
		a.ParentAssignedID, 
		a.MntAssignedID, 
		a.AssignedToName, 
		a.TypeID,
		a.TypeName, 
		ag.[Description] AS AssignedGroupName, 
		at.[Name] AS AssignedAssetTypeName, 
		a.[Description] AS AssignedDescription, -- IP Refactored -- ENU Excluded
		a.Deleted
	FROM
		web.MntAssignedList(@language) AS a LEFT OUTER JOIN
		web.MntAssetTypeList(@language) AS at ON a.TypeID = at.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS ag ON a.TypeID = ag.MntGroupTypeID
)

GO
/****** Object:  UserDefinedFunction [web].[RelaySettingStatusList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelaySettingStatusList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[RelaySettingStatusID],
		CASE WHEN @lang = 0 THEN COALESCE(StatusNameENU, StatusNameA, StatusNameB) 
			 WHEN @lang = 1 THEN COALESCE(StatusNameA, StatusNameENU, StatusNameB) 
			 WHEN @lang = 2 THEN COALESCE(StatusNameB, StatusNameENU, StatusNameA) END AS StatusName
	FROM 
		[dbo].[RelaySettingStatus]
)
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelaySettingTypeList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[RelaySettingTypeID],
		CASE WHEN @lang = 0 THEN COALESCE(TypeNameENU, TypeNameA, TypeNameB) 
			 WHEN @lang = 1 THEN COALESCE(TypeNameA, TypeNameENU, TypeNameB) 
			 WHEN @lang = 2 THEN COALESCE(TypeNameB, TypeNameENU, TypeNameA) END AS TypeName
	FROM 
		[dbo].[RelaySettingType]
)
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingHistoryList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelaySettingHistoryList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
			rs.RelaySettingID, 
			rs.RelaySettingStatusID, 
			rss.StatusName AS RelaySettingStatus, --IP refactor:  ENU excluded
			rs.RelaySettingTypeID, 
			rst.TypeName AS RelaySettingType, --IP refactor:  ENU excluded
			rs.DateSetting, 
			rs.DateInService, 
			rs.AppliedBy, 
			rs.DateOutService,
			rs.ApprovedBy, 
			rs.DateSiteControl, 
			rs.SiteControlBy, 
			rs.DateSiteSettingCreated, 
			rs.SiteSettingCreatedBy, 
			rs.DateNomSettingApproved, 
			rs.NomSettingApprovedBy, 
			rs.DateNomSettingCalculated, 
			rs.NomSettingCalculatedBy, 
			rzd.DiagramName,                
			rs.Comment, 
			rpp.PatternName, 
			rmn.ModelNumber, 
			rs.SRI, 
			rs.IpsUserName, 
			rs.LoginName, 
			rs.RelParPatternID, 
			rs.Deleted, 
			rs.AssetID, 
			rs.XRIO_ID,                
			rs.RelayModNumID AS ModelNumberID, 
			rs.RelResPatternID, 
			rpp.RelParManufID, 
			rpm.Manufacturer, 
			rs.Active, 
			rs.RelZoneDiagramID, 
			rs.FromRelaySettingID, 
			rs.DateIssued, 
			rs.IssuedBy, 
			rs.DateCreated, 
			rs.MachineName, 
			rs.DateLastUpdate, 
			rs.DateSettingValidUntil, 
			rs.RelayFirmwareID,
			rf.Version AS RelayFirmware,               
			CAST((CASE WHEN (EXISTS (SELECT * FROM RelayAttach WHERE RowID = rs.RelaySettingID)) THEN 1 ELSE 0 END) AS BIT) AS HasAttachment,
			rs.InServiceBy,
			rs.OutServiceBy
	FROM  
			dbo.RelaySetting AS rs LEFT OUTER JOIN
			dbo.RelZoneDiagram AS rzd ON rs.RelZoneDiagramID = rzd.RelZoneDiagramID LEFT OUTER JOIN
			dbo.RelayModNum AS rmn ON rs.RelayModNumID = rmn.RelayModNumID LEFT OUTER JOIN
			dbo.RelParPattern AS rpp ON rs.RelParPatternID = rpp.RelParPatternID LEFT OUTER JOIN
			dbo.RelParManuf AS rpm ON rpp.RelParManufID = rpm.RelParManufID LEFT OUTER JOIN
			web.RelaySettingStatusList(@lang) AS rss ON rs.RelaySettingStatusID = rss.RelaySettingStatusID LEFT OUTER JOIN
			web.RelaySettingTypeList(@lang) AS rst ON rs.RelaySettingTypeID = rst.RelaySettingTypeID LEFT OUTER JOIN
			dbo.RelayFirmware AS rf ON rs.RelayFirmwareID = rf.RelayFirmwareID
)
GO
/****** Object:  UserDefinedFunction [web].[RelayTechnoList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[RelayTechnoList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		 [RelayTechnoID]
		,[Value]
		,CASE WHEN @lang = 0 THEN COALESCE([DisplayENU], [DisplayA], [DisplayB]) 
			 WHEN @lang = 1 THEN COALESCE([DisplayA], [DisplayENU], [DisplayB]) 
			 WHEN @lang = 2 THEN COALESCE([DisplayB], [DisplayENU], [DisplayA]) END AS [Display]
	FROM	
		[dbo].[RelayTechno]

)

GO
/****** Object:  UserDefinedFunction [web].[RelayParameterPatternList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[RelayParameterPatternList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		rpp.RelParPatternID,
		rpp.RelParManufID,
		m.Manufacturer,
		rpp.RelayTechnoID,
		rt.Display AS Technology,
		rpp.Comment,
		rpp.Deleted,
		rpp.PatternName,
		rpp.PatternVersion,
		rpp.RelayVersion,
		rpp.LoginName,
		rpp.MachineName,
		rpp.DateCreated,
		rpp.DateLastUpdate,
		rpp.ReaderName,
		rpp.DataPatGen,
		rpp.SettingFileFlag,
		rpp.UserImportOnly,
		rpp.ManuallyCreated
	FROM
		RelParPattern rpp LEFT JOIN 
		web.RelayTechnoList(@language) AS rt ON rpp.RelayTechnoID = rt.RelayTechnoID LEFT JOIN
		RelParManuf AS m ON rpp.RelParManufID = m.RelParManufID
	WHERE
		rpp.Deleted IS NULL 
)

GO
/****** Object:  UserDefinedFunction [web].[FDCGetLocationList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FDCGetLocationList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		fl.FolderId,
		fpl.FolderPath,
		fl.Name,
		fpl.LocationPath,
		fl.ParentFolderId,
		fl.[Type]	
	FROM [web].[MntFolderList] (@language) fl INNER JOIN 
	[web].[MntFolderPathList] (@language) fpl ON fl.FolderiD=fpl.FolderiD
	WHERE fl.Deleted IS NULL AND fpl.Deleted IS NULL	  
)
GO
/****** Object:  UserDefinedFunction [web].[RelSetCompRemList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelSetCompRemList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[RelSetCompRemID],
		CASE 
			WHEN @lang = 0 THEN COALESCE(RemarkENU, RemarkA, RemarkB) 
			WHEN @lang = 1 THEN COALESCE(RemarkA, RemarkENU, RemarkB) 
			WHEN @lang = 2 THEN COALESCE(RemarkB, RemarkENU, RemarkA) END AS Remark
	FROM 
		[dbo].[RelSetCompRem]
)
GO
/****** Object:  UserDefinedFunction [web].[RelParEnumItemList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelParEnumItemList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		 [RelParEnumItemID]
		,[Deleted]
		,[RelParEnumID]
		,[XRioID]
		,[UserFlag]
		,[ValueEnum]
		,CASE WHEN @lang = 0 THEN COALESCE([TextENU], [TextA], [TextB]) 
			 WHEN @lang = 1 THEN COALESCE([TextA], [TextENU], [TextB]) 
			 WHEN @lang = 2 THEN COALESCE([TextB], [TextENU], [TextA]) END AS [Text]
		,[EnumItemTag]
		,[ValueDouble]
		,[LoginName]
		,[MachineName]
		,[DateCreated]
		,[DateLastUpdate]
		,[IpsUserName]
	FROM	
		[dbo].[RelParEnumItem]

)
GO
/****** Object:  UserDefinedFunction [web].[RelParValOrgList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelParValOrgList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [RelParValOrgID]
		,[ValueEnum]
		,CASE WHEN @lang = 0 THEN COALESCE(OrgNameENU, OrgNameA, OrgNameB) 
			 WHEN @lang = 1 THEN COALESCE(OrgNameA, OrgNameENU, OrgNameB) 
			 WHEN @lang = 2 THEN COALESCE(OrgNameB, OrgNameENU, OrgNameA) END AS OrgName
	FROM 
		[dbo].[RelParValOrg]
)
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingComparisonDeltaTempList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelaySettingComparisonDeltaTempList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		rscd.RelSetCompDiffID, 
		rscd.AssetID, 
		rscd.RelSetCompID, 
		rscd.RelSetCompRemID, 
		rscd.RelayParamID, 
		rscd.RelParModelID, 
		rscd.Comment, 
		rp.SheetFlag,
		rscr.Remark AS Remark, --- IP refactor:  ENU excluded
		rpvo.OrgName AS Origin, --- IP refactor:  ENU excluded
		dbo.uf_BlockPath(rpm.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS BlockPath, 
		rpm.ParamName AS ParamName, --- IP refactor:  ENU excluded
		rpm.Unit AS Unit,  --- IP refactor:  ENU excluded
		(
			CASE 
				WHEN rpm.DataType = 'Enum' THEN (SELECT rpei.[Text] FROM web.RelParEnumItemList(@lang) rpei WHERE rpei.RelparEnumItemID = rp.Actual) 
				WHEN SQL_VARIANT_PROPERTY(rp.Actual, 'BaseType') IN ('float', 'decimal') THEN NULL 
				ELSE CAST(rp.Actual AS nvarchar(200)) END
		) AS ValueDB, 
		(CASE WHEN SQL_VARIANT_PROPERTY(rp.Actual, 'BaseType') IN ('float', 'decimal')  THEN CAST(rp.Actual AS float) ELSE NULL END) AS ValueDBDecimal, 
		(
			CASE 
				WHEN rpm.DataType = 'Enum' THEN (SELECT rpei.[Text] FROM web.RelParEnumItemList(@lang) rpei WHERE rpei.RelparEnumItemID = rscd.ActualSite) 
				WHEN SQL_VARIANT_PROPERTY(rscd.ActualSite, 'BaseType') IN ('float', 'decimal') THEN NULL 
				ELSE CAST(rscd.ActualSite AS nvarchar(200)) END
		) AS ValueDBSite, 
		(CASE WHEN SQL_VARIANT_PROPERTY(rscd.ActualSite, 'BaseType') IN ('float', 'decimal') THEN CAST(rscd.ActualSite AS float) ELSE NULL END) AS ValueDBSiteDecimal, 
		rscd.Deleted, 
		rscdt.Deleted AS DeletedTemp
	FROM  
		dbo.RelSetCompDiff AS rscd LEFT OUTER JOIN
		web.RelSetCompRemList(@lang) AS rscr ON rscd.RelSetCompRemID = rscr.RelSetCompRemID LEFT OUTER JOIN
		dbo.RelayParam AS rp ON rscd.RelayParamID = rp.RelayParamID LEFT OUTER JOIN
		web.RelParValOrgList(@lang) AS rpvo ON rp.RelParValOrgID = rpvo.RelParValOrgID LEFT OUTER JOIN
		web.RelParModelList(@lang) AS rpm ON rscd.RelParModelID = rpm.RelParModelID LEFT JOIN
		web.RelSetCompDiffTemp rscdt ON rscd.RelSetCompDiffID = rscdt.RelSetCompDiffID

	UNION

	SELECT 
		rscdt.RelSetCompDiffID, 
		rscdt.AssetID, 
		rscdt.RelSetCompID, 
		rscdt.RelSetCompRemID, 
		rscdt.RelayParamID, 
		rscdt.RelParModelID, 
		rscdt.Comment, 
		rp.SheetFlag, 
		rscr.Remark AS Remark, --- IP refactor:  ENU excluded
		rpvo.OrgName AS Origin, --- IP refactor:  ENU excluded
		dbo.uf_BlockPath(rpm.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS BlockPath, 
		rpm.ParamName AS ParamName,  --- IP refactor:  ENU excluded
		rpm.Unit AS Unit, --- IP refactor:  ENU excluded
		(
			CASE 
				WHEN rpm.DataType = 'Enum' THEN (SELECT rpei.[Text] FROM web.RelParEnumItemList(@lang) rpei WHERE rpei.RelparEnumItemID = rp.Actual) 
				WHEN SQL_VARIANT_PROPERTY(rp.Actual, 'BaseType') IN ('float', 'decimal') THEN NULL 
				ELSE CAST(rp.Actual AS nvarchar(200)) END
		) AS ValueDB, 
		(CASE WHEN SQL_VARIANT_PROPERTY(rp.Actual, 'BaseType') IN ('float', 'decimal') THEN CAST(rp.Actual AS float) ELSE NULL END) AS ValueDBDecimal, 
		(
			CASE 
				WHEN rpm.DataType = 'Enum' THEN (SELECT rpei.[Text] FROM web.RelParEnumItemList(@lang) rpei WHERE rpei.RelparEnumItemID = rscdt.ActualSite) 
				WHEN SQL_VARIANT_PROPERTY(rscdt.ActualSite, 'BaseType') IN ('float', 'decimal') THEN NULL 
				ELSE CAST(rscdt.ActualSite AS nvarchar(200)) END
		) AS ValueDBSite, 
		(CASE WHEN SQL_VARIANT_PROPERTY(rscdt.ActualSite, 'BaseType') IN ('float', 'decimal') THEN CAST(rscdt.ActualSite AS float) ELSE NULL END) AS ValueDBSiteDecimal,
		rscdt.Deleted, 
		rscdt.Deleted AS DeletedTemp
	FROM  
		web.RelSetCompDiffTemp AS rscdt LEFT OUTER JOIN
		web.RelSetCompRemList(@lang) AS rscr ON rscdt.RelSetCompRemID = rscr.RelSetCompRemID LEFT OUTER JOIN
		dbo.RelayParam AS rp ON rscdt.RelayParamID = rp.RelayParamID LEFT OUTER JOIN
		web.RelParValOrgList(@lang) AS rpvo ON rp.RelParValOrgID = rpvo.RelParValOrgID LEFT OUTER JOIN
		web.RelParModelList(@lang) AS rpm ON rscdt.RelParModelID = rpm.RelParModelID
)
GO
/****** Object:  UserDefinedFunction [web].[RelayParameterSetList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[RelayParameterSetList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
			rps.RelayParamSetID,
			rps.RelaySettingID,
			rps.AssetID,
			rs.RelParPatternID,
			rps.SetName,
			rps.RelParBaseSetID,
			rps.DateCreated,
			rps.IpsUserName,
			rps.LoginName,
			rps.MachineName,
			rps.DateLastUpdate,
			rps.Deleted,
			rps.DateImportRelay,
			rps.ImportedByRelay,
			rps.DataRelay,
			rps.ReaderName,
			rps.ReaderLang3,
			rps.ReaderActiveSet,
			rps.Memo,
			rd.ActiveRelaySettingID,
			rd.ActiveRelayParamSetID,
			rs.DateSetting,
			rs.DateInService,
			rs.DateSiteSettingCreated,
			rs.RelaySettingType,
			rs.RelaySettingStatus,
			rs.Comment,
			rs.SRI       
	FROM  
			dbo.RelayParamSet AS rps LEFT OUTER JOIN
			web.RelaySettingHistoryList(@lang) AS rs ON rps.RelaySettingID = rs.RelaySettingID LEFT OUTER JOIN
			dbo.RelayData AS rd ON rps.RelayParamSetID = rd.ActiveRelayParamSetID
	WHERE
			rs.Deleted is null AND rps.Deleted is null 
)

GO
/****** Object:  UserDefinedFunction [web].[MntLocationTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntLocationTypeList] (@language SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		[LocationTypeID],
		[BitmapBLOB],
		[SizeBitmapBLOB],
		[UserDefined],
		[Deleted],
		CASE WHEN @language = 0 THEN COALESCE(NameENU, NameA, NameB) 
			 WHEN @language = 1 THEN COALESCE(NameA, NameENU, NameB) 
			 WHEN @language = 2 THEN COALESCE(NameB, NameENU, NameA) END AS Name,
		[SAP],
		[Designation],
		[SubSystem],
		[ShortName]
	FROM 
		[dbo].[MntLocationType]

)
GO
/****** Object:  UserDefinedFunction [web].[LoadSheddingGroupFeederList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LoadSheddingGroupFeederList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		f.FlsFeederID,
		f.FlsGroupID AS GroupID,
		fp.LocationPath AS LocationPath,
		fo.Name AS LocationName,
		lt.Name AS LocationType,
		fo.Description AS LocationDescription,
		f.LoadSourceType,
		ft.Description AS FeederType,
		f.YearAverageLoadMVA,
		f.YearAverageLoadMW,
		f.FlsStatus AS StatusID,
		s.Display AS Status,
		f.FlsStatusComment
	FROM      
		dbo.FlsFeeder AS f LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS fp on f.FlsFeederID = fp.FolderId LEFT OUTER JOIN
		web.MntFolderList(@lang) AS fo on f.FlsFeederID = fo.FolderId LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS s on f.FlsStatus = s.RefItemID LEFT OUTER JOIN
		web.MntTextList(@lang) AS ft ON f.LoadSourceType = ft.ItemIdx AND ft.ObjectName = 'FeederLoadType' LEFT OUTER JOIN
		web.MntLocationTypeList(@lang) AS lt ON fo.LocationTypeID = lt.LocationTypeID 
	WHERE   
		(f.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingComparisonDeltaList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelaySettingComparisonDeltaList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		rscd.RelSetCompDiffID, 
		rscd.AssetID, 
		rscd.RelSetCompID, 
		rscd.RelSetCompRemID, 
		rscd.RelayParamID, 
		rscd.RelParModelID, 
		rscd.Comment, 
		rp.SheetFlag,               
		rscr.Remark AS Remark,  --IP refactor : ENU excluded
		rpvo.OrgName AS Origin,   --IP refactor : ENU excluded
		dbo.uf_BlockPath(rpm.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS BlockPath, 
		rpm.ParamName AS ParamName, --IP refactor : ENU excluded
		rpm.Unit AS Unit,  --IP refactor : ENU excluded
		(
			CASE 
				WHEN rpm.DataType = 'Enum' THEN	(SELECT rpei.[Text] FROM web.RelParEnumItemList(@lang) rpei WHERE rpei.RelparEnumItemID = rp.Actual) 
				WHEN SQL_VARIANT_PROPERTY(rp.Actual, 'BaseType') IN ('float', 'decimal') THEN NULL 
				ELSE CAST(rp.Actual AS nvarchar(200)) 
			END
		) AS ValueDB, 
		(CASE WHEN SQL_VARIANT_PROPERTY(rp.Actual, 'BaseType') IN ('float', 'decimal') THEN CAST(rp.Actual AS float) ELSE NULL END) AS ValueDBDecimal, 
		(
			CASE 
				WHEN rpm.DataType = 'Enum' THEN (SELECT rpei.[Text] FROM web.RelParEnumItemList(@lang) rpei WHERE rpei.RelparEnumItemID = rscd.ActualSite) 
				WHEN SQL_VARIANT_PROPERTY(rscd.ActualSite, 'BaseType') IN ('float', 'decimal') THEN NULL 
				ELSE CAST(rscd.ActualSite AS nvarchar(200)) 
			END
		) AS ValueDBSite, 
		(CASE WHEN SQL_VARIANT_PROPERTY(rscd.ActualSite, 'BaseType') IN ('float', 'decimal') THEN CAST(rscd.ActualSite AS float) ELSE NULL END) AS ValueDBSiteDecimal, 
		rscd.Deleted
	FROM
		dbo.RelSetCompDiff AS rscd LEFT OUTER JOIN
		web.RelSetCompRemList(@lang) AS rscr ON rscd.RelSetCompRemID = rscr.RelSetCompRemID LEFT OUTER JOIN
		dbo.RelayParam AS rp ON rscd.RelayParamID = rp.RelayParamID LEFT OUTER JOIN
		web.RelParValOrgList(@lang) AS rpvo ON rp.RelParValOrgID = rpvo.RelParValOrgID LEFT OUTER JOIN
		web.RelParModelList(@lang) AS rpm ON rscd.RelParModelID = rpm.RelParModelID
)
GO
/****** Object:  UserDefinedFunction [web].[LinkedTowersAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LinkedTowersAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT    
			ll.AmLineLinksID,
			p.AmObPoleID,
			ll.ItemIndex,
			t.Name AS AssetName,
			ll.NmbElements AS NumberOfElements,
			a.AssetId,
			p.PoleTypeID,
			pt.Display AS PoleType,
			p.PositionInRootID,
			pr.Display AS PositionInRoot,
			p.MaterialTypeID,
			mt.Display AS MaterialType,
			p.PoleFormID,
			pf.Display AS PoleForm,
			p.FundamentsTypeID,
			ft.Display AS FundamentsType,
			p.Manufacturer,
			p.NmbCircuitSystems,
			p.NmbGroundWire,
			p.NominalHigh,
			p.VerticalConductorSpacing,
			p.HighTopHamper,
			p.C1,
			p.C2,
			p.C3,
			p.FundamentHigh,
			p.FundamentWidthY,
			p.FundamentWidthX,
			fp.LocationPath,
			p.Deleted,
			ll.Deleted AS LinkDeleted 
	FROM       
			dbo.AmLineLinks AS ll LEFT OUTER JOIN  
			web.AssetList(@lang) AS a ON ll.AssetID = a.AssetId LEFT OUTER JOIN
			web.AssetList(@lang) AS t ON ll.LinkObjectID = t.AssetId LEFT OUTER JOIN
			dbo.AmObPole AS p ON t.AssetId = p.AssetID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pt ON p.PoleTypeID = pt.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pr ON p.PositionInRootID = pr.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS mt ON p.MaterialTypeID = mt.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pf ON p.PoleFormID = pf.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS ft ON p.FundamentsTypeID = ft.RefItemID LEFT OUTER JOIN
			web.MntFolderPathList(@lang) AS fp ON a.FolderId = fp.FolderId 
	WHERE
			ll.Deleted IS NULL AND ll.LinkObjectID IS NOT NULL
)
GO
/****** Object:  UserDefinedFunction [web].[ATNodeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[ATNodeList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[MntATNodeID],
		[ParentATNodeID],
		atn.[AssetTypeID],
		[TreeID],	
		CASE WHEN @language = 0 THEN COALESCE(DescriptionENU, [DescriptionA], [DescriptionB]) 
		     WHEN @language = 1 THEN COALESCE(DescriptionA, [DescriptionENU], [DescriptionB]) 
			 WHEN @language = 2 THEN COALESCE(DescriptionB, [DescriptionENU], [DescriptionA]) END AS [Description],
		[UserName],
		[MachineName],
		[DateCreated],
		[LoginCreated],
		[MachineCreated],
		[IpsUserNameCreated],
		[IpsUserNameUpdated],
		[WorkAreaID],
		atn.[Deleted], 
		case when atn.AssetTypeID is null 
					then 
							CASE WHEN @language = 0 THEN COALESCE(DescriptionENU, [DescriptionA], [DescriptionB]) 
								 WHEN @language = 1 THEN COALESCE(DescriptionA, [DescriptionENU], [DescriptionB]) 
								 WHEN @language = 2 THEN COALESCE(DescriptionB, [DescriptionENU], [DescriptionA]) END 
		            else atl.Name end as Name
	FROM 
		[dbo].[MntATNode] atn LEFT OUTER JOIN 
		web.mntassettypeList(@language) atl on atn.AssetTypeID = atl.AssetTypeID
)

GO
/****** Object:  UserDefinedFunction [web].[RelResPatternList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelResPatternList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [RelResPatternID]
		,[Deleted]
		,[RelParManufID]
		,[UserFlag]
		,CASE WHEN @lang = 0 THEN COALESCE(PatternNameENU, PatternNameA, PatternNameB) 
			 WHEN @lang = 1 THEN COALESCE(PatternNameA, PatternNameENU, PatternNameB) 
			 WHEN @lang = 2 THEN COALESCE(PatternNameB, PatternNameENU, PatternNameA) END AS PatternName
		,[Comment]
		,[LoginName]
		,[MachineName]
		,[DateLastUpdate]
		,[DateCreated]
	FROM 
		[dbo].[RelResPattern]
)
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[RelaySettingList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		rs.RelaySettingID,
		rs.AssetID,
		CASE (SELECT DISTINCT RowID FROM RelayAttach WHERE Deleted IS NULL AND RowID = rs.RelaySettingID)
			WHEN rs.RelaySettingID THEN CONVERT(bit, 1)
			ELSE CONVERT(bit, 0)
		END AS AttachmentFlag,
		rs.Active,
		rs.ActiveGroup,
		(
			SELECT COUNT(*) FROM RelayParamSet AS rps
			WHERE Deleted IS NULL AND rps.RelaySettingID = rs.RelaySettingID
		) AS ParamSetCount,
		rs.DateSetting,
		rs.DateSettingValidUntil,
		rs.DateInService,
		rs.InServiceBy,
		rs.DateOutService,
		rs.OutServiceBy,
		rs.DateSiteControl,
		rs.SiteControlBy,
		rs.DateSiteSettingCreated,
		rs.SiteSettingCreatedBy,
		rs.DateNomSettingApproved,
		rs.NomSettingApprovedBy,
		rs.DateNomSettingCalculated,
		rs.NomSettingCalculatedBy,
		rs.Comment,
		rs.SRI,
		rs.IpsUserName,
		rs.LoginName,
		rs.MachineName,
		rs.DateCreated,
		rs.DateLastUpdate,
		a.[Owner],
		p.LocationPath,  --- IS this column necessery???
		dbo.uf_ParentSubstationName(a.FolderID, null, 1) AS SubstationFeeder,    --- IS this column necessery???  can we replace with LocationPath from MntFolderPath based on stationId???
		a.Name AS AssetName,
		t.Manufacturer,
		t.Name AS AssetTypeName,
		RelZoneDiagram.DiagramName,
		RelayModNum.ModelNumber,
		rp.PatternName AS ParPatternName,
		sp.PatternName AS ResPatternName,   --- IP refactor:  ENU excluded
		td.[Description] AS AssetTypeDesc,  --- IP refactor:  ENU excluded
		st.TypeName AS SettingTypeName,  --- IP refactor:  ENU excluded
		ss.StatusName AS SettingStatusName  --- IP refactor:  ENU excluded

	FROM 
		dbo.RelaySetting rs LEFT OUTER JOIN 
		dbo.MntAsset a ON rs.AssetID = a.AssetID LEFT OUTER JOIN 
		web.MntFolderPathList(@lang) p ON a.FolderId = p.FolderId LEFT OUTER JOIN 
		web.MntAssetTypeList(@lang) t ON a.AssetTypeID = t.AssetTypeID LEFT OUTER JOIN 
		web.MntAssetTypeDescriptionList(@lang) td ON t.MntAssetTypeDescriptionID = td.MntAssetTypeDescriptionID LEFT OUTER JOIN 
		dbo.RelZoneDiagram ON rs.RelZoneDiagramID = RelZoneDiagram.RelZoneDiagramID LEFT OUTER JOIN 
		dbo.RelayModNum ON rs.RelayModNumID = RelayModNum.RelayModNumID LEFT OUTER JOIN 
		dbo.RelParPattern rp ON rs.RelParPatternID = rp.RelParPatternID LEFT OUTER JOIN 
		web.RelResPatternList(@lang) sp ON rs.RelResPatternID = sp.RelResPatternID LEFT OUTER JOIN 
		dbo.RelParManuf ON rp.RelParManufID = RelParManuf.RelParManufID LEFT OUTER JOIN 
		web.RelaySettingTypeList(@lang) st ON rs.RelaySettingTypeID = st.RelaySettingTypeID LEFT OUTER JOIN 
		web.RelaySettingStatusList(@lang) ss ON rs.RelaySettingStatusID = ss.RelaySettingStatusID
	WHERE
		rs.Deleted IS NULL AND a.DiscardDate IS NULL

)

GO
/****** Object:  UserDefinedFunction [web].[LoadSheddingGroupList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LoadSheddingGroupList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		fg.FlsGroupID,
		fg.FlsGroupType AS GroupTypeID,
		gt.[Description] AS GroupType,
		fg.FlsGroupName,
		fg.TripStageID,
		ts.TripStageName,
		fg.NominalLoadPercentage,
		fg.TripFrequency,
		fg.TripActive,
		fg.TripTimeSec,
		fg.TripTimePeriod,
		fg.ActualLoadPercentage,
		os.TripStageName AS AlternativeStage,
		fg.OppositeTripStageID AS AlternativeStageID

	FROM      
		dbo.FlsGroup AS fg LEFT OUTER JOIN
		web.MntTextList(@lang) gt ON fg.FlsGroupType = gt.ItemIdx AND gt.ObjectName = 'LoadShadingGroupType' LEFT OUTER JOIN
		dbo.FlsStage AS ts on fg.TripStageID = ts.TripStageID LEFT OUTER JOIN
		dbo.FlsStage AS os on fg.TripStageID = os.TripStageID
	WHERE   
		(fg.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[TowerAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[TowerAssetTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT  
			p.AmTypePoleID,
			p.AssetTypeID,
			p.PoleTypeID,
			pt.Display AS PoleType,
			p.PositionInRootID,
			pr.Display AS PositionInRoot,
			p.MaterialTypeID,
			mt.Display AS MaterialType,
			p.PoleFormID,
			pf.Display AS PoleForm,
			p.FundamentsTypeID,
			ft.Display AS FundamentsType,
			p.Manufacturer,
			p.NmbCircuitSystems,
			p.NmbGroundWire,
			p.NominalHigh,
			p.VerticaConductorSpacing,
			p.HighTopHamper,
			p.C1,
			p.C2,
			p.C3,
			p.FundamentHigh,
			p.FundamentWidthX,
			p.FundamentWidthY,
			at.Name AS AssetType,
			p.GPS_Altitude,
			p.GPS_Latitude,
			p.GPS_Longitude 
			
	FROM       
			dbo.AmTypePole AS p LEFT OUTER JOIN  
			web.AssetTypeList(@lang) AS at ON p.AssetTypeID = at.AssetTypeID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pt ON p.PoleTypeID = pt.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pr ON p.PositionInRootID = pr.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS mt ON p.MaterialTypeID = mt.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pf ON p.PoleFormID = pf.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS ft ON p.FundamentsTypeID = ft.RefItemID 
	WHERE
		
			p.Deleted IS NULL
)
GO
/****** Object:  UserDefinedFunction [web].[TowerAssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[TowerAssetList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT  
			p.AmObPoleID,
			p.AssetID,
			p.PoleTypeID,
			pt.Display AS PoleType,
			p.PositionInRootID,
			pr.Display AS PositionInRoot,
			p.MaterialTypeID,
			mt.Display AS MaterialType,
			p.PoleFormID,
			pf.Display AS PoleForm,
			p.FundamentsTypeID,
			ft.Display AS FundamentsType,
			p.Manufacturer,
			p.NmbCircuitSystems,
			p.NmbGroundWire,
			p.NominalHigh,
			p.VerticalConductorSpacing,
			p.HighTopHamper,
			p.C1,
			p.C2,
			p.C3,
			p.FundamentHigh,
			p.FundamentWidthX,
			p.FundamentWidthY,
			a.Name AS AssetName,
			fp.LocationPath, 
			p.GPS_Altitude,
			p.GPS_Latitude,
			p.GPS_Longitude 
			
	FROM    
			dbo.AmObPole AS p LEFT OUTER JOIN  
			web.AssetList(@lang) AS a ON p.AssetID = a.AssetID LEFT OUTER JOIN
			web.MntFolderPathList(@lang) fp ON a.FolderId = fp.FolderId LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pt ON p.PoleTypeID = pt.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pr ON p.PositionInRootID = pr.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS mt ON p.MaterialTypeID = mt.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS pf ON p.PoleFormID = pf.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS ft ON p.FundamentsTypeID = ft.RefItemID 
	WHERE
		
			p.Deleted IS NULL
)
GO
/****** Object:  UserDefinedFunction [web].[LocationList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LocationList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT     
		mntFolder.FolderId, 
		mntFolder.Name AS NameL, 
		locationType.Name AS LocationType, 
		locationType.LocationTypeID, 
		mntFolder.[Description] AS [Description],
		mntFolder.SapTPLNR, 
		mntFolder.CreationDate, 
		mntFolder.CreationOrigin, 
		mntFolder.GPS_Latitude, 
		mntFolder.GPS_Longitude, 
		creationorigin.[Description] AS CreationOriginText
	FROM         
		web.MntFolderList(@lang) AS mntFolder LEFT OUTER JOIN
		web.MntLocationTypeList(@lang) AS locationType ON mntFolder.LocationTypeID = locationType.LocationTypeID LEFT OUTER JOIN
		web.MntTextList(@lang) AS creationorigin ON mntFolder.CreationOrigin = creationorigin.ItemIdx
)
GO
/****** Object:  UserDefinedFunction [web].[RelaySetNomParamList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelaySetNomParamList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
SELECT     
	n.RelaySetNomParamID, 
	n.Deleted, 
	n.AssetID, 
	n.RelaySetNomID, 
	n.RelParModelID, 
	n.RelParValOrgID, 
	n.PrimNom, 
	CAST(n.SecNom AS VARCHAR(50)) AS SecNom, 
	n.Comment, 
	n.LoginName, 
	n.IpsUserName, 
	n.MachineName, 
	n.DateCreated, 
	n.DateLastUpdate, 
	dbo.uf_BlockPath(m.RelParBlockID, '', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS BlockPath,   -- IP refactor: null was passed for lang parameter??
	m.ParamName, -- ENU Excluded
	m.ParamDesc,  -- ENU Excluded
	m.Unit AS ModelUnit, -- IP refactor: renamed from UnitENU
	p.Unit AS PhysicalUnit, -- IP refactor: renamed from Unit
	p.Name, -- ENU Excluded,
	m.HintText
FROM
	dbo.RelaySetNomParam AS n LEFT JOIN
	web.RelParModelList(@lang) m ON n.RelParModelID = m.RelParModelID LEFT JOIN
	web.MntPhysicalValueTypeList(@lang) p ON m.PhysicalValueTypeID = p.PhysicalValueTypeID
)
GO
/****** Object:  UserDefinedFunction [web].[FolderList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FolderList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
       SELECT
              f.FolderId AS LocationID,
              f.Name AS Name,
              f.Name AS PreviousName,
              lt.Name AS LocationType,
              lt.LocationTypeID,
              f.[Description],
              f.ExcludedFromSAP,
              f.SapTPLNR,
              f.CreationDate,
              f.CreationOrigin,
              f.CreatedByLogin,
              f.CreatedOnMachine,
              f.GPS_Latitude,
              f.GPS_Longitude,
              co.[Description] AS CreationOriginText,
              d.[Description] AS Designation,
              fm.LocationPath AS FolderPath,
              fm.FolderPath AS LocationPathIDs,
              f.ParentFolderId AS ParentLocationID,
              f.ParentFolderId AS ParentLocationIDBackUp,
              d.ItemIdx AS DesignationIdx
       FROM 
              web.MntFolderList(0) f LEFT JOIN
              web.MntFolderPathList(0) fm ON f.FolderId = fm.FolderId LEFT JOIN
              web.MntLocationTypeList(0) lt ON f.LocationTypeID = lt.LocationTypeID LEFT JOIN
              web.MntTextList(0) co ON f.CreationOrigin = co.ItemIdx AND co.ObjectName = 'CreationOrigin' LEFT JOIN
              web.MntTextList(0) d ON lt.Designation = d.ItemIdx AND d.ObjectName = 'LocationDesignation' 
       WHERE 
              f.Deleted IS NULL
)
GO
/****** Object:  UserDefinedFunction [web].[LocationChangeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LocationChangeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT     
		lc.LocChangeID,
		a.AssetId,
		lc.ActionID,
		lca.Display AS LocationChangeAction,
		lc.LocChangeDate, 
		lc.LocChangeNo,
		lc.Location, 
		a2.Name AS AssetOut, 
		lc.OldLocationTo AS LocationTo, 
		a.Name AS AssetIn, 
		lc.NewLocationFrom AS LocatioFrom, 
		lc.Operator, 
		lc.ApprovedBy,
		t.AssetTypeID,
		g.MntGroupTypeID,
		atm.AssetTypeIDsPath,
		lc.LocationID
	FROM		
		dbo.LocChange AS lc INNER JOIN
		dbo.MntAsset AS a on lc.NewAssetID = a.AssetId INNER JOIN
		dbo.MntAssetType AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		dbo.MntGroupType AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS lca ON lc.ActionID = lca.RefItemID LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = a.AssetTypeID LEFT OUTER JOIN
		dbo.MntAsset AS a2 ON lc.OldAssetID = a2.AssetId
	WHERE 
	   (lc.Deleted IS NULL and lc.OldAssetID is null)

	UNION ALL

	SELECT    
		lc.LocChangeID,
		a.AssetId,
		lc.ActionID,
		lca.Display AS LocationChangeAction,
		lc.LocChangeDate, 
		lc.LocChangeNo,
		lc.Location,
		a.Name AS AssetOut,
		lc.OldLocationTo AS LocationTo,
		a2.Name AS AssetIn,
		lc.NewLocationFrom AS LocatioFrom, 
		lc.Operator,
		lc.ApprovedBy,
		t.AssetTypeID,
		g.MntGroupTypeID,
		atm.AssetTypeIDsPath,
		lc.LocationID
	FROM  
		dbo.LocChange AS lc INNER JOIN
		dbo.MntAsset AS a on lc.OldAssetID = a.AssetId INNER JOIN
		dbo.MntAssetType AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		dbo.MntGroupType AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS lca ON lc.ActionID = lca.RefItemID LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = a.AssetTypeID LEFT OUTER JOIN
		dbo.MntAsset AS a2 ON lc.NewAssetID = a2.AssetId
	WHERE
		(lc.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[FormulaList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FormulaList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		fu.FormulaUsageID,
		fd.FormulaDefID,
		fu.ItemIndex,
		fu.ParentObjectID,
		CASE WHEN @language = 0 THEN COALESCE(fu.DisplayENU, fu.DisplayA, fu.DisplayB) 
				WHEN @language = 1 THEN COALESCE(fu.DisplayA, fu.DisplayENU, fu.DisplayB) 
				WHEN @language = 2 THEN COALESCE(fu.DisplayB, fu.DisplayENU, fu.DisplayA) END AS Display,
		CASE WHEN @language = 0 THEN COALESCE(fu.DescriptionENU, fu.DescriptionA, fu.DescriptionB) 
				WHEN @language = 1 THEN COALESCE(fu.DescriptionA, fu.DescriptionENU, fu.DescriptionB) 
				WHEN @language = 2 THEN COALESCE(fu.DescriptionB, fu.DescriptionENU,fu.DescriptionA) END AS Description,
		fu.FormulaResult,
		fu.FormulaResultType,
		t.Description AS FormulaResultTypeText,
		fd.Unit
	FROM 
		dbo.FormulaUsage AS fu INNER JOIN
		dbo.FormulaDef AS fd ON fu.FormulaDefID = fd.FormulaDefID LEFT OUTER JOIN
		web.MntTextList(@language) AS t on fu.FormulaResultType = t.ItemIdx
	WHERE
		fu.Deleted IS NULL AND fd.Deleted IS NULL AND t.ObjectName = 'FormulaDataType'
)
GO
/****** Object:  UserDefinedFunction [web].[RecloserAssetTypeList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[RecloserAssetTypeList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		r.RecloserTypeID,
		r.AssetTypeID,
		r.RclTypeID,      
		rt.Display AS RecloserType, 
		r.SinglePhase, 
		r.MaximumVoltage, 
		r.BIL, 
		r.MaxContCurrent, 
		r.MaxInterruptCurrent,
		r.MinTripCurrent, 
		r.ReclosingTime,   
		r.InteruptingMedium AS ExtinctionMediumID,
		im.Display AS ExtincionMedium, 
		r.Control AS ControlID,   
		c.Display AS [Control], 
		r.NominalVoltage1, 
		r.NominalVoltage2, 
		r.Deleted
	FROM    
		dbo.AmTypeRecloser AS r LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS im ON r.InteruptingMedium = im.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS c ON r.Control = c.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS rt ON r.RclTypeID = rt.RefItemID
)		


GO
/****** Object:  UserDefinedFunction [web].[RecloserAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[RecloserAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
 			r.RecloserID, 
			r.RclTypeID,
			rt.Display AS RecloserType, 
			r.SinglePhase, 
			r.MaximumVoltage, 
			r.BIL, 
			r.MaxContCurrent, 
			r.MaxInterruptCurrent, 
			r.MinTripCurrent,
			r.ReclosingTime, 
			r.InteruptingMedium AS ExtinctionMediumID,
			im.Display AS ExtinctionMedium, 
			r.Control AS ControlID,
			c.Display AS [Control], 
			r.Deleted, 
			r.AssetID
	FROM    
			dbo.AmObRecloser AS r LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS im ON r.InteruptingMedium = im.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS c ON r.Control = c.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS rt ON r.RclTypeID = rt.RefItemID
)


GO
/****** Object:  UserDefinedFunction [web].[FormulaAssignList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[FormulaAssignList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		fa.FormulaAssignID,
		fd.FormulaDefID,
		fa.ItemIndex,
		fa.TypeID,
		CASE WHEN @language = 0 THEN COALESCE(fd.DisplayENU, fd.DisplayA, fd.DisplayB) 
				WHEN @language = 1 THEN COALESCE(fd.DisplayA, fd.DisplayENU, fd.DisplayB) 
				WHEN @language = 2 THEN COALESCE(fd.DisplayB, fd.DisplayENU, fd.DisplayA) END AS Display,
		CASE WHEN @language = 0 THEN COALESCE(fd.DescriptionENU, fd.DescriptionA, fd.DescriptionB) 
				WHEN @language = 1 THEN COALESCE(fd.DescriptionA, fd.DescriptionENU, fd.DescriptionB) 
				WHEN @language = 2 THEN COALESCE(fd.DescriptionB, fd.DescriptionENU,fd.DescriptionA) END AS Description,
		fd.FormulaResult,
		fd.FormulaResultString,
		fd.FormulaResultMask,
		fd.FormulaResultType,
		t.Description AS FormulaResultTypeText,
		fd.Unit
	FROM 
		dbo.FormulaAssign AS fa INNER JOIN
		dbo.FormulaDef AS fd ON fa.FormulaDefID = fd.FormulaDefID LEFT OUTER JOIN
		web.MntTextList(@language) AS t on fd.FormulaResultType = t.ItemIdx
	WHERE
		fa.Deleted IS NULL AND fd.Deleted IS NULL AND t.ObjectName = 'FormulaDataType'
)
GO
/****** Object:  UserDefinedFunction [web].[RelayParameterList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelayParameterList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
SELECT
	rp.RelayParamSetID, 
	rpb.RelParBlockID, 
	rv.OrgName, -- ENU excluded -- IP
	rpm.ParamName, -- ENU excluded -- IP
    rpm.ParamDesc, -- ENU excluded -- IP
	rpm.Unit, -- ENU excluded -- IP
	rp.Comment, 
	rp.LoginName, 
	rp.SheetFlag, 
    rpm.HelperFlag, 
	rpm.RequiredFlag, 
	rpm.XRioFlag, 
	rpm.MappingTag, 
	rpm.CapeTag, 
    rpm.[Address], 
	rpm.XRioID, 
	rp.IpsUserName, 
	rp.DateLastUpdate, 
	rp.RelayParamID, 

	CASE 
		WHEN rpm.DataType = 'Enum' THEN t.[Text]
		WHEN SQL_VARIANT_PROPERTY(rp.Actual, 'BaseType') IN ('float', 'decimal') THEN NULL
		ELSE CAST(rp.Actual AS nvarchar(200)) END AS ValueColumn,

    CASE WHEN SQL_VARIANT_PROPERTY(rp.Actual, 'BaseType') IN ('float', 'decimal') THEN CAST(rp.Actual AS float) ELSE NULL END AS ValueColumnDecimal,

	 rp.Deleted, 
     rp.RelParModelID, 
	 rpm.DataType, 
	 rp.RelParValOrgID, 
	 rp.VisibleFlag, 
	 rp.AssetID, 
     rp.RelaySettingID, 
	 rp.ReportFlag, 
	 rp.PrimNom, 
	 rp.PrimAct, 
	 rp.SecNom, 
     rp.Imported, 
	 rp.MachineName, 
	 rpm.ParamPath,  -- ENU excluded -- IP
	 rpm.RelParEnumID, 
     (CASE WHEN rp.Actual IS NULL 
				THEN CAST(1 AS bit) 
				ELSE CAST(0 AS bit) END) AS IsValueNULL, 
	 dbo.uf_BlockPath(rpb.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS BlockPath
FROM  
	dbo.RelayParam AS rp LEFT OUTER JOIN
    web.RelParValOrgList(@lang) AS rv ON rp.RelParValOrgID = rv.RelParValOrgID LEFT OUTER JOIN
    web.RelParModelList(@lang) AS rpm ON rp.RelParModelID = rpm.RelParModelID LEFT OUTER JOIN
    dbo.RelParBlock AS rpb ON rpm.RelParBlockID = rpb.RelParBlockID LEFT OUTER JOIN
	web.RelParEnumItemList(0) t ON t.RelparEnumItemID = rp.Actual AND rpm.DataType = 'Enum'
WHERE 
	(rp.Deleted IS NULL) AND (rpm.Deleted IS NULL)
)

GO
/****** Object:  UserDefinedFunction [web].[OhlLists]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[OhlLists](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
		SELECT 
		ohl.AssetId AS 'OhlId', 
		ohl.Name AS 'OhlName', 
		f.NameA AS 'ShortName', 
		vl.ShortName AS 'VoltageLevel', 
		--fp.LocationPath,
		CASE 
			WHEN fp.LocationPath LIKE 'EMS/BEOGRAD%' THEN '1. Beograd'
			WHEN fp.LocationPath LIKE N'EMS/NIŠ/%' THEN '3. Nis'
			WHEN fp.LocationPath LIKE 'EMS/NOVI SAD/%' THEN '2. Novi Sad'
			WHEN fp.LocationPath LIKE 'EMS/VALJEVO/%' THEN '6. Valjevo'
			WHEN fp.LocationPath LIKE 'EMS/BOR%' THEN '5. Bor'
			WHEN fp.LocationPath LIKE N'EMS/KRUŠEVAC/%' THEN '4. Krusevac'
			WHEN fp.LocationPath LIKE N'EMS/OBILIĆ/%' THEN '7. Obilic'
			WHEN fp.LocationPath LIKE 'EMS%Interkonektivni dalekovodi/%' THEN 'Interconnective'
			ELSE 'Between Regions'
		END AS 'Region',
		ts1.FolderId AS 'ObjectFromFolderId',
		ts1.NameB AS 'ObjectFromName',
		ts2.FolderId AS 'ObjectToFolderId',
		ts2.NameB AS 'ObjectToName'
	FROM
		MntAsset AS ohl
		JOIN MntAssetType AS ohlat ON ohlat.AssetTypeID = ohl.AssetTypeID
		LEFT JOIN MntDevice AS d ON d.AssetID = ohl.AssetId
		LEFT JOIN MntRefItem vl ON vl.RefItemID = d.DeviceVoltageLevel
		JOIN MntFolder AS f ON f.FolderID = ohl.FolderID
		JOIN web.MntFolderPathList(2/*@language*/) AS fp ON fp.FolderId = f.FolderId 
		JOIN AmObLineSpan AS ls ON ls.AssetID = ohl.AssetId
		LEFT JOIN MntFolder AS f1 ON f1.FolderId = ls.ObjectFromID AND f1.Deleted IS NULL
		LEFT JOIN MntFolder AS vl1 ON vl1.FolderId = f1.ParentFolderId AND vl1.Deleted IS NULL  
		LEFT JOIN MntFolder AS ts1 ON ts1.FolderID = vl1.ParentFolderId AND ts1.Deleted IS NULL
		LEFT JOIN MntFolder AS f2 ON f2.FolderId = ls.ObjectToID AND f2.Deleted IS NULL
		LEFT JOIN MntFolder AS vl2 ON vl2.FolderId = f2.ParentFolderId AND vl2.Deleted IS NULL  
		LEFT JOIN MntFolder AS ts2 ON ts2.FolderID = vl2.ParentFolderId AND ts2.Deleted IS NULL
	WHERE
		ohl.Deleted IS NULL
		AND ohlat.Deleted IS NULL
		AND f.Deleted IS NULL
		AND ohl.Name LIKE 'DV%'
		AND ohlat.NameB = 'Dalekovod'
	
)


GO
/****** Object:  UserDefinedFunction [web].[WfConditionTransitionList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[WfConditionTransitionList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		wfCondition.ConditionID, 
		wfCondition.ConditionDefID, 
		wfCondition.WfStateID, wfCondition.ItemIndex, 
		wfCondition.Result, 
		wfCondition.EvaluationTime,
		wfConditionDef.Description AS ConditionDefIDDescription,
		t.Description AS ExecActionIDDescription, 
		wfConditionDef.ExecActionID,
		wfConditionDef.TypeID,
		t2.Description AS TypeIDDescription
	FROM  
		ScnWfCondition wfCondition LEFT  JOIN
		ScnWfConditionDef wfConditionDef ON wfCondition.ConditionDefID = wfConditionDef.ConditionDefID LEFT JOIN
		web.MntTextList(@language) t2 ON t2.ItemId = wfConditionDef.TypeID LEFT JOIN 
		web.MntTextList(@language) t ON t.ItemId = wfConditionDef.ExecActionID 
	WHERE 
		wfCondition.Deleted IS NULL AND wfConditionDef.Deleted IS NULL

)
GO
/****** Object:  View [web].[TempIDView]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [web].[TempIDView]
AS

SELECT NEWID() AS RecordID
GO
/****** Object:  UserDefinedFunction [web].[CapeRelayParameterComparisonList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[CapeRelayParameterComparisonList](@assetId UNIQUEIDENTIFIER, @relayParameterSetID UNIQUEIDENTIFIER, @lang SMALLINT)
RETURNS TABLE
AS

RETURN
(

	--RelayParameters with CapeTag defined which are found in the CapeRelaySettings of Asset which ID is passed
	SELECT 
		(SELECT TOP 1 RecordID FROM web.TempIDView) AS ComparisonDeltaID,
		rp.AssetID,
		rp.RelayParamID AS RelayParameterID,
		rp.RelParModelID AS RelayParameterModelID,
		rp.RelParBlockID AS RelayParameterBlockID,
		rp.BlockPath AS RelayParameterPath,
		rp.SheetFlag AS Sheet,
		rp.OrgName AS Origin,
		rp.ParamName AS RelayParameterName,
		rp.ParamDesc AS RelayParameterDescription,
		rp.CapeTag AS CapeTag,
		NULL AS Remark,
		rp.ValueColumn AS ValueDB,
		rp.ValueColumnDecimal AS ValueDBDouble,
		crs.ValueText AS ValueSite,
		CASE WHEN crs.ValueText IS NULL THEN crs.ValueNumeric ELSE NULL END AS ValueSiteDouble
	FROM 
		web.RelayParameterList(@lang) rp INNER JOIN
		dbo.CapeRelaySetting crs ON ISNULL(crs.CapeTag, '') <> '' AND crs.AssetID = @assetId AND rp.CapeTag = crs.CapeTag
	WHERE
		rp.RelayParamSetID = @relayParameterSetId AND ISNULL(rp.CapeTag, '') <> '' AND
		(rp.VisibleFlag IS NULL OR (rp.VisibleFlag IS NOT NULL AND rp.VisibleFlag = 1)) AND
		(rp.HelperFlag IS NULL OR (rp.HelperFlag IS NOT NULL AND rp.HelperFlag = 0)) AND
		rp.Deleted IS NULL AND crs.Deleted IS NULL AND
	
		--Conditions for filtering the proper RelayParmeters with the CapeTag defined
		(
			--String values
			(
				(rp.ValueColumn IS NULL AND crs.ValueText IS NOT NULL) OR (rp.ValueColumn IS NOT NULL AND crs.ValueText IS NULL) 
				OR
				(CAST(CAST(rp.ValueColumn AS nvarchar(200)) AS binary) <> CAST(CAST(crs.ValueText AS nvarchar(200)) AS binary))
			)
			OR
			--Decimal values
			(
				(rp.ValueColumnDecimal IS NULL AND crs.ValueNumeric IS NOT NULL AND crs.ValueText IS NULL)
				OR
				(rp.ValueColumnDecimal IS NOT NULL AND crs.ValueNumeric IS NULL AND crs.ValueText IS NULL)
				OR
				(CAST(CAST(rp.ValueColumnDecimal AS nvarchar(200)) AS binary) <> CAST(CAST(crs.ValueNumeric AS nvarchar(200)) AS binary) AND crs.ValueText IS NULL)
			)
			OR
			--NULL values
			(rp.ValueColumn IS NULL AND crs.ValueText IS NULL AND rp.ValueColumnDecimal IS NULL AND crs.ValueNumeric IS NULL)
		) AND
		--Comparing String and Decimal values
		(
			not (rp.ValueColumn IS NULL AND rp.ValueColumnDecimal IS NOT NULL AND crs.ValueText IS NOT NULL AND crs.ValueNumeric IS NULL AND CAST(CAST(rp.ValueColumnDecimal AS nvarchar(200)) AS binary) = CAST(CAST(crs.ValueText AS nvarchar(200)) AS binary))
		)

	UNION ALL

	--RelayParameters with CapeTag defined which are not found in the CapeRelaySettings of Asset which ID is passed
	SELECT 
		(SELECT TOP 1 RecordID FROM web.TempIDView) AS ComparisonDeltaID,
		rp.AssetID,
		rp.RelayParamID AS RelayParameterID,
		rp.RelParModelID AS RelayParameterModelID,
		rp.RelParBlockID AS RelayParameterBlockID,
		rp.BlockPath AS RelayParameterPath,
		rp.SheetFlag AS Sheet,
		rp.OrgName AS Origin,
		rp.ParamName AS RelayParameterName,
		rp.ParamDesc AS RelayParameterDescription,
		rp.CapeTag AS CapeTag,
		'Not found in CAPE-parameters' AS Remark,
		rp.ValueColumn AS ValueDB,
		rp.ValueColumnDecimal AS ValueDBDouble,
		NULL AS ValueSite,
		NULL AS ValueSiteDouble
	FROM
		web.RelayParameterList(@lang) rp LEFT JOIN
		dbo.CapeRelaySetting crs ON ISNULL(crs.CapeTag, '') <> '' AND crs.AssetID = @assetId AND rp.CapeTag = crs.CapeTag
	WHERE
		rp.RelayParamSetID = @relayParameterSetID AND ISNULL(rp.CapeTag, '') <> '' AND
		(rp.VisibleFlag IS NULL OR (rp.VisibleFlag IS NOT NULL AND rp.VisibleFlag = 1)) AND
		(rp.HelperFlag IS NULL OR (rp.HelperFlag IS NOT NULL AND rp.HelperFlag = 0)) AND
		rp.Deleted IS NULL AND crs.CapeRelaySettingID IS NULL

	UNION ALL

	--CapeRelaySettings of the Asset which ID is passed, with CapeTag defined, not found in RelayParameters with defined CapeTags
	SELECT
		(SELECT TOP 1 RecordID FROM web.TempIDView) AS ComparisonDeltaID,
		@assetId AS AssetID,
		NULL AS RelayParameterID,
		NULL AS RelayParameterModelID,
		NULL AS RelayParameterBlockID,
		NULL AS RelayParameterPath,
		NULL AS Sheet,
		NULL AS Origin,
		NULL AS RelayParameterName,
		NULL AS RelayParameterDescription,
		crs.CapeTag AS CapeTag,
		'Not found in database' AS Remark,
		NULL AS ValueDB,
		NULL AS ValueDBDouble,
		crs.ValueText AS ValueSite,
		crs.ValueNumeric AS ValueSiteDouble
	FROM
		dbo.CapeRelaySetting crs LEFT JOIN
		web.RelayParameterList(@lang) rp ON rp.RelayParamSetID = @relayParameterSetId AND ISNULL(rp.CapeTag, '') <> '' AND CAST(rp.CapeTag AS binary) = CAST(crs.CapeTag AS binary)
	WHERE 
		crs.Deleted IS NULL AND crs.AssetID = @assetId AND ISNULL(crs.CapeTag, '') <> '' AND rp.RelayParamSetID IS NULL

)
GO
/****** Object:  UserDefinedFunction [web].[ProtectionRelayAssetList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ProtectionRelayAssetList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		a.AssetId, 
		a.[Owner], 
		fp.LocationPath AS LocationPath, 
		a.Name AS AssetName, 
		a.BookkeepingNumber, 
		a.InternalRefNumber, 
		d.Serial, 
		a.Barcode, 
		a.SapEQUNR, 
		at.Manufacturer, 
		at.Name AS AssetTypeName, 
		td.[Description] AS AssetTypeDesc, 
		rt.RelayName AS LogicalModelName, 
		rt.RelayVersion AS LogicalModelVersion, 
		rm.ModelNumber, 
		rd.FirmwareVersion, 
		rd.HardwareVersion, 
		a.AssetTypeId, 
		at.MntAssetTypeDescriptionID
	FROM  
		dbo.MntAsset AS a LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS fp ON a.FolderId = fp.FolderID LEFT OUTER JOIN
		dbo.MntDevice AS d ON a.AssetId = d.AssetID LEFT OUTER JOIN
		web.MntAssetTypeList(@lang) AS at ON a.AssetTypeId = at.AssetTypeID LEFT OUTER JOIN
		web.MntAssetTypeDescriptionList(@lang) AS td ON at.MntAssetTypeDescriptionID = td.MntAssetTypeDescriptionID LEFT OUTER JOIN
		dbo.RelayType AS rt ON at.RelayTypeID = rt.RelayTypeID LEFT OUTER JOIN
		dbo.RelayData AS rd ON a.AssetId = rd.AssetID LEFT OUTER JOIN
		dbo.RelayModNum AS rm ON rd.RelayModNumID = rm.RelayModNumID
	WHERE 
		(a.Deleted IS NULL) AND (d.Deleted IS NULL) AND (rd.Deleted IS NULL) AND (rd.RelayDataID IS NOT NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[BushingAssetDeviceList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[BushingAssetDeviceList] (@language SMALLINT)
RETURNS TABLE 
AS

RETURN
(
	SELECT     
		a.BushingID, 
		a.AssetID, 
		a.Designation AS DesignationID, 
		d.Display AS Designation,
		a.Type AS TypeID, 
		t.Display AS [Type],
		a.ConstructionType AS ConstructionTypeID, 
		ct.Display AS ConstructionType,
		a.Un, 
		a.Amps, 
		a.C1Pf,
		a.C1Cap, 
		a.C2Pf, 
		a.C2Cap, 
		a.Deleted
	FROM 
		dbo.AmObPtBushing AS a LEFT OUTER JOIN
		web.MntRefItemList(@language) AS d ON a.Designation = d.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS t ON a.Type = t.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS ct ON a.ConstructionType = ct.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[UsrGroupsList]    Script Date: 11/6/2025 10:04:21 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[UsrGroupsList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		[GroupID],
		[WorkAreaID],
		CASE WHEN @language = 0 THEN COALESCE(NameENU, NameA, NameB) 
			 WHEN @language = 1 THEN COALESCE(NameA, NameENU, NameB) 
			 WHEN @language = 2 THEN COALESCE(NameB, NameENU, NameA) END AS Name,
		CASE WHEN @language = 0 THEN COALESCE(DescriptionENU, [DescriptionA], [DescriptionB]) 
			 WHEN @language = 1 THEN COALESCE(DescriptionA, [DescriptionENU], [DescriptionB]) 
			 WHEN @language = 2 THEN COALESCE(DescriptionB, [DescriptionENU], [DescriptionA]) END AS [Description]
	FROM 
		[dbo].UsrGroups
);

GO
/****** Object:  UserDefinedFunction [web].[UsrInvisibleObjectsList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[UsrInvisibleObjectsList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[UsrInvisibleObjectID],
		uib.[GroupID],
		ug.Name AS GroupName,
		[TypeID],
		tl.Description AS [Type],
		[ObjectID],
		[ObjectInvisible],
		CASE 
			WHEN t.DescriptionENU = 'Location' THEN f.Name
			WHEN t.DescriptionENU = 'Asset Group' THEN gt.Description
		END AS ObjectName

	FROM 
		[dbo].[UsrInvisibleObjects] AS uib INNER JOIN
		[web].[UsrGroupsList](@language) AS ug ON uib.GroupID = ug.GroupID LEFT OUTER JOIN
		[dbo].[MntText] AS t ON uib.TypeID = t.ItemId  LEFT OUTER JOIN
		[web].[MntTextList](@language) AS tl ON uib.TypeID = tl.ItemId  LEFT OUTER JOIN
		[web].[MntFolderList](@language) AS f ON f.FolderId = ObjectID LEFT OUTER JOIN
		[web].[MntGroupTypeList](@language) AS gt ON gt.MntGroupTypeID = ObjectID
);

GO
/****** Object:  UserDefinedFunction [web].[ProtectionOperationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ProtectionOperationList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		po.FaultPOID
		,po.FaultRecordID
		,po.TestObjectID
		,po.PODateTime
		,po.POTimeQualityID
		,mriTime.Display AS POTimeQuality
		,f.Name AS Fault
		,fm.LocationPath AS FolderPath
		,a.AssetId
		,a.Name AS AssetName
		,a.InternalRefNumber
		,f.DisturbanceOnly
		,po.POStatusID
		,fs.Display AS POStatus 
		,po.PODescription
		,po.ProtectionTrip
		,po.SelectiveProtectionTrip
		,po.FaultProtectionOperationID
		,mriOperation.Display AS ProtectionOperationName
		,po.FaultProtectionFunctionTypeID
		,mriFunction.Display AS ProtectionFunctionType
		,po.ProtectionTripFailed 
		,po.FaultPTFailedErrorTypeID
		,mriError.Display AS ProtectionFailedErrorType
		,po.FaultPTFailedReasonID
		,r.Name AS ProtectionFailedReason
		,po.AutoReclosure
		,po.FaultARCResultID
		,mriARCResult.Display AS ARCResult
		,po.POInfoSourceID
		,si.Display AS SourceInfo
		,po.SourceName
		,po.ReferenceID
		,po.Comment
		,po.Deleted
		,dv.Serial AS SerialNumber
		,CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment
		,CAST(CASE WHEN fc.FaultPOID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasFaultComtrade
		,po.POMemo AS Memo
	FROM 
		dbo.FaultPO AS po 
		LEFT JOIN web.MntRefItemList(@lang) AS mriTime ON po.POTimeQualityID = mriTime.RefItemID 
		LEFT JOIN dbo.FaultRecord AS f ON po.FaultRecordID = f.FaultRecordID
		LEFT JOIN dbo.MntAsset AS a ON po.TestObjectID = a.AssetId 
		LEFT JOIN dbo.MntDevice AS dv ON a.AssetId = dv.AssetID 
		LEFT JOIN web.MntFolderPathList(@lang) AS fm ON a.FolderId = fm.FolderID 
		LEFT JOIN web.MntRefItemList(@lang) AS fs ON po.POStatusID = fs.RefItemID 
		LEFT JOIN web.MntRefItemList(@lang) AS mriOperation ON po.FaultProtectionOperationID = mriOperation.RefItemID
		LEFT JOIN web.MntRefItemList(@lang) AS mriFunction ON po.FaultProtectionFunctionTypeID = mriFunction.RefItemID 
		LEFT JOIN web.MntRefItemList(@lang) AS mriError ON po.FaultPTFailedErrorTypeID = mriError.RefItemID 
		LEFT JOIN web.MntRefItemList(@lang) AS mriARCResult ON po.FaultARCResultID = mriARCResult.RefItemID 
		LEFT JOIN web.MntRefItemList(@lang) AS si ON po.POInfoSourceID = si.RefItemID
		LEFT JOIN dbo.FaultReason AS r ON po.FaultPTFailedReasonID = r.FaultReasonID 
		LEFT JOIN (SELECT DISTINCT RowID FROM dbo.MntAttachment) att ON po.FaultPOID = att.RowID 
		LEFT JOIN (SELECT DISTINCT FaultPOID FROM dbo.FaultComtrade) fc ON fc.FaultPOID = po.FaultPOID
		LEFT JOIN dbo.MntMemo m ON po.FaultPOID = m.MemoID
)		
GO
/****** Object:  UserDefinedFunction [web].[RelayParameterComparisonList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[RelayParameterComparisonList](@selectedRelayParameterSetID UNIQUEIDENTIFIER, @relayParameterSetID UNIQUEIDENTIFIER, @lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	--RelayParameters from current RelayParameterSet compared with the selected RelayParameterSet
	SELECT
		(SELECT TOP 1 RecordID FROM web.TempIDView) AS ComparisonDeltaID,
		rp.AssetID,
		rp.RelayParamID AS RelayParameterID,
		rp.RelParModelID AS RelayParameterModelID,
		rp.RelParBlockID AS RelayParameterBlockID,
		rp.SheetFlag AS Sheet,
		rp.OrgName AS Origin,
		rp.ParamName AS RelayParameterName,
		CASE WHEN ISNUMERIC(rp.ValueColumn) IS NOT NULL THEN (CASE WHEN ISNUMERIC(rp.ValueColumn) = 1 THEN 'True' ELSE 'False' END) ELSE '300' END AS RelayParameterDescription,  
		NULL AS Remark,
		rp.ValueColumn AS ValueDB,
		rp.ValueColumnDecimal AS ValueDBDouble,
		rpc.ValueColumn AS ValueSite,
		rpc.ValueColumnDecimal AS ValueSiteDouble,
	    dbo.uf_BlockPath(rpc.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS ParamPath
	FROM 
		web.RelayParameterList(@lang) rp LEFT JOIN
		web.RelayParameterList(@lang) rpc ON rpc.RelayParamSetID = @selectedRelayParameterSetId AND rp.RelParModelID = rpc.RelParModelID
	WHERE
		rp.Deleted IS NULL AND rp.RelayParamSetID = @relayParameterSetID AND
		(rp.VisibleFlag IS NULL OR (rp.VisibleFlag IS NOT NULL AND rp.VisibleFlag = 1)) AND
		(
			--String Values
			(
				(rp.ValueColumn IS NOT NULL AND rpc.ValueColumn IS NOT NULL AND rp.ValueColumnDecimal IS NULL AND rpc.ValueColumnDecimal IS NULL AND rp.ValueColumn <> rpc.ValueColumn)
				OR
				(rp.ValueColumn IS NULL AND rpc.ValueColumn IS NOT NULL AND rp.ValueColumnDecimal IS NULL AND rpc.ValueColumnDecimal IS NULL)
			)
			OR
			--Decimal Values
			(
				(rp.ValueColumn IS NULL AND rpc.ValueColumn IS NULL AND rp.ValueColumnDecimal IS NOT NULL AND rpc.ValueColumnDecimal IS NOT NULL AND rp.ValueColumnDecimal <> rpc.ValueColumnDecimal)
				OR
				(rp.ValueColumn IS NULL AND rpc.ValueColumn IS NULL AND rp.ValueColumnDecimal IS NULL AND rpc.ValueColumnDecimal IS NOT NULL)
			)
			OR
			--Comparing String and Decimal values - part 1
			(
				(
					rp.ValueColumn IS NOT NULL AND rp.ValueColumnDecimal IS NULL AND rpc.ValueColumn IS NULL AND rpc.ValueColumnDecimal IS NOT NULL AND
					(
						(ISNUMERIC(rp.ValueColumn) IS NOT NULL AND ISNUMERIC(rp.ValueColumn) = 1 AND CAST(rp.ValueColumn AS FLOAT) <> CAST(rpc.ValueColumnDecimal AS FLOAT))
						OR
						(ISNUMERIC(rp.ValueColumn) IS NOT NULL AND ISNUMERIC(rp.ValueColumn) = 0)
					)
				)
			)
			OR
			--Comparing String and Decimal values - part 2
			(
				rp.ValueColumn IS NULL AND rp.ValueColumnDecimal IS NOT NULL AND rpc.ValueColumn IS NOT NULL AND rpc.ValueColumnDecimal IS NULL AND
				(
					(ISNUMERIC(rpc.ValueColumn) IS NOT NULL AND ISNUMERIC(rpc.ValueColumn) = 1 AND CAST(rpc.ValueColumn AS FLOAT) <> CAST(rp.ValueColumnDecimal AS FLOAT))
					OR
					(ISNUMERIC(rpc.ValueColumn) IS NOT NULL AND ISNUMERIC(rpc.ValueColumn) = 0)
				)
			)
		)
	
	UNION ALL
	
	--RelayParameters from current RelayParameterSet which are not found in the selected RelayParameterSet
	SELECT
		(SELECT TOP 1 RecordID FROM web.TempIDView) AS ComparisonDeltaID,
		rp.AssetID,
		rp.RelayParamID AS RelayParameterID,
		rp.RelParModelID AS RelayParameterModelID,
		rp.RelParBlockID AS RelayParameterBlockID,
		rp.SheetFlag AS Sheet,
		rp.OrgName AS Origin,
		rp.ParamName AS RelayParameterName,
		rp.ParamDesc AS RelayParameterDescription,
		'Not found in Other-ParameterSet.' AS Remark,
		NULL AS ValueDB,
		NULL AS ValueDBDouble,
		rp.ValueColumn AS ValueSite,
		rp.ValueColumnDecimal AS ValueSiteDouble,
	    dbo.uf_BlockPath(rp.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS ParamPath
	FROM
		web.RelayParameterList(@lang) rp LEFT JOIN
		web.RelayParameterList(@lang) rpc ON rpc.RelayParamSetID = @selectedRelayParameterSetID AND rpc.RelParModelID = rp.RelParModelID AND (rpc.VisibleFlag IS NULL OR (rpc.VisibleFlag IS NOT NULL AND rpc.VisibleFlag = 1))
	WHERE
		rp.Deleted IS NULL AND (rp.VisibleFlag IS NULL OR (rp.VisibleFlag IS NOT NULL AND rp.VisibleFlag = 1)) AND
		rp.RelayParamSetID = @relayParameterSetID AND rpc.RelayParamSetID IS NULL

	UNION ALL

	--RelayParameters from selected RelayParameterSet which are not found in the current RelayParameterSet
	SELECT
		(SELECT TOP 1 RecordID FROM web.TempIDView) AS ComparisonDeltaID,
		rpc.AssetID,
		rpc.RelayParamID AS RelayParameterID,
		rpc.RelParModelID AS RelayParameterModelID,
		rpc.RelParBlockID AS RelayParameterBlockID,
		rpc.SheetFlag AS Sheet,
		rpc.OrgName AS Origin,
		rpc.ParamName AS RelayParameterName,
		rpc.ParamDesc AS RelayParameterDescription,
		'Not found in database.' AS Remark,
		NULL AS ValueDB,
		NULL AS ValueDBDouble,
		rpc.ValueColumn AS ValueSite,
		rpc.ValueColumnDecimal AS ValueSiteDouble,
    	 dbo.uf_BlockPath(rpc.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS ParamPath
	FROM
		web.RelayParameterList(@lang) rpc LEFT JOIN
		web.RelayParameterList(@lang) rp ON rp.RelayParamSetID = @relayParameterSetID AND rp.RelParModelID = rp.RelParModelID AND (rp.VisibleFlag IS NULL OR (rp.VisibleFlag IS NOT NULL AND rp.VisibleFlag = 1))
	WHERE 
		rpc.Deleted IS NULL AND (rpc.VisibleFlag IS NULL OR (rpc.VisibleFlag IS NOT NULL AND rpc.VisibleFlag = 1)) AND
		rpc.RelayParamSetID = @selectedRelayParameterSetID AND rp.RelayParamSetID IS NULL
)

GO
/****** Object:  UserDefinedFunction [web].[AssetWorkingList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[AssetWorkingList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		h.AlertClassIndex AS HealthIndex,
		a.AssetId,
		a.FolderId,
		o.Display AS Owner,
		a.OwnerID,
		fm.LocationPath AS FolderPath,
		a.Name,
		t.Name AS AssetTypeName,
		dv.Serial,
		t.Manufacturer,
		g.[Description] AS AssetGroupName,
		d.[Description], 
		a.InternalRefNumber,
		a.SapEQUNR,
		a.CreationOrigin,
		a.Barcode,
		a.Comment,
		t.MntGroupTypeID,
		fmw.TreeViewID,
		fmw.Selected,
		a.BookkeepingNumber,
		fmw.UserID,
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment, 
		atm.HasAssetTypeAttachment, 
		CAST(CASE WHEN attGroup.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAssetGroupAttachment, 
		a.AssetTypeId,
		f.LocationTypeID,
		t.MntAssetTypeDescriptionID, 
		t.MntTechnologyID,
		fm.FolderPath AS FolderIDsPath,
		a.CreationDate,
		a.GPS_Latitude,
		a.GPS_Longitude,
		a.ParentAssetId,
		atm.AssetTypeIDsPath, 
		co.[Description] AS CreationOriginText, 
		a.ExcludedFromSAP, 
		a.DiscardDate,
		(SELECT COUNT(*) FROM MntNotification WHERE SourceObjectID = a.AssetId AND Deleted IS NULL) AS NotCount,
		pv.PropValue AS SubstationShortName,
		pv1.PropValue AS CB_NO
	FROM  
		dbo.MntAsset AS a INNER JOIN
		web.FolderMapWorking AS fmw ON a.FolderId = fmw.FolderID INNER JOIN
		web.MntFolderPathList(@language) AS fm ON fmw.FolderID = fm.FolderID INNER JOIN
		web.MntAssetTypeList(@language) AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntAssetTypeDescriptionList(@language) AS d ON t.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID LEFT OUTER JOIN
		dbo.MntDevice AS dv ON a.AssetId = dv.AssetID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON a.AssetId = att.RowID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS attGroup ON t.MntGroupTypeID = attGroup.RowID LEFT OUTER JOIN
		dbo.MntFolder AS f ON f.FolderId = fm.FolderID LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = t.AssetTypeID LEFT OUTER JOIN
		web.MntTextList(@language) AS co ON a.CreationOrigin = co.ItemIdx AND co.ObjectName = 'CreationOrigin' LEFT OUTER JOIN
		web.MntRefItemList(@language) AS o ON a.OwnerID = o.RefItemID LEFT JOIN
		dbo.CmHealthIndex h ON a.AssetID = h.HealthIndexID LEFT JOIN 
		(SELECT PropValue, ObjectID FROM dbo.MntPropValue WHERE MntPropDefID = '3280b8e6-4c8e-4597-af0e-5450ae2e6366') pv ON f.StationID = pv.ObjectID  LEFT JOIN
		(SELECT PropValue, ObjectID FROM dbo.MntPropValue pv INNER JOIN dbo.MntPropDef pd ON pv.MntPropDefID =  pd.MntPropDefID where name = 'TNB_CB_NO') pv1 ON f.FeederID = pv1.ObjectID 
	WHERE
		(a.Deleted IS NULL) AND (f.Deleted IS NULL)

);

GO
/****** Object:  UserDefinedFunction [web].[PowerTransformerWindingsListAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[PowerTransformerWindingsListAssetTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
			ptw.AmTypePtWindingID, 
			ptw.ItemIndex, 
			ptw.Unom, 
			ptw.UnomSwitchable, 
			ptw.Switchable, 
			ptw.TapChanger, 
			ptw.Snom, 
			ptw.SnomWinter, 
			ptw.Unit, 
			ptw.Inom, 
			ptw.InomWinter, 
			ptw.RotationAngle, 
			b.Display AS Bushing, 
			il.Display AS InsulationLevel, 
			ptw.Umax, 
			ptw.Uharmonic, 
			ptw.Utest, 
			ptw.Deleted,
			ptw.AssetTypeID, 
			ptw.Connention AS VectorID, 
			ptw.Bushing AS BushingID, 
			ptw.InsulationLevel AS InsulationLevelID, 
			co.Display AS VectorGroup
	FROM  
			dbo.AmTypePtWinding AS ptw LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS b ON ptw.Bushing = b.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS il ON ptw.InsulationLevel = il.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS co ON ptw.Connention = co.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[BushingAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[BushingAssetTypeList] (@lang SMALLINT) 
RETURNS TABLE
AS

RETURN
(
	SELECT     
		bt.AmTypePtBushingID, 
		bt.AssetTypeID, 
		bt.Designation AS DesignationID, 
		d.Display AS Designation, 
		bt.[Type] AS TypeID, 
		t.Display AS [Type], 
		bt.ConstructionType AS ConstructionTypeID, 
		ct.Display AS ConstructionType, 
		bt.Un, 
		bt.Amps, 
		bt.C1Pf, 
		bt.C1Cap, 
		bt.C2Pf, 
		bt.C2Cap, 
		bt.Deleted
	FROM
		dbo.AmTypePtBushing AS bt LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS d ON bt.Designation = d.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS t ON bt.Type = t.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ct ON bt.ConstructionType = ct.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[PowerTransformerWindingsListAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[PowerTransformerWindingsListAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
 			ptw.PtWindingID, 
			ptw.AssetID, 
			ptw.ItemIndex, 
			ptw.Unom, 
			ptw.UnomSwitchable, 
			ptw.Switchable, 
			ptw.TapChanger, 
			ptw.Snom, 
			ptw.SnomWinter, 
			ptw.Unit, 
			ptw.Inom, 
			ptw.InomWinter, 
			ptw.Connention, 
			vg.Display AS VectorGroup, 
			ptw.RotationAngle, 
			ptw.Grounding, 
			ptw.Bushing AS BushingID, 
			b.Display AS Bushing, 
			ptw.InsulationLevel AS InsulationLevelID, 
			il.Display AS InsulationLevel,
			ptw.EarthingSystemID,
			tes.Display AS EarthingSystem, 
			ptw.Umax, 
			ptw.Uharmonic, 
			ptw.Utest,
			ptw.Summer_Duration,
			ptw.Summer_Rating,
			ptw.Winter_Duration,
			ptw.Winter_Rating, 
			ptw.Deleted
	FROM    
			dbo.AmObPtWinding AS ptw LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS vg ON ptw.Connention = vg.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS b ON ptw.Bushing = b.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS il ON ptw.InsulationLevel = il.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS tes ON ptw.EarthingSystemID = tes.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[CBObjectAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[CBObjectAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		cb.AmObCB, 
		cb.AssetID, 
		cb.CbHcfgID, 
		cb.InterruptingMediumID, 
		im.Display AS InteruptionMedium, 
		cb.SF6quantity, 
		cb.ConstructionID, 
		ct.Display AS ConstructionType, 
		cb.InomRated, 
		cb.IshcRated AS RatedNormalCurrent, 
		cb.VnomRated, 
		cb.FnomRated, 
		cb.RnomContact, 
		cb.ResistorPPIID, 
		r.Display AS InsertionResistors,
		cb.GradingCapacitorsID, 
		gc.Display AS GradingCapacitors, 
		cb.Vmotor, 
		cb.VmotorAC, 
		cb.MechanismTypeID, 
		mt.Display AS MechanismType, 
		cb.MechanismMediumID, 
		mm.Display AS MechanismMedium, 
		cb.NSO, 
		cb.SerialR, 
		cb.SerialS, 
		cb.SerialT, 
		cb.Deleted 
	FROM 
		dbo.AmObCB AS cb LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS im ON cb.InterruptingMediumID = im.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ct ON cb.ConstructionID = ct.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS r ON cb.ResistorPPIID = r.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS gc ON cb.GradingCapacitorsID = gc.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS mt ON cb.MechanismTypeID = mt.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS mm ON cb.MechanismMediumID = mm.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[MalfunctionList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MalfunctionList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		m.MfMalfunctionID,
		a.AssetId,
		m.MfSourceID AS SourceID,
		m.MfPriorityID AS PriorityID,
		m.MfProposedActionID AS ProposedActionID,
		m.MfStatusID AS StatusID,
		m.MalfunctionDate,
		fm.LocationPath AS FolderPath, 
		a.Name, 
		st.Display AS MalfunctionStatus, 
		p.Display AS Priority, 
		m.MfDescription,
		m.WorkingState,
		m.RequireRepair,
		pa.Display AS ProposedAction,
		m.ProposedActionComment,
		m.NextActionResponsibility,
		m.ReferenceID,
		m.SourceName,
		s.Display AS SourceDescription,
		m.Comment,
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment,
		t.Name AS AssetTypeName,
		g.[Description] AS AssetGroupName,
		m.PersonReasonFinder,
		t.AssetTypeID,
		g.MntGroupTypeID,
		atm.AssetTypeIDsPath
	FROM      
		dbo.MfMalfunction AS m INNER JOIN
		dbo.MntAsset AS a on m.TestObjectID = a.AssetId INNER JOIN
		web.MntAssetTypeList(@lang) AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS fm ON a.FolderId = fm.FolderID LEFT OUTER JOIN
		web.MntGroupTypeList(@lang) AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS s ON m.MfSourceID = s.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS st ON m.MfStatusID = st.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pa ON m.MfProposedActionID = pa.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS p ON m.MfPriorityID = p.RefItemID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON m.MfMalfunctionID = att.RowID LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = a.AssetTypeID 
	WHERE   
		(m.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[CBObjectAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[CBObjectAssetTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		cb.AmTypeCBID, 
		im.Display AS InteruptionMedium, 
		cb.SF6quantity, 
		ct.Display AS ConstructionType, 
		cb.InomRated, 
		cb.IshcRated, 
		cb.VnomRated, 
		cb.FnomRated, 
		cb.RnomContact, 
		r.Display AS InsertionResistors, 
		gc.Display AS GradingCapacitors, 
		cb.Vmotor, 
		cb.VmotorAC,
		mt.Display AS MechanismType, 
		mm.Display AS MechanismMedium, 
		cb.NSO AS OperationMaintanceLimit, 
		cb.AnnounceYear, 
		cb.NSO AS NominalSwitchingOperation, 
		cb.Deleted,
		cb.AssetTypeID, 
		cb.InterruptingMediumID, 
		cb.ConstructionID, 
		cb.ResistorPPIID AS InsertionResistorsID, 
		cb.GradingCapacitorsID, 
		cb.MechanismTypeID, 
		cb.MechanismMediumID,
		cb.CbHcfgID
	FROM  
		dbo.AmTypeCB AS cb LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS im ON cb.InterruptingMediumID = im.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ct ON cb.ConstructionID = ct.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS r ON cb.ResistorPPIID = r.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS gc ON cb.GradingCapacitorsID = gc.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS mt ON cb.MechanismTypeID = mt.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS mm ON cb.MechanismMediumID = mm.RefItemID
)

GO
/****** Object:  UserDefinedFunction [web].[PowerTransformerAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[PowerTransformerAssetTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
SELECT 
		pt.AmTypeTrafoID, 
		pt.Phase, 
		pt.AutoTrafo, 
		pt.CloseHermetic, 
		pt.N2, 
		pt.Winding, 
		f.Display AS Frequency, 
		c.Display AS Cooling, 
		pt.ScrapNmbPositions, 
		pt.DetailTapChanger, 
		pt.DetailBushings, 
		pt.DetailEquipment, 
		pt.DetailLosses, 
		pt.DetailLimits, 
		pt.DetailTank, 
		pt.DetailInsulation, 
		pt.DetailDimensions, 
		pt.DetailEconomy, 
		pt.Deleted, 
		pt.AssetTypeID, 
		pt.Frequency AS FrequencyID, 
		pt.Cooling AS CoolingID, 
		pt.TapChangerSteps AS ScrapStepsID, 
		ss.Display AS ScrapSteps
FROM  
		dbo.AmTypeTrafo AS pt LEFT OUTER JOIN
        web.MntRefItemList(@lang) AS f ON pt.Frequency = f.RefItemID LEFT OUTER JOIN
        web.MntRefItemList(@lang) AS c ON pt.Cooling = c.RefItemID LEFT OUTER JOIN
        web.MntRefItemList(@lang) AS ss ON pt.TapChangerSteps = ss.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[PowerTransformerAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[PowerTransformerAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT    
			pt.PowerTrafoID, 
			pt.AssetID, 
			pt.Phase, 
			pt.AutoTrafo, 
			pt.CloseHermetic, 
			pt.N2, 
			pt.Winding, 
			pt.Frequency AS FrequencyID, 
			f.Display AS Frequency, 
			pt.Cooling AS CoolingID, 
			c.Display AS Cooling, 
			pt.TapChangerSteps, 
			tcs.Display AS ScrapSteps, 
		    pt.OilPreservationID,
			op.Display AS OilPreservation,
			pt.ApplicationID,
			a.Display AS Application, 
			pt.ScrapNmbPositions, 
			pt.DetailTapChanger, 
			pt.DetailBushings, 
			pt.DetailEquipment, 
			pt.DetailLosses, 
			pt.DetailLimits, 
			pt.DetailTank, 
			pt.DetailInsulation, 
			pt.DetailDimensions, 
			pt.DetailEconomy,
			pt.ContractNumber,
			pt.Deleted
	FROM         
			dbo.AmObPowerTrafo AS pt LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS f ON pt.Frequency = f.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS c ON pt.Cooling = c.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS tcs ON pt.TapChangerSteps = tcs.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS a ON pt.ApplicationID = a.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS op ON pt.OilPreservationID = op.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[UserHistoryNotificationsList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[UserHistoryNotificationsList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		n.NotificationID,
		n.EventTime,
		n.UserID,
		n.UserGroupID, 
		CASE WHEN u.UserID IS NULL THEN 'Group: ' + g.Name ELSE 'User: ' + u.UserName END AS Destination, 
		m.[Subject], 
		n.Deleted, 
		n.NotifUserID AS NotifUserID
	FROM 
		dbo.MntNotifUser n LEFT JOIN 
		dbo.UsrUsers u ON n.UserID = u.UserID LEFT JOIN 
		web.UsrGroupsList(@lang) g ON n.UserGroupID = g.GroupID LEFT JOIN 
		dbo.MntMail m ON REPLACE(n.TextMessage, '@@email', '') = CAST(m.MailID AS CHAR(36))
	WHERE 
		n.Deleted is null
)
GO
/****** Object:  UserDefinedFunction [web].[MntDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MntDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		dev.MntDeviceID, 
		dev.DeviceID, 
		dev.Serial, 
		dev.StatusID, 
		st.Display AS [Status], -- IP Refactor -- ENU Excluded
		t.Manufacturer, 
		dev.ManufacturingMonth, 
		dev.ManufacturingYear, 
		dev.PurchasingDate, 
		dev.ComissioningDate, 
		tech.Display AS Technology, 
		dev.DeviceVoltageLevel AS DeviceVoltageLevelID, 
		volt.Display AS DeviceVoltageLevel, 
		dev.Deleted, 
		dev.AssetID, 
		dev.ModelNumber
	FROM  
		dbo.MntDevice AS dev LEFT OUTER JOIN
		dbo.MntAsset AS a ON dev.AssetID = a.AssetId LEFT OUTER JOIN
		web.MntAssetTypeList(@lang) AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		web.MntTechnologyList(@lang) AS tech ON t.MntTechnologyID = tech.MntTechnologyID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS st ON dev.StatusID = st.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS volt ON dev.DeviceVoltageLevel = volt.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[TransformerDataAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[TransformerDataAssetTypeList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		pt.AmTypeTrafoID, 
		pt.NoLoadLosses, 
		pt.LoadLosses, 
		pt.ShortCicuitVoltage, 
		pt.Impedance,
		pt.ZeroSequenceImpedance,
		pt.LWA, 
		pt.LPA, 
		pt.AltitudeASL, 
		pt.MaxEnvironmTemperature, 
		pt.MaxOvertemperatureWinding, 
		pt.MaxOvertemperatureInsulation, 
		pt.Standards, 
		pt.TestStandards, 
		im.Display AS InsulationMedia, 
		ic.Display AS InsulationClass, 
		pt.TankArt AS TankArtID, 
		ta.Display AS TankArt, 
		tm.Display AS TankModel, 
		pt.PurchasingPrice, 
		pt.OfLoadCosts, 
		pt.ShortCircuitCosts, 
		pt.Loading, 
		pt.TotalRunningCosts, 
		pt.Long, 
		pt.Width, 
		pt.High, 
		pt.TotalWeight, 
		pt.InsulationWeight, 
		pt.Deleted, 
		pt.AssetTypeID, 
		pt.InsulationMedia AS InsulationMediaID, 
		pt.InsulationClass AS InsulationClassID, 
		pt.TankModel AS TankModelID,
		pt.DetailBushings,
		pt.DetailEquipment,
		pt.DetailTapChanger,
		pt.DetailLosses,
		pt.DetailLimits,
		pt.DetailDimensions,
		pt.DetailEconomy,
		pt.DetailInsulation,
		pt.DetailTank
	FROM
		dbo.AmTypeTrafo AS pt LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS im ON pt.InsulationMedia = im.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ic ON pt.InsulationClass = ic.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ta ON pt.TankArt = ta.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS tm ON pt.TankModel = tm.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang)AS tcs ON pt.TapChangerSteps = tcs.RefItemID
)

GO
/****** Object:  UserDefinedFunction [web].[SurgerArresterAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[SurgerArresterAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT    
		s.AmObSurgeArresterID, 
		s.AssetID, 
		s.HousingTypeID, 
		ht.Display AS HousingType,
		s.SurgeArresterClassID,
		ct.Display AS Class,
		s.LineDischargeClass, 
		s.StandardIecAnsi, 
		s.COV, 
		s.RatedVoltage,                       
		s.MaxSystemVoltage, 
		s.TOVcapability, 
		s.MaxResidualVoltage, 
		s.NominalDischargeCurrent, 
		s.EnergyCapability, 
		s.ShortCircuitCapability, 
		s.ExternalInsulation,                       
		s.MechanicalStrengthSSL, 
		s.LightningClassifyingCurrent, 
		s.MechanicalStrengthSCL, 
		s.Deleted
	FROM         
		dbo.AmObSurgeArrester AS s LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ht ON s.HousingTypeID = ht.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ct ON s.SurgeArresterClassID = ct.RefItemID
)	

GO
/****** Object:  UserDefinedFunction [web].[AssetTypeWorkingList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[AssetTypeWorkingList](@language SMALLINT)
RETURNS TABLE

AS

RETURN
(
	
	SELECT DISTINCT 
		--TOP (100) PERCENT  -- IP refactor 
		at.AssetTypeID, 
		at.MntGroupTypeID, 
		at.Name, 
		at.Manufacturer, 
		atd.[Description],  -- IP refactor   ENU Excluded
		atm.AssetTypePath, 
		ag.[Description] AS AssetGroupName, -- IP refactor   ENU Excluded
		atd.MntAssetTypeDescriptionID, 
		t.MntTechnologyID, 
		t.Display AS TechnologyName,  -- IP refactor   ENU Excluded
		at.AssignedAssets, 
		at.SafetyTestSupport, 
		atmw.UserID, 
		atmw.TreeViewID AS AssetTypeTreeViewID, 
		atmw.Selected, 
		at.MntAssetTypeDescriptionID AS AssetTypeDescriptionID, 
		atm.AssetTypeIDsPath, 
		atm.ATNodeIDsPath
	FROM  
		web.MntAssetTypeList(@language) AS at INNER JOIN
		web.AssetTypeMap AS atm ON at.AssetTypeID = atm.AssetTypeID LEFT OUTER JOIN
		web.AssetTypeMapWorking AS atmw ON atm.AssetTypeID = atmw.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS ag ON at.MntGroupTypeID = ag.MntGroupTypeID LEFT OUTER JOIN
		web.MntAssetTypeDescriptionList(@language) AS atd ON at.MntAssetTypeDescriptionID = atd.MntAssetTypeDescriptionID LEFT OUTER JOIN
		web.MntTechnologyList(@language) AS t ON at.MntTechnologyID = t.MntTechnologyID
	WHERE 
		(at.Deleted IS NULL)
	--ORDER BY at.NameENU  -- IP refactor

)



GO
/****** Object:  UserDefinedFunction [web].[AssetTypeWorkingCustomerList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[AssetTypeWorkingCustomerList](@language SMALLINT)
RETURNS TABLE

AS

RETURN
(
	
	SELECT DISTINCT
		--TOP (100) PERCENT  -- IP Refactor
		at.AssetTypeID, 
		at.MntGroupTypeID, 
		at.Name,  -- IP Refactor -- ENU Excluded
		at.Manufacturer, 
		atd.[Description],  -- IP Refactor -- ENU Excluded
		atm.AssetTypePath, 
		attn.TreeID AS CustomerTreeID, 
		atmw.Selected, 
		atmw.TreeViewID AS AssetTypeTreeViewID, 
		ag.[Description] AS AssetGroupName,   -- IP Refactor -- ENU Excluded
		at.MntAssetTypeDescriptionID AS AssetTypeDescriptionID, 
		atm.AssetTypeIDsPath, 
		atm.ATNodeIDsPath
	FROM  
		web.MntAssetTypeList(@language) AS at INNER JOIN
		dbo.MntATNode AS attn ON at.AssetTypeID = attn.AssetTypeID INNER JOIN		
		web.AssetTypeMap AS atm ON at.AssetTypeID = atm.AssetTypeID INNER JOIN
		web.AssetTypeMapWorking AS atmw ON at.AssetTypeID = atmw.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS ag ON at.MntGroupTypeID = ag.MntGroupTypeID LEFT OUTER JOIN
		dbo.MntAssetTypeDescription AS atd ON at.MntAssetTypeDescriptionID = atd.MntAssetTypeDescriptionID
	WHERE 
		(at.Deleted IS NULL) AND (attn.Deleted IS NULL)
	--ORDER BY at.NameENU -- IP Refactor

	)
GO
/****** Object:  View [web].[NewGUID]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [web].[NewGUID]
AS

 SELECT  TOP 1 NEWID() AS NewGuid
 FROM 
	dbo.MntAsset
GO
/****** Object:  UserDefinedFunction [web].[AssetNeedWorkingList_3]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--USE [IpsEnergy192]
--GO
--/****** Object:  UserDefinedFunction [web].[AssetNeedList]    Script Date: 2/19/2019 12:59:00 PM ******/
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO

CREATE FUNCTION [web].[AssetNeedWorkingList_3](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
--select * from web.AssetWorking_Search
	SELECT
		a.AssetId,
		a.FolderId,
		o.Display AS Owner,
		fm.LocationPath AS Location,
		a.Name,
		t.Name AS AssetTypeName,
		dv.Serial as SerialNumber,
		t.Manufacturer,
		g.[Description] AS AssetGroupName,
		d.[Description], 
		a.InternalRefNumber,
		a.SapEQUNR,
		t.MntGroupTypeID as AssetGroupID,	
		n.NeedID, n.NeedType, n.NeedDescription, n.ProjectID,
		p.PolicyID, p.PolicyName, p.PolicyDescription,
		1 AS IsAsset
	FROM
	  (
			SELECT 
				assetid,
				folderid,
				assettypeid,
				creationorigin,
				deleted,
				Name,
				InternalRefNumber,
				sapEqunr,
				OwnerID
			FROM
				dbo.MntAsset 
		) a INNER JOIN
		(SELECT folderId, folderpath, LocationPathENU as LocationPath FROM dbo.MntFolderPath) fm ON a.FolderID = fm.FolderID LEFT JOIN
		--(SELECT NeedID, PolicyID, AssetID, ProjectID, NeedType, NeedDescription FROM web.AipNeed) n ON a.AssetID = n.AssetID LEFT JOIN
		--(SELECT PolicyID, PolicyName, PolicyDescription FROM web.AipPolicy) p ON n.PolicyID = p.PolicyID INNER JOIN

		(SELECT PolicyID, AssetID FROM web.AipPolicyAssetLink) l ON a.AssetID = l.AssetID LEFT JOIN
		(SELECT PolicyID, PolicyName, PolicyDescription FROM web.AipPolicy) p ON l.PolicyID = p.PolicyID left JOIN 
		(SELECT AssetID, NeedID,  PolicyID, ProjectID, NeedType, NeedDescription FROM web.AipNeed) n ON a.AssetID = n.AssetID and p.PolicyID = n.PolicyID LEFT JOIN
		(SELECT MntGroupTypeID, MntAssetTypeDescriptionID, AssetTypeID,Name,Manufacturer,MntTechnologyID FROM web.MntAssetTypeList(@language) ) t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		(SELECT MntGroupTypeID,[description] FROM web.MntGroupTypeList(@language)) g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		(SELECT [description],MntAssetTypeDescriptionID FROM web.MntAssetTypeDescriptionList(@language))  d ON t.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID LEFT OUTER JOIN
		(SELECT assetid,serial FROM	dbo.MntDevice WHERE Deleted IS NULL) dv ON a.AssetId = dv.AssetID LEFT OUTER JOIN
		(SELECT folderid,deleted,LocationTypeID, StationID, FeederID FROM dbo.MntFolder) f ON f.FolderId = fm.FolderID LEFT OUTER JOIN
		(SELECT refitemid,display FROM web.MntRefItemList(@language))  o ON a.OwnerID = o.RefItemID  

	WHERE	    
		(a.Deleted IS NULL) AND (f.Deleted IS NULL)

UNION 

		SELECT
		NULL AS AssetId,
		f.FolderId,
		'' AS Owner,
		fm.LocationPath AS Location,
		f.Name,
		'' AS AssetTypeName,
		'' AS SerialNumber,
		'' AS Manufacturer,
		'' AS AssetGroupName,
		'' AS [Description], 
		'' AS InternalRefNumber,
		'' AS SapEQUNR,
		(SELECT NewGUID FROM web.NewGUID) AS AssetGroupID,
		n.NeedID, n.NeedType, n.NeedDescription, n.ProjectID,
		p.PolicyID, p.PolicyName, p.PolicyDescription,
		0 AS IsAsset
	FROM  
		dbo.MntFolder AS f INNER JOIN
		web.MntFolderPathList(@language) AS fm ON f.FolderID = fm.FolderID LEFT JOIN
		(SELECT  NeedID, PolicyID, FolderID, ProjectID, NeedType, NeedDescription FROM web.AipNeed) n ON f.FolderId = n.FolderID LEFT JOIN
		(SELECT  PolicyID, PolicyName, PolicyDescription FROM web.AipPolicy) p ON n.PolicyID = p.PolicyID 
	WHERE
		(f.Deleted IS NULL)
)
	
GO
/****** Object:  UserDefinedFunction [web].[WorkOrderList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[WorkOrderList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		a.MntWorkOrderId,
		f.LocationPath,
		a.ProcStatus,
		t.[Description] AS [Status],
		a.WorkOrderNr,
		a.CreateDate,
		a.TerminateDate,
		a.OpenDate,
		a.PlanDate,
		a.DeadlineDate,
		a.ExecutedDate,
		a.ConfirmedDate,
		a.ConfirmedBy,
		a.Responsibility,
		CASE WHEN PATINDEX ('%@@%', ISNULL(ISNULL(u.UserName, g.Name), a.Responsibility)) > 0 THEN '' ELSE ISNULL(ISNULL(u.UserName, g.Name), a.Responsibility) END AS ResponsibilityUserName,
		a.Comment,
		a.TimeTag,
		a.WorkCenterID,
		a.FolderID,
		a.AssetID,
		s.Name AS AssetName,
		s.InternalRefNumber,
		a.ApprovedBy,
		a.PermissionNr,
		a.WorkAreaID,
		a.WorkOrderTypeID,
		a.WorkTypeID,
		a.ParentWorkOrderID,
		fp.LocationPath + par.WorkOrderNr AS ParentWorkOrderNr,
		a.StartNoEarlierThan,
		a.FinishNoLaterThan,
		a.Description,
		a.IpsUserNameCreated,
		m.Memo,
		at.MntGroupTypeID,
		CAST(CASE WHEN wom.ObjectId IS NULL THEN 0 ELSE 1 END AS BIT) AS HasMemoTaskValues,
		a.LoginUpdated,
		a.IpsUserNameUpdated
	FROM  
		dbo.MntWorkOrder a LEFT  JOIN
		dbo.MntAsset s ON a.AssetId = s.AssetId LEFT JOIN
		dbo.MntWorkOrder par ON a.ParentWorkOrderID = par.MntWorkOrderId LEFT JOIN
		web.MntFolderPathList(@language) f ON ISNULL(a.FolderID,s.FolderID) = f.FolderId LEFT JOIN
		web.MntFolderPathList(@language) fp ON par.FolderID = fp.FolderId LEFT JOIN
		web.MntAssetTypeList(@language) AS at ON s.AssetTypeId = at.AssetTypeID LEFT JOIN
		web.MntTextList(@language) t ON a.ProcStatus = t.ItemIdx AND t.ObjectName = 'WorkOrderStatus' LEFT JOIN
		dbo.UsrUsers u ON REPLACE(a.Responsibility, '@@', '') = CAST(u.UserID AS VARCHAR(36)) LEFT JOIN
		web.UsrGroupsList(@language) g ON REPLACE(a.Responsibility, '@@', '') = CAST(g.GroupID AS CHAR(36)) LEFT JOIN
		dbo.MntMemo m ON a.MntWorkOrderId = m.MemoID OUTER APPLY 
		(SELECT TOP 1 ObjectId FROM web.WorkOrderMemoTaskValue WHERE ObjectId = a.MntWorkOrderId) wom
	WHERE 
		(a.Deleted IS NULL) AND (f.Deleted IS NULL)

)
GO
/****** Object:  UserDefinedFunction [web].[MntATNodeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[MntATNodeList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[MntATNodeID],
		[ParentATNodeID],
		[AssetTypeID],
		[TreeID],
		CASE WHEN @language = 0 THEN COALESCE(DescriptionENU, [DescriptionA], [DescriptionB]) 
		     WHEN @language = 1 THEN COALESCE(DescriptionA, [DescriptionENU], [DescriptionB]) 
			 WHEN @language = 2 THEN COALESCE(DescriptionB, [DescriptionENU], [DescriptionA]) END AS [Description],
		[LastUpdate],
		[UserName],
		[MachineName],
		[DateCreated],
		[LoginCreated],
		[MachineCreated],
		[IpsUserNameCreated],
		[IpsUserNameUpdated],
		[WorkAreaID],
		[Deleted]
	FROM 
		[dbo].[MntATNode]

)

GO
/****** Object:  UserDefinedFunction [web].[AssetTypeExplorerList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[AssetTypeExplorerList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		at.AssetTypeID,
		atn.MntATNodeID,
		at.MntGroupTypeID,
		'00000000-0000-0000-0000-000000000000' as TreeViewID, 
		atn.TreeID,
		'00000000-0000-0000-0000-000000000000' as UserID,
		at.Name,
		at.Manufacturer,
		at.AssetGroupName,
		at.Description,
		'0' as Selected,
		at.AssetTypePath,
		at.MntAssetTypeDescriptionID,
		at.AssetTypeIDsPath,
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment,
		at.HasAssetTypeAttachment
	FROM  
		--web.ATNodeWorking AS atnw LEFT OUTER JOIN
		web.ATNodeMap AS atnm LEFT OUTER JOIN
		web.MntATNodeList(@language) AS atn ON atnm.AtNodeID = atn.MntATNodeID LEFT OUTER JOIN
		web.AssetTypeList(@language) AS at ON atn.AssetTypeID = at.AssetTypeID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON atn.MntATNodeID = att.RowID 
	--WHERE
		--(atn.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[AssignedAssetList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[AssignedAssetList](@language SMALLINT) 
RETURNS TABLE
AS

RETURN
(

--SinBog 02.11.2015
--Method is obsolete and need to be deleted

	SELECT
		a.AssignedToID, 
		a.ParentAssignedID, 
		a.MntAssignedID, 
		a.AssignedToName, 
		a.TypeID,
		a.TypeName, 
		ag.[Description] AS AssignedGroupName, 
		at.[Name] AS AssignedAssetTypeName, 
		a.[Description] AS AssignedDescription, -- IP Refactored -- ENU Excluded
		a.Deleted
	FROM
		web.MntAssignedList(@language) AS a LEFT OUTER JOIN
		web.MntAssetTypeList(@language) AS at ON a.TypeID = at.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS ag ON a.TypeID = ag.MntGroupTypeID
)

GO
/****** Object:  UserDefinedFunction [web].[PowerCableAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[PowerCableAssetTypeList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
			ct.Display AS ConductorType, 
			pc.ConductorCrossSection, 
			pc.NmbConductor, 
			it.Display AS InsulationType, 
			ept.Display AS ElectricProtectionType, 
			at.Display AS ArmourType, 
			est.Display AS ExternalSheathType, 
			pc.CableCrossSection, 
			pc.CableCrossDiameter, 
			pc.[Weight], 
			pc.ElasticityModule, 
			pc.MinimalTensileStrength, 
			pc.BendingRadius, 
			pc.Vnom, 
			pc.Inom AS RatedCurrent, 
			pc.IshortCircuitRated_1s, 
			pc.Vmax, 
			pc.Smax, 
			pc.MaxPermissibleTemperature, 
			pc.TangensDelta, 
			pc.ResistenceDC, 
			pc.Resistence, 
			pc.RelativePermittivity, 
			pc.Inductance, 
			pc.Capacitance, 
			pc.R, 
			pc.X, 
			pc.B, 
			pc.R0, 
			pc.X0, 
			pc.B0, 
			pc.AssetTypeID, 
			pc.Deleted, 
			pc.AmTypePowerCableID, 
			pc.ConductorMaterialID, 
			pc.InsulationTypeID, 
			pc.ElectricProtectionTypeID, 
			pc.ArmourTypeID, 
			pc.ExternalSheathTypeID
	FROM  
			dbo.AmTypePowerCable AS pc LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS ct ON pc.ConductorMaterialID = ct.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS it ON pc.InsulationTypeID = it.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS ept ON pc.ElectricProtectionTypeID = ept.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS at ON pc.ArmourTypeID = at.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS est ON pc.ExternalSheathTypeID = est.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[ConfigurationItemList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ConfigurationItemList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		c.ConfigItemID,
		c.AssetID,
		c.Sealed,
		c.Active,
		c.FamilyID,
		f.Display AS Family,
		c.Version,
		c.DateCreated,
		c.TypeID,
		t.Display AS Type,
		c.StatusID,
		s.Display AS Status,
		c.CIRIID,
		c.CIRI,
		c.DateVerified,
		Coalesce(v.UserName, c.VerifiedBy) AS VerifiedBy,
		c.VerifiedBy AS VerifiedByID,
		c.DateValidUntil,
		c.DateInService,
		Coalesce(ci.UserName, c.InServiceBy) AS InServiceBy,
		c.InServiceBy AS InServiceByID,
		c.DateOutService,
		Coalesce(co.UserName, c.OutServiceBy) AS OutServiceBy,
		c.OutServiceBy AS OutServiceByID,
		c.DateIssued,
		Coalesce(i.UserName, c.IssuedBy) AS IssuedBy,
		c.IssuedBy AS IssuedByID,
		c.IpsLogicalModelID,
		c.LogicalModel,
		Coalesce(r.UserName, c.Responsibility) AS Responsibility,
		c.Responsibility AS ResponsibilityID,
		c.Description,
		c.Comment,
		c.CreatedIpsUserName,
		c.ParentConfigItemID,
		pc.DateCreated AS ParentConfingurationDate,
		pc.Version AS ParentConfingurationVersion,
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment, 
		c.Deleted
	FROM      
		dbo.AmConfigItem AS c LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS f ON c.FamilyID = f.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS t ON c.TypeID = t.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS s ON c.StatusID = s.RefItemID LEFT OUTER JOIN
		dbo.AmConfigItem AS pc ON c.ParentConfigItemID = pc.ConfigItemID LEFT OUTER JOIN
		dbo.UsrUsers r ON REPLACE(c.Responsibility, '@@', '') = CAST(r.UserID AS CHAR(36)) LEFT OUTER JOIN
		dbo.UsrUsers v ON REPLACE(c.VerifiedBy, '@@', '') = CAST(v.UserID AS CHAR(36)) LEFT OUTER JOIN
		dbo.UsrUsers ci ON REPLACE(c.InServiceBy, '@@', '') = CAST(ci.UserID AS CHAR(36)) LEFT OUTER JOIN
		dbo.UsrUsers co ON REPLACE(c.OutServiceBy, '@@', '') = CAST(co.UserID AS CHAR(36)) LEFT OUTER JOIN
		dbo.UsrUsers i ON REPLACE(c.IssuedBy, '@@', '') = CAST(i.UserID AS CHAR(36)) LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON c.ConfigItemID = att.RowID
	WHERE   
		(c.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[PowerCableAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[PowerCableAssetDeviceList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT   
			pc.LineSectionID, 
			pc.AssetID, 
			pc.ObjectFromID, 
			pc.ObjectFromTable, 
			pc.ObjectToID, 
			pc.ObjectToTable, 
			pc.ManufacturingYear, 
			pc.ManufacturingMonth, 
			pc.PurchasingDate, 
			pc.ComissioningDate, 
			pc.ConductorMaterialID, 
			ct.Display AS ConductorType, 
			pc.ConductorCrossSection, 
			pc.NmbConductor, 
			pc.InsulationTypeID, 
			it.Display AS InsulationType, 
			pc.ElectricProtectionTypeID, 
			ept.Display AS ElectricProtectionType, 
			pc.ArmourTypeID, 
			at.Display AS ArmourType, 
			pc.ExternalSheathTypeID, 
			est.Display AS ExternalSheathType, 
			pc.Lenght, 
			pc.CableCrossSection, 
			pc.CableCrossDiameter, 
			pc.[Weight], 
			pc.ElasticityModule, 
			pc.MinimalTensileStrength, 
			pc.BendingRadius, 
			pc.Vnom, 
			pc.Inom, 
			pc.IshortCircuitRated_1s, 
			pc.Vmax, 
			pc.Smax, 
			pc.MaxPermissibleTemperature, 
			pc.TangensDelta, 
			pc.ResistenceDC, 
			pc.Resistence, 
			pc.RelativePermittivity, 
			pc.Inductance, 
			pc.Capacitance, 
			pc.R, 
			pc.X, 
			pc.B,
			pc.R0,
			pc.X0, 
			pc.B0, 
			pc.Deleted
	FROM    
			dbo.AmObPowerCable AS pc LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS ct ON pc.ConductorMaterialID = ct.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS it ON pc.InsulationTypeID = it.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS ept ON pc.ElectricProtectionTypeID = ept.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS at ON pc.ArmourTypeID = at.RefItemID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS est ON pc.ExternalSheathTypeID = est.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[CTCoreObjectOrdinalNumberAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[CTCoreObjectOrdinalNumberAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS  

RETURN
(
	SELECT
		ctco.CoreID, 
		ctco.AssetID, 
		ctco.Number, 
		ctco.Terminal, 
		ctco.PrimaryConnRatioID, 
		pcr.Display AS PrimaryConnectionRatio, 
		ctco.PresentConnRatio, 
		ctco.RatedIprimBase, 
		ctco.RatedIprim, 
		ctco.RatedIsec, 
		ctco.Burden, 
		ctco.Ext, 
		ctco.CorePurposeID, 
		cp.Display AS CorePurpose, 
		ctco.Class, 
		ctco.S, 
		ctco.FS,
		ctco.EarthedID, 
		e.Display AS Earthed, 
		ctco.UsageClassificationID, 
		uc.Display AS UsageClassification, 
		ctco.Comment, 
		ctco.Deleted
	FROM 
		dbo.AmCore AS ctco LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pcr ON ctco.PrimaryConnRatioID = pcr.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS cp ON ctco.CorePurposeID = cp.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS e ON ctco.EarthedID = e.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS uc ON ctco.UsageClassificationID = uc.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[PlansList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[PlansList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT  
		p.MntHPlanId AS PlanID,
		p.PlanFrom,
		p.PlanTo,
		pt.Display AS PlanType,
		p.[Description],
		u.UserName,
		p.Comment,
		ct.[Description] AS Category,
		es.[Description] AS Status,
		p.CreationDate,
		p.PlanTypeID,
		p.CategoryIdx,
		p.WorkCenterID

	FROM      
		dbo.MntHPlan AS p LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pt ON p.PlanTypeID = pt.RefItemID LEFT OUTER JOIN
		dbo.UsrUsers u ON REPLACE(p.Author, '@@', '') = CAST(u.UserID AS CHAR(36)) LEFT OUTER JOIN
		web.MntTextList(@lang) ct ON p.CategoryIdx = ct.ItemIdx AND ct.ObjectName = 'HPlanType' LEFT JOIN
		web.MntTextList(@lang) es ON p.Status = es.ItemIdx AND es.ObjectName = 'HPlanStatus' LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS wc ON p.WorkCenterID = wc.RefItemID
	WHERE   
		(p.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[MntTemplActionList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntTemplActionList] (@language SMALLINT)
RETURNS TABLE
AS

--UPDATE on 2023-06-19 -  Added new fields from table MntTemplAction (CycleTolerance, UsedForPlanning, WorkType, WorkClass, WorkPriority)

RETURN
(
	SELECT 
		[MntTemplActionId],
		[Created],
		[AssetTypeId],
		[FromDate],
		[Cycle],
		[Tolerance],
		[Type],
		[Class],
		[Priority],
		[Deleted],
		CASE WHEN @language = 0 THEN COALESCE(NameENU, NameA, NameB) 
			WHEN @language = 1 THEN COALESCE(NameA, NameENU, NameB) 
			WHEN @language = 2 THEN COALESCE(NameB, NameENU, NameA) END AS [Name],
		CASE WHEN @language = 0 THEN COALESCE(CommentENU, CommentA, CommentB) 
			WHEN @language = 1 THEN COALESCE(CommentA, CommentENU, CommentB) 
			WHEN @language = 2 THEN COALESCE(CommentB, CommentENU, CommentA) END AS [Comment],
		[MntATNodeID],
		[LocationTypeID],
		[MntATTreeID],
		[ShortName],
		[OrderingTag],
		[OrderingEntry],
		[WorkCenterID],
		[PredTemplActionID],
		[PredAssetGroupID],
		[IsDisabled],
		[LoginCreated],
		[MachineCreated],
		[IpsUserNameCreated],
		[DateLastUpdate],
		[LoginUpdated],
		[MachineUpdated],
		[IpsUserNameUpdated],
		[UserDefined],
		[CreateCondition],
		[ExecutionExclusive],
		[ShutdownRequired],
		[StatusFormula],
		[AssessmentFormula],
		[CycleFormula],
		[ExecutionAllowedFormula],
		[IncludeAssetTypeResources],
		[TemplateVersion],
		[DateValidUntil],
		[WorkAreaID],
		[ExceptionalCycle],
		[ExceptionalCycleUnit],
		[ActiveWfTypeID],
		[CycleToleranceBefore],
		[CycleToleranceBeforeUnit],
		[CycleToleranceAfter],
		[CycleToleranceAfterUnit],
		[UsedForPlanning],
		[WorkType],
		[WorkClass],
		[WorkPriority]
	FROM      
		[dbo].[MntTemplAction] t
	WHERE   
		(t.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[PlannedActionsList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[PlannedActionsList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		pa.MntHPlanActionId AS PlanActionID,
		pa.MntHPlanId AS PlanID,
		pa.MntTemplActionId AS TemplActionID,
		ac.MntActionID AS ActionID,
		a.AssetId,
		a.FolderId,
		a.AssetTypeId,
		pa.PlanDate,
		ai.Description AS [Status],
		ta.Name AS ActionName,
		es.[Description] AS ActionStatus,
		a.OwnerID,
		a.[Owner],
		f.LocationPath AS Location,
		a.Name AS AssetName,
		a.InternalRefNumber,
		at.Name AS AssetTypeName,
		at.Manufacturer,
		g.[Description] AS AssetGroupName,
		o.[Description] AS Origin,
		pr.[Description] AS Priority,
		pa.TimeTag,
		wci.Display AS WorkCenter,
		ta.WorkCenterID,
		atm.AssetTypeIDsPath,
		at.MntGroupTypeID AS AssetGroupID
	FROM      
		dbo.MntHPlanAction AS pa INNER JOIN
		dbo.MntAsset AS a ON pa.AssetId = a.AssetId LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS f ON a.FolderId = f.FolderId LEFT OUTER JOIN
		web.MntAssetTypeList(@lang) AS at ON a.AssetTypeId = at.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@lang) AS g ON at.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		dbo.MntAction AS ac ON ac.MntActionId = pa.MntActionId LEFT OUTER JOIN
		web.MntTemplActionList(@lang) AS ta ON ta.MntTemplActionId = pa.MntTemplActionId LEFT OUTER JOIN
		web.MntTextList(@lang) es ON ac.[Status] = es.ItemIdx AND es.ObjectName = 'ActionStatus' LEFT OUTER JOIN
		web.MntTextList(@lang) ai ON pa.[Status] = ai.ItemIdx AND ai.ObjectName = 'PlanActionStatus' LEFT OUTER JOIN
		web.MntTextList(@lang) o ON pa.Origin = o.ItemIdx AND o.ObjectName = 'PlanActionOrigin' LEFT OUTER JOIN
		web.MntRefItemList(@lang) wci ON ta.WorkCenterID = wci.RefItemID LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = a.AssetTypeID LEFT OUTER JOIN
		web.MntTextList(@lang) pr ON pa.[Priority] = pr.ItemIdx AND pr.ObjectName = 'ActionTemplPriority'
	WHERE   
		(pa.Deleted IS NULL)
)

GO
/****** Object:  UserDefinedFunction [web].[AssetNeedList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




CREATE FUNCTION [web].[AssetNeedList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		a.AssetId,
		a.FolderId, 
		o.Display AS Owner,
		fm.LocationPath AS FolderPath,
		a.Name, 
		t.Name AS AssetTypeName,
		dv.Serial,
		t.Manufacturer,
		g.[Description] AS AssetGroupName, 
		d.[Description],
		a.InternalRefNumber,
		a.SapEQUNR,
		a.CreationOrigin,
		a.Barcode, 
		a.Comment,
		t.MntGroupTypeID,
		g.GroupType,
		a.BookkeepingNumber, 
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment, 
		atm.HasAssetTypeAttachment,
		CAST(CASE WHEN attGroup.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAssetGroupAttachment, 
		a.AssetTypeId,
		f.LocationTypeID, 
		t.MntAssetTypeDescriptionID,
		t.MntTechnologyID,
		fm.FolderPath AS FolderIDsPath,
		a.CreationDate, 
		a.GPS_Latitude, 
		a.GPS_Longitude, 
		a.ParentAssetId,
		atm.AssetTypeIDsPath, 
		co.[Description] AS CreationOriginText, 
		a.ExcludedFromSAP,
		a.LastUpdate, 
		a.DiscardDate,
		a.OwnerID
		,n.NeedID, n.NeedType, n.NeedDescription
		, l.PolicyID, p.PolicyName, p.PolicyDescription
	FROM
		dbo.MntAsset AS a INNER JOIN
		web.MntFolderPathList(@language) AS fm ON a.FolderId = fm.FolderID INNER JOIN
		web.MntAssetTypeList(@language) AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntAssetTypeDescriptionList(@language) AS d ON t.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID LEFT OUTER JOIN
		dbo.MntDevice AS dv ON a.AssetId = dv.AssetID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON a.AssetId = att.RowID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS attGroup ON t.MntGroupTypeID = attGroup.RowID LEFT OUTER JOIN
		dbo.MntFolder AS f ON f.FolderId = fm.FolderID LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = t.AssetTypeID LEFT OUTER JOIN
		web.MntTextList(@language) AS co ON a.CreationOrigin = co.ItemIdx AND co.ObjectName = 'CreationOrigin' LEFT OUTER JOIN
		web.MntRefItemList(@language) AS o ON a.OwnerID = o.RefItemID LEFT JOIN 
		(SELECT PolicyID, AssetID FROM web.AipPolicyAssetLink) l ON a.AssetID = l.AssetID LEFT JOIN
		(SELECT PolicyID, PolicyName, PolicyDescription FROM web.AipPolicy) p ON l.PolicyID = p.PolicyID left JOIN 
		(SELECT AssetID, NeedID,  PolicyID, NeedType, NeedDescription FROM web.AipNeed) n ON a.AssetID = n.AssetID and p.PolicyID = n.PolicyID
	WHERE     
		(a.Deleted IS NULL) AND (f.Deleted IS NULL) AND (dv.Deleted IS NULL)
)




GO
/****** Object:  UserDefinedFunction [web].[RelayParameterListTempList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelayParameterListTempList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT  
  		p.RelayParamSetID, 
		p.RelParModelID, 
		b.RelParBlockID, 
		p.AssetID, 
		v.OrgName, -- ENU excluded
		m.ParamName, -- ENU excluded
		m.ParamDesc, -- ENU excluded
		m.Unit, -- ENU excluded
		p.Comment, 
		p.LoginName, 
		p.SheetFlag, 
		m.HelperFlag, 
		m.RequiredFlag, 
		m.XRioFlag, 
		m.MappingTag, 
		m.CapeTag, 
		m.[Address], 
		m.XRioID, 
		p.IpsUserName, 
		p.DateLastUpdate,
		p.RelayParamID, 

		CASE 
			WHEN m.DataType = 'Enum' THEN pt.[Text]
			WHEN SQL_VARIANT_PROPERTY(p.Actual, 'BaseType') IN ('float', 'decimal') THEN NULL 
			ELSE CAST(p.Actual AS nvarchar(200)) END AS ValueColumn, 
				
		CASE WHEN SQL_VARIANT_PROPERTY(p.Actual, 'BaseType') IN ('float', 'decimal') THEN CAST(p.Actual AS float) ELSE NULL END AS ValueColumnDecimal, 

		p.Deleted, 
		CAST(0 AS bit) AS IsFromTemporaryTable, 
		t.RelayParamID AS RelayParamTempID, 
		p.VisibleFlag, 
		CASE WHEN p.Actual IS NULL THEN CAST(1 AS bit) ELSE CAST(0 AS bit) END AS IsValueNULL, 
		m.ParamPath, 
		m.DataType, 
		m.RelParEnumID, 
		dbo.uf_BlockPath(b.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS BlockPath, 
		0 AS RowType
	FROM         
		dbo.RelayParam p LEFT OUTER JOIN
		web.RelParValOrgList(@lang) v ON p.RelParValOrgID = v.RelParValOrgID LEFT OUTER JOIN
		web.RelParModelList(@lang) m ON p.RelParModelID = m.RelParModelID LEFT OUTER JOIN
		dbo.RelParBlock b ON m.RelParBlockID = b.RelParBlockID LEFT JOIN
		web.RelayParamTemp t ON p.RelayParamID = t.RelayParamID AND t.RowType = 0  LEFT OUTER JOIN
		web.RelParEnumItemList(0) pt ON p.Actual = pt.RelparEnumItemID AND m.DataType = 'Enum'
	WHERE 
		p.Deleted IS NULL AND m.Deleted IS NULL

	UNION

	SELECT      
		t.RelayParamSetID, 
		t.RelParModelID, 
		b.RelParBlockID, 
		t.AssetID, 
		v.OrgName, -- ENU excluded
		m.ParamName, -- ENU excluded
		m.ParamDesc, -- ENU excluded
		m.Unit, -- ENU excluded
		t.Comment, 
		t.LoginName, 
		t.SheetFlag, 
		m.HelperFlag, 
		m.RequiredFlag, 
		m.XRioFlag, 
		m.MappingTag, 
		m.CapeTag, 
		m.[Address], 
		m.XRioID, 
		t.IpsUserName, 
		NULL AS DateLastUpdate, 
		t.RelayParamID,

		CAST(CASE
			WHEN m.DataType = 'Enum' THEN pt.[Text]
			WHEN SQL_VARIANT_PROPERTY(t.Actual, 'BaseType') IN ('float', 'decimal') THEN NULL 
			ELSE t.Actual END AS NVARCHAR(200)) AS ValueColumn, 
			
		CASE WHEN SQL_VARIANT_PROPERTY(t.Actual, 'BaseType') IN ('float', 'decimal') THEN CAST(t.Actual AS float) ELSE NULL END AS ValueColumnDecimal, 

		NULL AS Deleted, 
		CAST(1 AS bit) AS IsFromTemporaryTable, 
		NULL AS RelayParamTempID, 
		t.VisibleFlag, 
		CASE WHEN t.Actual IS NULL THEN CAST(1 AS bit) ELSE CAST(0 AS bit) END AS IsValueNULL, 
		m.ParamPath, 
		m.DataType, 
		m.RelParEnumID, 
		dbo.uf_BlockPath(b.RelParBlockID, N'', (CASE @lang WHEN 0 THEN 'ENU' WHEN 1 THEN 'A' WHEN 2 THEN 'B' END), 0) AS BlockPath, 
		t.RowType AS RowType
	FROM  
        web.RelParModelList(0) AS m JOIN 
		web.RelayParamTemp AS t ON t.RelParModelID = m.RelParModelID JOIN 
		dbo.RelParBlock AS b ON m.RelParBlockID = b.RelParBlockID LEFT OUTER JOIN
		web.RelParValOrgList(0) AS v ON t.RelParValOrgID = v.RelParValOrgID LEFT OUTER JOIN
		web.RelParEnumItemList(0) AS pt ON pt.RelParEnumID = m.RelParEnumID and t.Actual = pt.RelparEnumItemID AND m.DataType = 'Enum'  
	WHERE   
		m.Deleted IS NULL
		AND b.Deleted IS NULL
		AND pt.Deleted IS NULL

)
GO
/****** Object:  UserDefinedFunction [web].[CTCoreObjectsListAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[CTCoreObjectsListAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT     
		ctco.CoreID, 
		ctco.AssetID, 
		ctco.Number, 
		ctco.Terminal,
		ctco.PhysicalCoreID,
		pc.Display AS PhysicalCore,
		ctco.PrimaryStep,
		ctco.AlternativeConnection,
		ctco.PresentConnRatio,
		ctco.RatedIprimBase, 
		ctco.RatedIprim, 
		ctco.RatedIsec, 
		ctco.Burden, 
		ctco.ActualBurden,
		ctco.Ext, 
		ctco.CorePurposeID, 
		cp.Display AS CorePurpose, 
		ctco.Class, 
		ctco.S, 
		ctco.FS,
		ctco.Ts,
		ctco.EarthedID, 
		e.Display AS Earthed,
		ctco.UsageClassificationID, 
		uc.Display AS UsageClassification, 
		ctco.Comment, 
		ctco.PrimaryConnRatioID, 
		pcr.Display AS PrimaryConnectionRatio, 
		ctco.Deleted
	FROM
		dbo.AmCore AS ctco LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pcr ON ctco.PrimaryConnRatioID = pcr.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS cp ON ctco.CorePurposeID = cp.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS e ON ctco.EarthedID = e.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS uc ON ctco.UsageClassificationID = uc.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pc ON ctco.PhysicalCoreID = pc.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[CTCoreObjectsListAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[CTCoreObjectsListAssetTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		ctco.CoreTypeID, 
		ctco.AssetTypeID,

		ctco.Number, 
		ctco.Terminal,
		ctco.PhysicalCoreID,
		pc.Display AS PhysicalCore,
		ctco.PrimaryStep,
		ctco.AlternativeConnection,
		ctco.PresentConnRatio,
		ctco.RatedIprimBase, 
		ctco.RatedIprim, 
		ctco.RatedIsec, 
		ctco.Burden, 
		ctco.ActualBurden,
		ctco.Ext, 
		ctco.CorePurposeID, 
		cp.Display AS CorePurpose, 
		ctco.Class, 
		ctco.S, 
		ctco.FS,
		ctco.Ts,
		ctco.EarthedID, 
		e.Display AS Earthed,
		ctco.UsageClassificationID, 
		uc.Display AS UsageClassification, 
		ctco.Comment, 
		ctco.PrimaryConnRatioID, 
		pcr.Display AS PrimaryConnectionRatio, 
		ctco.Deleted

		
	FROM
		dbo.AmTypeCtCore AS ctco LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pcr ON ctco.PrimaryConnRatioID = pcr.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS cp ON ctco.CorePurposeID = cp.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS e ON ctco.EarthedID = e.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS uc ON ctco.UsageClassificationID = uc.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pc ON ctco.PhysicalCoreID = pc.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[NotificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[NotificationList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 n.[NotificationID],
		 n.[Type],
		 n.[Description],
		 n.[Status],
		 n.[SourceEventType],
		 n.[SourceEventID],
		 n.[SourceObjectType],
		 n.[SourceObjectID],
		 n.[Responsibility],
		 n.[CreatedBy],
		 n.[DateCreated],
		 n.[DateProcessed],
		 n.[Deleted],
		 n.[Comment],
		 n.[ResponseDefType],
		 n.[ResponseDefID],
		 n.[TypeID],
		 n.[Importance],
		 n.[DateResolved],
		 n.[DateClosed],
		 n.[Class],
		 n.[WorkCenterID],
	  
		tt.[Description] AS TypeDescription, 
		it.Display AS TypeIDDescription, 
		ts.[Description] AS StatusDescription, 
		ti.[Description] AS ImportanceDescription, 

		CASE WHEN PATINDEX ('%@@%', ISNULL(ISNULL(ur.UserName, g.Name), n.Responsibility)) > 0 THEN '' ELSE ISNULL(ISNULL(ur.UserName, g.Name), n.Responsibility) END AS ResponsibilityUserName,
		CASE WHEN PATINDEX ('%@@%', ISNULL(uc.UserName, n.CreatedBy)) > 0 THEN '' ELSE ISNULL(uc.UserName, n.CreatedBy) END AS CreatedByUserName,

		te.[Description] AS SourceEventTypeDescription,
		tot.[Description] AS ObjectType,

		ISNULL(at.Name,f.Name) AS ObjectName,

		nUser.NotifUser,
		nGroup.NotifGroup,
		
		iw.Display AS WorkCenterIDDescription,

		CASE WHEN SourceEventType = 0 THEN t.TemplTaskName WHEN SourceEventType = 1 THEN a.Name WHEN SourceEventType = 3 THEN w.WorkOrderNr END AS EventName,
		CAST((CASE WHEN (EXISTS (SELECT * FROM MntAttachment WHERE RowID = n.NotificationID)) THEN 1 ELSE 0 END) AS BIT) AS HasAttachment,
		
		mail.body AS MailBody,

		(SELECT
			( SELECT WorkOrderNr FROM MntWorkOrder WHERE Deleted IS NULL AND MntWorkOrderId = MntAction.MntWorkOrderId )
		 FROM 
			MntAction 
		 WHERE 
			Deleted IS NULL AND MntActionID = n.SourceEventID
		 UNION
		 SELECT 
			( SELECT WorkOrderNr FROM MntWorkOrder WHERE Deleted IS NULL AND MntWorkOrderId = MntAction.MntWorkOrderId )
		 FROM 
			MntTask INNER JOIN 
			MntAction ON MntAction.MntActionID = MntTask.MntActionID
		 WHERE 
			MntTask.Deleted IS NULL AND MntTask.MntTaskID = n.SourceEventID
		) as WorkOrderNr,
		ISNULL(at.FolderId,f.FolderId) AS LocationID,
		ca.AlertClassIndex,
		ca.AlertClassText,
		m.Memo,
		CAST(CASE WHEN wom.ObjectId IS NULL THEN 0 ELSE 1 END AS BIT) AS HasMemoTaskValues,
		CAST(CASE WHEN valmemo.ObjectId IS NULL THEN 0 ELSE 1 END AS BIT) AS HasValidationMemoValues,
		pv.PropValue AS SubstationShortName,
		pv1.PropValue AS CB_NO
	FROM 
		MntNotification n LEFT JOIN
		web.MntTextList(@lang) tt ON n.Type = tt.ItemIdx AND tt.ObjectName = 'NotificationType' LEFT JOIN
		web.MntTextList(@lang) ts ON n.Status = ts.ItemIdx AND ts.ObjectName = 'NotificationStatus' LEFT JOIN
		web.MntTextList(@lang) ti ON n.Importance = ti.ItemIdx AND ti.ObjectName = 'NotificationImportance' LEFT JOIN
		web.MntTextList(@lang) te ON n.SourceEventType = te.ItemIdx AND te.ObjectName = 'NotificationSourceEventType' LEFT JOIN
		web.MntTextList(@lang) tot ON n.SourceObjectType = tot.ItemIdx AND tot.ObjectName = 'NotificationSourceObjectType' LEFT JOIN
		web.MntRefItemList(@lang) it ON n.TypeID = it.RefItemID LEFT JOIN
		web.MntRefItemList(@lang) iw ON n.WorkCenterID = iw.RefItemID LEFT JOIN
		UsrUsers ur ON REPLACE(n.Responsibility, '@@', '') = CAST(ur.UserID AS CHAR(36)) LEFT JOIN
		web.UsrGroupsList(@lang) g ON REPLACE(n.Responsibility, '@@', '') = CAST(g.GroupID AS CHAR(36)) LEFT JOIN
		UsrUsers uc ON REPLACE(n.CreatedBy, '@@', '') = CAST(uc.UserID AS CHAR(36)) LEFT JOIN
		MntAsset at ON n.SourceObjectID = at.AssetId LEFT JOIN
		web.MntFolderList(@lang) f ON n.SourceObjectID = f.FolderId LEFT JOIN	
		MntAction a WITH (INDEX(PK_MntAction)) ON n.SourceEventID = a.MntActionId LEFT JOIN
		MntTask t WITH (INDEX(PK_MntTask)) ON n.SourceEventID = t.MntTaskId LEFT JOIN
		MntWorkOrder w WITH (INDEX(PK_MntWorkOrder)) ON n.SourceEventID = w.MntWorkOrderId LEFT JOIN

		(	SELECT ntf.NotificationID, m.Body FROM MntNotifUser ntf, MntMail m
			WHERE REPLACE(ntf.TextMessage, '@@email', '') = CAST(m.MailID AS CHAR(36)) 
			AND ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) mail ON mail.NotificationID = n.NotificationID LEFT JOIN
		(	SELECT ntf.NotificationID, u.UserName + '|' + CAST(u.UserID as CHAR(36)) AS NotifUser
			FROM MntNotifUser ntf LEFT JOIN UsrUsers u ON ntf.UserId = u.UserId
			WHERE ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) nUser ON nUser.NotificationID = n.NotificationID LEFT JOIN
		(	SELECT ntf.NotificationID, RTRIM(g.Name) + '|' + CAST(g.GroupID as CHAR(36)) AS NotifGroup
			FROM MntNotifUser ntf LEFT JOIN web.UsrGroupsList(@lang) g ON ntf.UserGroupID = g.GroupID
			WHERE ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) nGroup ON nGroup.NotificationID = n.NotificationID LEFT JOIN
		
		dbo.CmAlert ca ON n.NotificationID = ca.AlertID LEFT JOIN
		(SELECT PropValue, ObjectID FROM dbo.MntPropValue WHERE MntPropDefID = '3280b8e6-4c8e-4597-af0e-5450ae2e6366') pv ON f.StationID = pv.ObjectID  LEFT JOIN
		(SELECT PropValue, ObjectID FROM dbo.MntPropValue pv INNER JOIN dbo.MntPropDef pd ON pv.MntPropDefID = pd.MntPropDefID where name = 'TNB_CB_NO') pv1 ON f.FeederID = pv1.ObjectID LEFT JOIN 
		dbo.MntMemo m ON n.NotificationID = m.MemoID OUTER APPLY
		(SELECT TOP 1 ObjectId FROM web.WorkOrderMemoTaskValue WHERE ObjectId = n.NotificationID) wom OUTER APPLY
		(SELECT TOP 1 ObjectId FROM web.ValidationMemo WHERE ObjectId = n.NotificationID) valmemo

	WHERE 
		n.Deleted IS NULL 

	--	UNION ALL -- very slow

	--SELECT 
	--	 n.[NotificationID],
	--	 n.[Type],
	--	 n.[Description],
	--	 n.[Status],
	--	 n.[SourceEventType],
	--	 n.[SourceEventID],
	--	 n.[SourceObjectType],
	--	 n.[SourceObjectID],
	--	 n.[Responsibility],
	--	 n.[CreatedBy],
	--	 n.[DateCreated],
	--	 n.[DateProcessed],
	--	 n.[Deleted],
	--	 n.[Comment],
	--	 n.[ResponseDefType],
	--	 n.[ResponseDefID],
	--	 n.[TypeID],
	--	 n.[Importance],
	--	 n.[DateResolved],
	--	 n.[DateClosed],
	--	 n.[Class],
	--	 n.[WorkCenterID],
	  
	--	tt.[Description] AS TypeDescription, 
	--	it.Display AS TypeIDDescription, 
	--	ts.[Description] AS StatusDescription, 
	--	ti.[Description] AS ImportanceDescription, 

	--	CASE WHEN PATINDEX ('%@@%', ISNULL(ISNULL(ur.UserName, g.Name), n.Responsibility)) > 0 THEN '' ELSE ISNULL(ISNULL(ur.UserName, g.Name), n.Responsibility) END AS ResponsibilityUserName,
	--	CASE WHEN PATINDEX ('%@@%', ISNULL(uc.UserName, n.CreatedBy)) > 0 THEN '' ELSE ISNULL(uc.UserName, n.CreatedBy) END AS CreatedByUserName,

	--	te.[Description] AS SourceEventTypeDescription,
	--	tot.[Description] AS ObjectType,

	--	f.Name AS ObjectName,

	--	nUser.NotifUser,
	--	nGroup.NotifGroup,
		
	--	iw.Display AS WorkCenterIDDescription,

	--	CASE WHEN SourceEventType = 0 THEN t.TemplTaskName WHEN SourceEventType = 1 THEN a.Name END AS EventName,
	--	CAST((CASE WHEN (EXISTS (SELECT * FROM MntAttachment WHERE RowID = n.NotificationID)) THEN 1 ELSE 0 END) AS BIT) AS HasAttachment,
		
	--	mail.body AS MailBody,

	--	(SELECT
	--		( SELECT WorkOrderNr FROM MntWorkOrder WHERE Deleted IS NULL AND MntWorkOrderId = MntAction.MntWorkOrderId )
	--	 FROM 
	--		MntAction 
	--	 WHERE 
	--		Deleted IS NULL AND MntActionID = n.SourceEventID
	--	 UNION
	--	 SELECT 
	--		( SELECT WorkOrderNr FROM MntWorkOrder WHERE Deleted IS NULL AND MntWorkOrderId = MntAction.MntWorkOrderId )
	--	 FROM 
	--		MntTask INNER JOIN 
	--		MntAction ON MntAction.MntActionID = MntTask.MntActionID
	--	 WHERE 
	--		MntTask.Deleted IS NULL AND MntTask.MntTaskID = n.SourceEventID
	--	) as WorkOrderNr,
	--	f.FolderId AS LocationID,
	--	ca.AlertClassIndex,
	--	ca.AlertClassText

	--FROM 
	--	MntNotification n LEFT JOIN
	--	web.MntTextList(@lang) tt ON n.Type = tt.ItemIdx AND tt.ObjectName = 'NotificationType' LEFT JOIN
	--	web.MntTextList(@lang) ts ON n.Status = ts.ItemIdx AND ts.ObjectName = 'NotificationStatus' LEFT JOIN
	--	web.MntTextList(@lang) ti ON n.Importance = ti.ItemIdx AND ti.ObjectName = 'NotificationImportance' LEFT JOIN
	--	web.MntTextList(@lang) te ON n.SourceEventType = te.ItemIdx AND te.ObjectName = 'NotificationSourceEventType' LEFT JOIN
	--	web.MntTextList(@lang) tot ON n.SourceObjectType = tot.ItemIdx AND tot.ObjectName = 'NotificationSourceObjectType' LEFT JOIN
	--	web.MntRefItemList(@lang) it ON n.TypeID = it.RefItemID LEFT JOIN
	--	web.MntRefItemList(@lang) iw ON n.WorkCenterID = iw.RefItemID LEFT JOIN
	--	UsrUsers ur ON REPLACE(n.Responsibility, '@@', '') = CAST(ur.UserID AS CHAR(36)) LEFT JOIN
	--	web.UsrGroupsList(@lang) g ON REPLACE(n.Responsibility, '@@', '') = CAST(g.GroupID AS CHAR(36)) LEFT JOIN
	--	UsrUsers uc ON REPLACE(n.CreatedBy, '@@', '') = CAST(uc.UserID AS CHAR(36)) LEFT JOIN
	--	MntAsset at ON n.SourceObjectID = at.AssetId LEFT JOIN
	--	web.MntFolderList(@lang) f ON n.SourceObjectID = f.FolderId LEFT JOIN	
	--	MntAction a ON n.SourceEventID = a.MntActionId LEFT JOIN
	--	MntTask t ON n.SourceEventID = t.MntTaskId LEFT JOIN
	--	(SELECT ntf.NotificationID, m.Body FROM MntNotifUser ntf, MntMail m
	--	 WHERE REPLACE(ntf.TextMessage, '@@email', '') = CAST(m.MailID AS CHAR(36)) 
	--	 AND ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) mail ON mail.NotificationID = n.NotificationID LEFT JOIN
	--	(	SELECT ntf.NotificationID, u.UserName + '|' + CAST(u.UserID as CHAR(36)) AS NotifUser
	--		FROM MntNotifUser ntf LEFT JOIN UsrUsers u ON ntf.UserId = u.UserId
	--		WHERE ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) nUser ON nUser.NotificationID = n.NotificationID LEFT JOIN
	--	(	SELECT ntf.NotificationID, RTRIM(g.Name) + '|' + CAST(g.GroupID as CHAR(36)) AS NotifGroup
	--		FROM MntNotifUser ntf LEFT JOIN web.UsrGroupsList(@lang) g ON ntf.UserGroupID = g.GroupID
	--		WHERE ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) nGroup ON nGroup.NotificationID = n.NotificationID LEFT JOIN

	--	dbo.CmAlert ca ON n.NotificationID = ca.AlertID

	--WHERE 
	--	n.Deleted IS NULL 
)

GO
/****** Object:  UserDefinedFunction [web].[AssetNeedWorkingList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--USE [IpsEnergy192]
--GO
--/****** Object:  UserDefinedFunction [web].[AssetNeedList]    Script Date: 2/19/2019 12:59:00 PM ******/
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO


CREATE FUNCTION [web].[AssetNeedWorkingList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		a.AssetId,
		a.FolderId,
		o.Display AS Owner,
		fm.LocationPath AS FolderPath,
		a.Name,
		t.Name AS AssetTypeName,
		dv.Serial,
		t.Manufacturer,
		g.[Description] AS AssetGroupName,
		d.[Description], 
		a.InternalRefNumber,
		a.SapEQUNR,
		t.MntGroupTypeID,
		fmw.TreeViewID,
		fmw.Selected,
		fmw.UserID,
		n.NeedID, n.NeedType, n.NeedDescription, n.ProjectID,
		p.PolicyID, p.PolicyName, p.PolicyDescription,
		1 AS IsAsset
	FROM  
		dbo.MntAsset AS a INNER JOIN
		web.FolderMapWorking AS fmw ON a.FolderId = fmw.FolderID INNER JOIN
		web.MntFolderPathList(@language) AS fm ON fmw.FolderID = fm.FolderID INNER JOIN
		(SELECT  NeedID, PolicyID, AssetID, ProjectID, NeedType,NeedDescription FROM web.AipNeed) n ON a.AssetID = n.AssetID INNER JOIN
		(SELECT  PolicyID, PolicyName, PolicyDescription FROM web.AipPolicy) p ON n.PolicyID = p.PolicyID INNER JOIN
		web.MntAssetTypeList(@language) AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		web.MntGroupTypeList(@language) AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntAssetTypeDescriptionList(@language) AS d ON t.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID LEFT OUTER JOIN
		dbo.MntDevice AS dv ON a.AssetId = dv.AssetID LEFT OUTER JOIN
		dbo.MntFolder AS f ON f.FolderId = fm.FolderID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS o ON a.OwnerID = o.RefItemID 
	WHERE
		(a.Deleted IS NULL) AND (f.Deleted IS NULL)

UNION

	SELECT
		NULL AS AssetId,
		f.FolderId,
		'' AS Owner,
		fm.LocationPath AS FolderPath,
		f.Name,
		'' AS AssetTypeName,
		'' AS Serial,
		'' AS Manufacturer,
		'' AS AssetGroupName,
		'' AS [Description], 
		'' AS InternalRefNumber,
		'' AS SapEQUNR,
		(SELECT NewGUID FROM web.NewGUID) AS MntGroupTypeID,
		fmw.TreeViewID,
		fmw.Selected,
		fmw.UserID,
		n.NeedID, n.NeedType, n.NeedDescription, n.ProjectID,
		p.PolicyID, p.PolicyName, p.PolicyDescription,
		0 AS IsAsset
	FROM  
		dbo.MntFolder AS f INNER JOIN
		web.FolderMapWorking AS fmw ON f.FolderId = fmw.FolderID INNER JOIN
		web.MntFolderPathList(@language) AS fm ON fmw.FolderID = fm.FolderID INNER JOIN
		(SELECT  NeedID, PolicyID, FolderID, ProjectID, NeedType, NeedDescription FROM web.AipNeed) n ON f.FolderId = n.FolderID INNER JOIN
		(SELECT  PolicyID, PolicyName, PolicyDescription FROM web.AipPolicy) p ON n.PolicyID = p.PolicyID 
	WHERE
		(f.Deleted IS NULL)

);

GO
/****** Object:  UserDefinedFunction [web].[CTObjectAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[CTObjectAssetDeviceList] (@lang SMALLINT) 
RETURNS TABLE
AS  

RETURN
(
	SELECT
		ct.CTID, 
		ct.AssetID, 
		ct.Standard, 
		ct.RatedVoltage, 
		ct.Ith, 
		ct.ContractNum, 
		ct.ToBusBar, 
		ct.ClassInsulation, 
		ct.MaxSystemVolt, 
		ct.Idyn, 
		ct.TotalMass, 
		ct.InnerInsulationID, 
		ii.Display AS InnerInsultion, 
		ct.PowerFreqTestVolt, 
		ct.Icth, 
		ct.OilMass, 
		ct.OuterInsulationID, 
		oi.Display AS OuterInsulation, 
		ct.ImpulseTestVolt, 
		ct.GIS,
		ct.PrimaryConnection,
		ct.TotalSteps,
		ct.ActiveStep,
		ct.Istep1mea,
		ct.Istep1,
		ct.Istep2,
		ct.Istep3,
		ct.Istep4,
		ct.ExtendedCurrentRating,
		ct.IthTime,
		ct.Voutput,
		ct.OilType,
		ct.Deleted
	FROM
		dbo.AmObCT AS ct LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ii ON ct.InnerInsulationID = ii.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS oi ON ct.OuterInsulationID = oi.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[MalfunctionFmeaList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[MalfunctionFmeaList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		m.MfMalfunctionID,
		a.AssetId,
		m.MfSourceID AS SourceID,
		m.MfPriorityID AS PriorityID,
		m.MfProposedActionID AS ProposedActionID,
		m.MfStatusID AS StatusID,
		m.MalfunctionDate,
		fm.LocationPath AS FolderPath, 
		a.Name, 
		st.Display AS MalfunctionStatus, 
		p.Display AS Priority, 
		m.MfDescription,
		m.WorkingState,
		m.RequireRepair,
		pa.Display AS ProposedAction,
		m.ProposedActionComment,
		m.NextActionResponsibility,
		m.ReferenceID,
		m.SourceName,
		s.Display AS SourceDescription,
		m.Comment,
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment,
		t.Name AS AssetTypeName,
		g.[Description] AS AssetGroupName,
		m.PersonReasonFinder,
		t.AssetTypeID,
		g.MntGroupTypeID,
		atm.AssetTypeIDsPath,
		CAST(0 AS BIT) AS HasFmea
	FROM      
		dbo.MfMalfunction AS m INNER JOIN
		dbo.MntAsset AS a on m.TestObjectID = a.AssetId INNER JOIN
		web.MntAssetTypeList(@lang) AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS fm ON a.FolderId = fm.FolderID LEFT OUTER JOIN
		web.MntGroupTypeList(@lang) AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS s ON m.MfSourceID = s.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS st ON m.MfStatusID = st.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pa ON m.MfProposedActionID = pa.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS p ON m.MfPriorityID = p.RefItemID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON m.MfMalfunctionID = att.RowID LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = a.AssetTypeID 
	WHERE   
		(m.Deleted IS NULL)
)

GO
/****** Object:  UserDefinedFunction [web].[FDCRelayParametersList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE FUNCTION [web].[FDCRelayParametersList](@lang SMALLINT,@AssetTypeId UNIQUEIDENTIFIER,@AssetId UNIQUEIDENTIFIER)
RETURNS TABLE
AS

RETURN
(
SELECT DISTINCT
     rpm.RelParModelID AS RelayParameterID,
    p.ParameterValueID AS ParameterValueID,
	rt.RelayTypeID,
    p.AssetID,
	rm.AssetTypeID,
	p.RecordID as RecordID,
    rpm.ParamNameENU AS RelayParameterName,
	rpm.DataType,
	rpm.RelParEnumID AS RelayParameterEnumID,
	rpm.ParamDescENU AS ParameterDescription,
    p.Comment AS RelayParameterComment,
	b.BlockPathENU AS BlockPath,
	rpm.Sort,
	p.Value  AS ParameterValue,
   -- CASE WHEN rpe.RelParEnumID IS NULL THEN p.Value ELSE rpe.TextENU END AS ParameterValue,
    rpm.UnitENU AS Unit,
	CAST(CASE WHEN EXISTS (SELECT * FROM web.FDCError er WHERE er.ObjectId = p.ParameterValueID and deleted is null) THEN 1 ELSE 0 END AS BIT) AS HasError, 
	0 as FDCRelayParametarOnIpsModel
FROM  
	dbo.MntAssetType AS rm INNER JOIN
	dbo.AmTypeRelayModel arm ON rm.AssetTypeID=arm.AssetTypeID INNER JOIN 
	dbo.RelayType AS rt ON arm.RelayTypeID = rt.RelayTypeID  INNER  JOIN
    dbo.RelParModel AS rpm ON rt.RelParPatternID = rpm.RelParPatternID LEFT OUTER JOIN
	(
		select rpv1.* from web.FDCRelayParameterValue rpv1 join 
		(
		  select distinct v.RelayParameterID, v.assetID, max(v.CreationDate) CreationDate  
		  from web.FDCRelayParameterValue v	WHERE v.AssetId=@AssetId
		  group by v.RelayParameterID,assetID
		)
		rpv2 on rpv1.CreationDate=rpv2.CreationDate and rpv1.RelayParameterID=rpv2.RelayParameterID
		--order by CreationDate desc
	  ) as p  on  rpm.RelParModelID = p.RelayParameterID LEFT OUTER JOIN
	  dbo.RelParBlock AS b ON rpm.RelParBlockID = b.RelParBlockID LEFT JOIN 
	  [dbo].[RelParEnumItem] AS rpe ON p.Value=CAST(rpe.[RelParEnumItemID] AS NVARCHAR(250))
WHERE 
	(rt.Deleted IS NULL) AND (rpm.Deleted IS NULL) 
	AND rm.AssetTypeID=@AssetTypeId
	AND rpm.Obsolete=0

UNION

SELECT DISTINCT 
    rp.RelayParameterID,
    pv.ParameterValueID,
	rt.RelayTypeID,
    pv.AssetID,
	rm.AssetTypeID,
	pv.RecordID,
    rp.Name AS RelayParameterName,
	rp.DataType AS DataType,
	rp.RelParEnumID AS RelayParameterEnumID,
	rp.Description AS ParameterDescription,
    pv.Comment AS RelayParameterComment,
	NULL AS BlockPath,
	NULL AS Sort,
	pv.Value AS ParameterValue,
  ---   CASE WHEN rpe.RelParEnumID IS NULL THEN pv.Value ELSE rpe.TextENU END AS ParameterValue,
    rp.Unit,
	CAST(CASE WHEN EXISTS (SELECT * FROM web.FDCError er WHERE er.ObjectId = pv.ParameterValueID  and deleted is null) THEN 1 ELSE 0 END AS BIT) AS HasError,
	1 as FDCRelayParametarOnIpsModel
FROM     
	dbo.RelayType AS rt  INNER JOIN
	dbo.AmTypeRelayModel AS rm ON rm.RelayTypeID = rt.RelayTypeID INNER JOIN
	web.FDCRelayParameter AS rp ON rt.RelayTypeID = rp.RelayTypeID LEFT JOIN
	-- dusan added
	(
		select rpv1.* from web.FDCRelayParameterValue rpv1 join 
		(
		  select distinct v.RelayParameterID, v.assetID, max(v.CreationDate) CreationDate  
		  from web.FDCRelayParameterValue v	WHERE v.AssetId=@AssetId	
		  group by v.RelayParameterID,assetID
		  
		)
		rpv2 on rpv1.CreationDate=rpv2.CreationDate and rpv1.RelayParameterID=rpv2.RelayParameterID
		--order by CreationDate desc
		
	  ) as pv  on rp.RelayParameterID = pv.RelayParameterID LEFT JOIN 
	  [dbo].[RelParEnumItem] AS rpe ON pv.Value=CAST(rpe.[RelParEnumItemID] AS NVARCHAR(250))
	  WHERE rm.AssetTypeID=@AssetTypeId

UNION 
	
SELECT DISTINCT
    rp.RelayParameterID,
    pv.ParameterValueID,
	rt.RelayTypeID,
    pv.AssetID,
	rm.AssetTypeID,
	pv.RecordID,
    rp.Name AS RelayParameterName,
	rp.DataType AS DataType,
	rp.RelParEnumID AS RelayParameterEnumID,
	rp.Description AS ParameterDescription,
    pv.Comment AS RelayParameterComment,
	NULL AS BlockPath,
	NULL AS Sort,
	pv.Value AS ParameterValue,
    ---  CASE WHEN rpe.RelParEnumID IS NULL THEN pv.Value ELSE rpe.TextENU END AS ParameterValue,
    rp.Unit,
	CAST(CASE WHEN EXISTS (SELECT * FROM web.FDCError er WHERE er.ObjectId = pv.ParameterValueID  and deleted is null) THEN 1 ELSE 0 END AS BIT) AS HasError,
	0 as FDCRelayParametarOnIpsModel
FROM     
	dbo.MntAssetType AS rm INNER JOIN
	web.FDCRelayType AS rt ON rm.AssetTypeID = rt.AssetTypeID  INNER  JOIN
	web.FDCRelayParameter AS rp ON rt.RelayTypeID = rp.RelayTypeID LEFT JOIN 
	-- dusan added
	(
		select rpv1.* from web.FDCRelayParameterValue rpv1 join 
		(
		  select distinct v.RelayParameterID, v.assetID, max(v.CreationDate) CreationDate  
		  from web.FDCRelayParameterValue v	WHERE v.AssetId=@AssetId	
		  group by v.RelayParameterID,assetID
		  
		)
		rpv2 on rpv1.CreationDate=rpv2.CreationDate and rpv1.RelayParameterID=rpv2.RelayParameterID
		--order by CreationDate desc
		
	  ) as pv  on rp.RelayParameterID = pv.RelayParameterID LEFT JOIN 
	 [dbo].[RelParEnumItem] AS rpe ON pv.Value=CAST(rpe.[RelParEnumItemID] AS NVARCHAR(250))
	  WHERE rm.AssetTypeID=@AssetTypeId
	)

/*

ALTER FUNCTION [web].[FDCRelayParametersList](@lang SMALLINT)
RETURNS TABLE
AS



RETURN
(
SELECT
     rpm.RelParModelID AS RelayParameterID,
    p.ParameterValueID AS ParameterValueID,
	rt.RelayTypeID,
    p.AssetID,
	rm.AssetTypeID,
	p.RecordID as RecordID,
    rpm.ParamNameENU AS RelayParameterName,
	rpm.DataType,
	rpm.RelParEnumID AS RelayParameterEnumID,
	rpm.ParamDescENU AS ParameterDescription,
    p.Comment AS RelayParameterComment,
	b.BlockPathENU AS BlockPath,
	rpm.Sort,
    p.Value AS ParameterValue,
    rpm.UnitENU AS Unit,
	CAST(CASE WHEN EXISTS (SELECT * FROM web.FDCError er WHERE er.ObjectId = p.ParameterValueID and deleted is null) THEN 1 ELSE 0 END AS BIT) AS HasError
FROM  
	dbo.MntAssetType AS rm INNER JOIN
	dbo.RelayType AS rt ON rm.RelayTypeID = rt.RelayTypeID  INNER  JOIN
    dbo.RelParModel AS rpm ON rt.RelParPatternID = rpm.RelParPatternID LEFT OUTER JOIN
	(
		select rpv1.* from web.FDCRelayParameterValue rpv1 join 
		(
		  select distinct v.RelayParameterID, v.assetID, max(v.CreationDate) CreationDate  
		  from web.FDCRelayParameterValue v		
		  group by v.RelayParameterID,assetID
		)
		rpv2 on rpv1.CreationDate=rpv2.CreationDate and rpv1.RelayParameterID=rpv2.RelayParameterID
		--order by CreationDate desc
	  ) as p  on  rpm.RelParModelID = p.RelayParameterID LEFT OUTER JOIN
	  dbo.RelParBlock AS b ON rpm.RelParBlockID = b.RelParBlockID
WHERE 
	(rt.Deleted IS NULL) AND (rpm.Deleted IS NULL) 

UNION

SELECT
    rp.RelayParameterID,
    pv.ParameterValueID,
	rt.RelayTypeID,
    pv.AssetID,
	rm.AssetTypeID,
	pv.RecordID,
    rp.Name AS RelayParameterName,
	rp.DataType AS DataType,
	rp.RelParEnumID AS RelayParameterEnumID,
	rp.Description AS ParameterDescription,
    pv.Comment AS RelayParameterComment,
	NULL AS BlockPath,
	NULL AS Sort,
    pv.Value AS ParameterValue,
    rp.Unit,
	CAST(CASE WHEN EXISTS (SELECT * FROM web.FDCError er WHERE er.ObjectId = pv.ParameterValueID  and deleted is null) THEN 1 ELSE 0 END AS BIT) AS HasError
FROM     
	dbo.RelayType AS rt  INNER JOIN
	dbo.AmTypeRelayModel AS rm ON rm.RelayTypeID = rt.RelayTypeID INNER JOIN
	web.FDCRelayParameter AS rp ON rt.RelayTypeID = rp.RelayTypeID LEFT JOIN
	-- dusan added
	(
		select rpv1.* from web.FDCRelayParameterValue rpv1 join 
		(
		  select distinct v.RelayParameterID, v.assetID, max(v.CreationDate) CreationDate  
		  from web.FDCRelayParameterValue v		
		  group by v.RelayParameterID,assetID
		  
		)
		rpv2 on rpv1.CreationDate=rpv2.CreationDate and rpv1.RelayParameterID=rpv2.RelayParameterID
		--order by CreationDate desc
		
	  ) as pv  on rp.RelayParameterID = pv.RelayParameterID 

UNION 
	
SELECT
    rp.RelayParameterID,
    pv.ParameterValueID,
	rt.RelayTypeID,
    pv.AssetID,
	rm.AssetTypeID,
	pv.RecordID,
    rp.Name AS RelayParameterName,
	rp.DataType AS DataType,
	rp.RelParEnumID AS RelayParameterEnumID,
	rp.Description AS ParameterDescription,
    pv.Comment AS RelayParameterComment,
	NULL AS BlockPath,
	NULL AS Sort,
    pv.Value AS ParameterValue,
    rp.Unit,
	CAST(CASE WHEN EXISTS (SELECT * FROM web.FDCError er WHERE er.ObjectId = pv.ParameterValueID  and deleted is null) THEN 1 ELSE 0 END AS BIT) AS HasError
FROM     
	dbo.MntAssetType AS rm INNER JOIN
	web.FDCRelayType AS rt ON rm.AssetTypeID = rt.AssetTypeID  INNER  JOIN
	web.FDCRelayParameter AS rp ON rt.RelayTypeID = rp.RelayTypeID LEFT JOIN 
	-- dusan added
	(
		select rpv1.* from web.FDCRelayParameterValue rpv1 join 
		(
		  select distinct v.RelayParameterID, v.assetID, max(v.CreationDate) CreationDate  
		  from web.FDCRelayParameterValue v		
		  group by v.RelayParameterID,assetID
		  
		)
		rpv2 on rpv1.CreationDate=rpv2.CreationDate and rpv1.RelayParameterID=rpv2.RelayParameterID
		--order by CreationDate desc
		
	  ) as pv  on rp.RelayParameterID = pv.RelayParameterID 
	)
	*/

GO
/****** Object:  UserDefinedFunction [web].[FDCRelayParameterErrorsList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE FUNCTION [web].[FDCRelayParameterErrorsList](@lang SMALLINT,@AssetTypeID UNIQUEIDENTIFIER, @AssetID UNIQUEIDENTIFIER)
RETURNS TABLE
AS

RETURN
(
	SELECT
		pe.ErrorId,
		pe.RecordId,
		pe.ObjectId,
		pe.ErrorType,
		pe.CreatedByLogin,
		pe.CreatedOnMachine,
		pe.CreationDate,
		pe.Description,
		pe.IpsUserNameCreated,
		rp.ParameterValueID,
		rp.AssetID
	FROM  (
		select err1.* from web.FDCError err1 join 
		(
			select distinct v.ObjectId,  max(v.CreationDate) CreationDate  
			from web.FDCError v 
			group by ObjectId
		)
		err2 on err1.CreationDate=err2.CreationDate and err1.ObjectId=err2.ObjectId) AS pe LEFT OUTER JOIN
		 web.FDCRelayParametersList(@lang,@AssetTypeID,@AssetID) AS rp ON rp.ParameterValueID = pe.ObjectId
	where pe.deleted is null  
)



GO
/****** Object:  UserDefinedFunction [web].[VTWindingObjectsListAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[VTWindingObjectsListAssetTypeList] (@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT     
		w.WindingTypeID, 
		w.Number, 
		w.Terminal, 
		t.Display AS Tap,
		w.RatedVprim,
		divP.Display AS DivVPrim, 
		w.RatedVsec, 
		divS.Display AS DivVsec,
		w.Burden,
		w.ThermalBurden,
		w.ActualBurden,  
		w.Class, 
		wp.Display AS WindingPurpose, 
		us.Display AS UsageClassification, 
		w.Comment, 
		w.Deleted, 
		w.AssetTypeID
	FROM
		dbo.AmTypeVtWinding AS w LEFT OUTER JOIN
		web.MntRefItemList(@language) AS t ON w.TapID = t.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS divP ON w.DivVprimID = divP.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS divS ON w.DivVsecID = divS.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS wp ON w.WindingPurposeID = wp.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS us ON w.UsageClassificationID = us.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[TransformerDataAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[TransformerDataAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		pt.PowerTrafoID, 
		pt.AssetID,
		pt.NoLoadLosses,
		pt.LoadLosses, 
		pt.ShortCicuitVoltage, 
		pt.Impedance, 
		pt.ZeroSequenceImpedance, 
		pt.LWA, 
		pt.LPA, 
		pt.AltitudeASL, 
		pt.MaxEnvironmTemperature, 
		pt.MaxOvertemperatureWinding, 
		pt.MaxOvertemperatureInsulation, 
		pt.Standards, 
		pt.TestStandards, 
		pt.InsulationMedia AS InsulationMediaID,                       
		im.Display AS TapChangerArt, 
		pt.InsulationClass AS InsulationClassID, 
		ic.Display AS InsulationClass, 
		pt.TankArt AS TankArtID, 
		ta.Display AS TankArt, 
		pt.TankModel AS TankModelID,                      
		tm.Display AS TankModel, 
		im.Display AS InsulationMedia,
		pt.InsulationMediaManufacturerID, 
		imm.Display AS InsulationMediaManufacturer, 
		pt.PurchasingPrice, 
		pt.OfLoadCosts, 
		pt.ShortCircuitCosts, 
		pt.Loading, 
		pt.TotalRunningCosts,                       
		pt.Long, 
		pt.Width, 
		pt.High, 
		pt.TotalWeight, 
		pt.InsulationWeight, 
		pt.PrimaryTemperatureRise,
		pt.InsulationVolume,
		pt.Impedance_W1_W2 AS ImpedanceW1W2,
		pt.Impedance_W2_W3 AS ImpedanceW2W3,
		pt.Impedance_W1_W3 AS ImpedanceW1W3,
		pt.ImpedanceBase_W1_W2 AS ImpedanceBaseW1W2,
		pt.ImpedanceBase_W2_W3 AS ImpedanceBaseW2W3,
		pt.ImpedanceBase_W3_W1 AS ImpedanceBaseW3W1,
		pt.S0,
		pt.Pj,
		pt.Deleted,
		pt.DetailBushings,
		pt.DetailEquipment,
		pt.DetailTapChanger,
		pt.DetailLosses,
		pt.DetailLimits,
		pt.DetailDimensions,
		pt.DetailEconomy,
		pt.DetailInsulation,
		pt.DetailTank
	FROM
		dbo.AmObPowerTrafo AS pt LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS im ON pt.InsulationMedia = im.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ic ON pt.InsulationClass = ic.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ta ON pt.TankArt = ta.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS imm ON pt.InsulationMediaManufacturerID = imm.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS tm ON pt.TankModel = tm.RefItemID
)



GO
/****** Object:  UserDefinedFunction [web].[CTObjectAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[CTObjectAssetTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		ct.CtTypeID, 
		ct.Standard, 
		ct.RatedVoltage, 
		ct.Ith, 
		ct.ContractNum, 
		ct.ToBusBar, 
		ct.ClassInsulation, 
		ct.MaxSystemVolt, 
		ct.Idyn, 
		ct.TotalMass, 
		ii.Display AS InnerInsulation, 
		ct.PowerFreqTestVolt, 
		ct.Icth, 
		ct.OilMass, 
		oi.Display AS OuterInsulation, 
		ct.ImpulseTestVolt, 
		ct.GIS, 
		ct.Deleted, 
		ct.InnerInsulationID, 
		ct.OuterInsulationID, 
		ct.AsseTypetID AS AssetTypeID,
		ct.PrimaryConnection,
		ct.TotalSteps,
		ct.ActiveStep,
		ct.Istep1mea,
		ct.Istep1,
		ct.Istep2,
		ct.Istep3,
		ct.Istep4,
		ct.ExtendedCurrentRating,
		ct.IthTime,
		ct.Voutput,
		ct.OilType
	FROM  
		dbo.AmTypeCT AS ct LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ii ON ct.InnerInsulationID = ii.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS oi ON ct.OuterInsulationID = oi.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[VTWindingObjectsListAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[VTWindingObjectsListAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT     
		w.WindingID, 
		w.AssetID, 
		w.Number, 
		w.Terminal, 
		w.TapID, 
		t.Display AS Tap,
		w.RatedVprim, 
		w.DivVprimID, 
		divP.Display AS DivVPrim,
		w.RatedVsec, 
		w.DivVsecID, 
		divS.Display AS DivVsec, 
		w.Burden, 
		w.ThermalBurden,
		w.ActualBurden, 
		w.Class,
		w.WindingPurposeID, 
		wp.Display AS WindingPurpose, 
		w.UsageClassificationID, 
		us.Display AS UsageClassification, 
		w.Comment, 
		w.Deleted
	FROM    
		dbo.AmWinding AS w LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS t ON w.TapID = t.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS divP ON w.DivVprimID = divP.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS divS ON w.DivVsecID = divS.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS wp ON w.WindingPurposeID = wp.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS us ON w.UsageClassificationID = us.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[DigitalItemList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[DigitalItemList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		d.DigitalItemID,
		d.AssetID,
		d.RefItemID,
		i.Display AS Class,
		d.ItemIndex,
		d.ItemTypeID,
		t.Display AS ItemType,
		d.Name,
		d.[Description],
		d.Comment,
		d.ItemVendor,
		d.ModelNumber,
		d.[Version],
		d.Edition,
		d.SerialNumber,
		d.LicenceNumber,
		d.CommunicationAddress,
		d.Activated,
		d.SubscriptionBased,
		d.DateInService,
		d.DateOutService,
		d.DateValidUntil,
		d.DatePurchased,
		d.DateSubscriptionExpire,
		d.UserRightsID,
		ur.Display AS UserRights,
		d.UserName,
		d.UserPassword,
		d.AdminName,
		d.AdminPassword,
		d.Deleted,
		d.DateCreated,
		d.IpsUserNameCreated,
		d.CreatedLogin,
		d.CreatedMachine,
		d.DateLastUpdate,
		d.UpdatedLogin,
		d.UpdatedMachine,
		d.UpdatedIpsUserName,
		d.Ip6Address,
		d.StatusID,
		s.Display AS [Status],
		d.Responsibility
	FROM      
		dbo.AmObDigitalItem AS d LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS i ON d.RefItemID = i.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS t ON d.ItemTypeID = t.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ur ON d.UserRightsID = ur.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS s ON d.StatusID = s.RefItemID
	WHERE   
		(d.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[VTObjectAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[VTObjectAssetTypeList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		vt.[Standard], 
		vt.RatedVoltage, 
		vt.RatedVoltageFactor, 
		vt.ContractNum, 
		vt.ClassInsulation, 
		vt.MaxSystemVolt, 
		vt.RatedTime, 
		vt.TotalMass,
		ii.Display AS InnerInsulation, 
		vt.PowerFreqTestVolt, 
		vt.OilMass,
		vt.OilType,
		oi.Display AS OuterInsulation, 
		vt.ImpulseTestVolt, 
		vt.GIS, 
		vt.DoublePole, 
		vt.Deleted,
		vt.AssetTypeID, 
		vt.VtTypeID, 
		vt.InnerInsulationID, 
		vt.OuterInsulationID,
		vt.Capacitance,
		vt.PrimaryConnection 
	FROM
		dbo.AmTypeVT AS vt LEFT OUTER JOIN
		web.MntRefItemList(@language) AS ii ON vt.InnerInsulationID = ii.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS oi ON vt.OuterInsulationID = oi.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[VTObjectAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[VTObjectAssetDeviceList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		vt.VTID,
		vt.AssetID, 
		vt.Standard, 
		vt.RatedVoltage, 
		vt.RatedVoltageFactor, 
		vt.ContractNum, 
		vt.ClassInsulation, 
		vt.MaxSystemVolt, 
		vt.RatedTime, 
		vt.TotalMass,
		vt.InnerInsulationID, 
		ii.Display AS InnerInsulation,
		vt.PowerFreqTestVolt, 
		vt.OilMass,
		vt.OilType, 
		vt.OuterInsulationID, 
		oi.Display AS OuterInsulation, 
		vt.ImpulseTestVolt, 
		vt.GIS, 
		vt.DoublePole,
		vt.Capacitance,
		vt.PrimaryConnection, 
		vt.Deleted
	FROM
		dbo.AmObVT AS vt LEFT OUTER JOIN
		web.MntRefItemList(@language) AS ii ON vt.InnerInsulationID = ii.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@language) AS oi ON vt.OuterInsulationID = oi.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[TaskList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[TaskList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	
SELECT 
		t.MntTaskId,
		t.MntTemplTaskId,
		t.MntActionId,
		act.AssetId AS AssetId,
		at.MntGroupTypeID,
		ISNULL(act.FolderId,a.FolderId) AS FolderId,
		t.ItemIdx,
		'' AS OrdinalNumber, --Calculate in app
		t.[Type], 
		tx.[Description] AS TypeDescription,
		CAST((CASE WHEN t.ExecuteTime IS NULL THEN 0 ELSE 1 END) AS BIT) AS Executed,
		t.ExecuteTime,
		t.AssessmentStatus, 
		tx2.[Description] AS AssessmentStatusDescription,
		t.AssessmentComment,
		t.NominalValue,
		'' AS NominalValueText, --Calculate in app
		t.AssessmentValue,
		web.uf_GetAssessmentValueText(t.AssessmentValue, t.[Type], t.TemplEnterMask, t.NominalValue, 0) AS AssessmentValueText,
		(CASE WHEN att.AttachmentID is null THEN  CAST(0 AS BIT) ELSE CAST(1 AS BIT) END) AS HasAttachment,
		CAST(
		(
			CASE 
				WHEN t.TemplEnterUnit = 'Elcon' THEN 
					CASE WHEN EXISTS(SELECT * FROM [TSRElcon] AS e WHERE e.TaskID = t.MntTaskId and Deleted IS NULL) THEN 1 ELSE 0 END
				WHEN t.DataBLOB IS NULL THEN 0 
				ELSE 1 
			END
		) AS BIT) AS HasDataBLOB,
		t.DataBLOBDesc,
		t.TemplEnterUnit,
		ISNULL((CASE WHEN @language = 0 THEN tm.NameENU WHEN @language = 1 THEN ISNULL(tm.NameA, tm.NameENU) WHEN @language = 2 THEN ISNULL(tm.NameB, tm.NameENU) END), t.TemplTaskName) AS TemplTaskName,
		t.TemplEnterMask,
		t.TemplComment,
		t.TemplShortName,
		t.IsApplicable,
		t.IpsUserNameCreated,
		t.Created,
		t.LoginCreated,
		t.MachineCreated,
		t.IpsUserNameUpdated,
		t.DateLastUpdate,
		t.IPSUser,
		t.EnterValueRefID,
		t.ObjectID,
		t.LoginName,
		t.MachineName,
		t.LoginUpdated,
		t.MachineUpdated,
		t.TemplTolRel * 100 AS TemplTolRel,
		t.TemplTolAbs,
		t.TemplTolRelNeg * 100 AS TemplTolRelNeg, 
		t.TemplTolAbsNeg, 
		t.TemplIsReqAssessStatus,
		t.TemplIsReqAssessValue,
		(SELECT COUNT(*) FROM MntNotification WHERE SourceEventID = t.MntTaskId AND Deleted IS NULL) AS NotCount,
		att.AttachmentID,
		t.Enabled,
		CAST(0 AS BIT) AS SetExecuted,
		CAST(0 AS BIT) AS SetUnexecuted,
		t.NominalValueFormula,
		t.DefaultValueFormula,
		t.AssessmentFormula,
		t.ExecutionAllowedFormula,
		act.Name AS ActionName,
		act.MntWorkOrderId,
		a.Name AS AssetName,
		a.GPS_Latitude AS Latitude,
		a.GPS_Longitude AS Longitude
	FROM
		MntTask t LEFT JOIN 
		MntAction act ON t.MntActionId = act.MntActionId LEFT JOIN
		web.MntTextList(0) tx ON t.Type = tx.ItemIdx AND tx.ObjectName = 'TaskType' LEFT JOIN 
		web.MntTextList(0) tx2 ON t.AssessmentStatus = tx2.ItemIdx AND tx2.ObjectName = 'AssessmentStatus' LEFT JOIN
		MntTemplTask tm ON t.MntTemplTaskId = tm.MntTemplTaskId OUTER APPLY
		( SELECT TOP 1 *
		  FROM MntAttachment att1 
		  WHERE att1.RowID = tm.MntTemplTaskId AND att1.RowID=tm.MntTemplTaskId
		) att  LEFT JOIN
		MntAsset a ON act.AssetID = a.AssetId LEFT JOIN
		MntAssetType at ON at.AssetTypeID = a.AssetTypeId
	WHERE
		t.Deleted IS NULL 
)
GO
/****** Object:  UserDefinedFunction [web].[TapChangerAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[TapChangerAssetTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		tc.AmTypeTrafoID, 
		tca.Display AS TapChangerArt, 
		t.Display AS [Type], 
		m.Display AS Manufacturer, 
		tc.CurrentMaxRatedThrough,
		tc.DurationRatedShortCircuit, 
		tc.MaxRatedStepVoltage, 
		tc.CurrentRatedShortTime, 
		tc.CurrentRatedPeak, 
		tc.StepCapacityPstn, 
		tc.Deleted, 
		tc.AssetTypeID,
		tc.[Type] AS TypeID, 
		tc.Manufacturer AS ManufacturerID, 
		tc.TapChangerArt AS TapChangerArtID
	FROM  
		dbo.AmTypeTrafo AS tc LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS tca ON tc.TapChangerArt = tca.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS t ON tc.Type = t.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS m ON tc.Manufacturer = m.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[TapChangerAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[TapChangerAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT    
		tc.PowerTrafoID, 
		tc.AssetID, 
		tc.TapChangerArt AS TapChangerArtID, 
		tca.Display AS TapChangerArt, 
		tc.[Type] AS TypeID, 
		t.Display AS [Type],
		tc.Manufacturer AS ManufacturerID, 
		m.Display AS Manufacturer, 
		tc.TapChangerSerial, 
		tc.CurrentMaxRatedThrough, 
		tc.DurationRatedShortCircuit, 
		tc.MaxRatedStepVoltage, 
		tc.TapChangerManufacturingYear, 
		tc.CurrentRatedShortTime, 
		tc.CurrentRatedPeak, 
		tc.StepCapacityPstn,
		tc.NLTC,
		tc.Deleted
	FROM 
		dbo.AmObPowerTrafo AS tc LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS tca ON tc.TapChangerArt = tca.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS t ON tc.Type = t.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS m ON tc.Manufacturer = m.RefItemID
)

GO
/****** Object:  UserDefinedFunction [web].[ScnWfTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ScnWfTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [WfTypeID]
		,[DesignationID]
		,[Deleted]
		,[ShortName]
		,CASE WHEN @lang = 0 THEN COALESCE([DisplayENU], [DisplayA], [DisplayB]) 
			 WHEN @lang = 1 THEN COALESCE([DisplayA], [DisplayENU], [DisplayB]) 
			 WHEN @lang = 2 THEN COALESCE([DisplayB], [DisplayENU], [DisplayA]) END AS [Display]
		,[ItemIndex]
	FROM 
		[dbo].[ScnWfType]
	WHERE [Deleted] IS NULL
)

GO
/****** Object:  UserDefinedFunction [web].[SystemChangeNotificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[SystemChangeNotificationList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		scn.NotificationID,
		scn.ScnID, 
		ref.Display AS [Type], 
		ref.RefItemID AS TypeId,  
		scn.[Description], 

		[web].[uf_LastGSRWfState_StatusDescription](scn.NotificationID , @lang, 'SCNStatusEx', 'SCN') AS  [Status],
		 
		scn.DateCreated, 
		scn.DateProcessed AS ProcessStart, 
		scn.DateResolved, 
		scn.DateClosed, 
		uc.UserID AS CreatedById,
		scn.CreatedBy,

		scn.WfTypeID, 
		sw.Display AS WfTypeIDDescription,

		dbo.uf_LastGSRWfState_WfDefID( scn.NotificationID ) AS WfDefID,
		dbo.uf_LastGSRWfState_Description( scn.NotificationID ) AS WfStateDescription,
		dbo.uf_LastGSRWfState_CreateTime( scn.NotificationID ) AS WfStateTime,

		scn.WorkAreaID,

		CASE WHEN uc.UserID IS NULL THEN CASE WHEN	PATINDEX ('%@@%', scn.CreatedBy) > 0 THEN NULL ELSE scn.CreatedBy END ELSE uc.UserName END AS CreatedByUserName,

		nUser.NotifUser AS UserName,
		nGroup.NotifGroup AS UserGroup,
		 
		scn.Comment, 
		scn.Status AS StatusValue,
		mail.body AS Body,
		CAST((CASE WHEN (EXISTS (SELECT * FROM MntAttachment WHERE RowID = scn.NotificationID AND Deleted IS NULL)) THEN 1 ELSE 0 END) AS BIT) AS HasAttachment
	FROM  
		dbo.ScnNotification AS scn LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ref ON scn.TypeID = ref.RefItemID LEFT OUTER JOIN
		dbo.MntNotification AS mnt ON scn.TypeID = mnt.NotificationID LEFT OUTER JOIN
		web.ScnWfTypeList(@lang) sw ON scn.WfTypeID = sw.WfTypeID LEFT OUTER JOIN
		web.MntTextList(@lang) AS mtStatus ON mtStatus.ItemIdx = scn.[Status] AND mtStatus.ObjectName = 'NotificationStatus' LEFT OUTER JOIN
		dbo.UsrUsers AS uc ON REPLACE(scn.CreatedBy, '@@', '') = CAST(uc.UserID AS VARCHAR(50)) LEFT OUTER JOIN
		(	SELECT ntf.NotificationID, m.Body FROM MntNotifUser ntf, MntMail m
			WHERE REPLACE(ntf.TextMessage, '@@email', '') = CAST(m.MailID AS CHAR(36)) 
			AND ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) mail ON mail.NotificationID = scn.NotificationID LEFT JOIN
		(	SELECT ntf.NotificationID, u.UserName + '|' + CAST(u.UserID as CHAR(36)) AS NotifUser
			FROM MntNotifUser ntf LEFT JOIN UsrUsers u ON ntf.UserId = u.UserId
			WHERE ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) nUser ON nUser.NotificationID = scn.NotificationID LEFT JOIN
		(	SELECT ntf.NotificationID, RTRIM(g.Name) + '|' + CAST(g.GroupID as CHAR(36)) AS NotifGroup
			FROM MntNotifUser ntf LEFT JOIN web.UsrGroupsList(@lang) g ON ntf.UserGroupID = g.GroupID
			WHERE ntf.EventTime = (SELECT MAX(ntf1.EventTime) FROM MntNotifUser ntf1 WHERE ntf1.NotificationID = ntf.NotificationID)) nGroup ON nGroup.NotificationID = scn.NotificationID
	WHERE 
		(scn.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[SurgerArresterAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[SurgerArresterAssetTypeList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		s.AmTypeSurgeArresterID,
		ht.Display AS HousingType, 
		s.LineDischargeClass, 
		s.StandardIecAnsi, 
		s.COV, 
		s.RatedVoltage, 
		s.MaxSystemVoltage,               
		s.TOVcapability, 
		s.MaxResidualVoltage, 
		s.NominalDischargeCurrent, 
		s.EnergyCapability, 
		s.ShortCircuitCapability, 
		s.ExternalInsulation, 
		s.MechanicalStrengthSSL,                
		s.LightningClassifyingCurrent, 
		s.MechanicalStrengthSCL, 
		s.Deleted, 
		s.AssetTypeID, 
		s.HousingTypeID
	FROM  
		dbo.AmTypeSurgeArrester AS s LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ht ON s.HousingTypeID = ht.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[ShortGasNotificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ShortGasNotificationList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		n.NotificationID AS MntNotificationId, 
		CASE WHEN PATINDEX ('%@@%', ISNULL(uc.UserName, n.CreatedBy)) > 0 THEN '' ELSE ISNULL(uc.UserName, n.CreatedBy) END AS CreatedBy,
		CASE WHEN PATINDEX ('%@@%', ISNULL(ISNULL(ur.UserName, g.Name), n.Responsibility)) > 0 THEN '' ELSE ISNULL(ISNULL(ur.UserName, g.Name), n.Responsibility) END AS Responsibility, 
		n.Importance AS Importance, 
		LOWER([web].[uf_getPropertyValue](n.NotificationID, 'NOT_GAS_INT_EXT')) AS RegistrationBy,
		n.DateCreated AS NotificationDate, 
		n.[Description] AS NotificationNumber,
		n.Comment,
		[web].[uf_GetPropertyValue](n.NotificationID, 'NOT_GAS_SEND_NAME') AS ReporterName,
		[web].[uf_GetPropertyValue](n.NotificationID, 'NOT_GAS_SEND_STREET') AS ReporterStreet,
		[web].[uf_GetPropertyValue](n.NotificationID, 'NOT_GAS_SEND_City') AS ReporterCity
	FROM 
		dbo.MntNotification n LEFT JOIN
		dbo.UsrUsers uc ON REPLACE(n.CreatedBy, '@@', '') = CAST(uc.UserID AS CHAR(36)) LEFT JOIN
		dbo.UsrUsers ur ON REPLACE(n.Responsibility, '@@', '') = CAST(ur.UserID AS CHAR(36)) LEFT JOIN
		web.UsrGroupsList(@lang) g ON REPLACE(n.Responsibility, '@@', '') = CAST(g.GroupID AS CHAR(36))
	WHERE 
		n.Deleted is null AND n.TypeID = '3AB312FC-AD51-4763-9A61-E2B5B87179CB'
)
GO
/****** Object:  UserDefinedFunction [web].[SheddingGroupFeedersList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[SheddingGroupFeedersList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT  
		f.FlsFeederID,
		f.FlsGroupID AS GroupID,
		fp.LocationPath AS LocationPath,
		fo.Name AS LocationName,
		lt.Name AS LocationType,
		fo.[Description] AS LocationDescription,
		ft.[Description] AS FeederType,
		f.YearAverageLoadMVA,
		f.YearAverageLoadMW,
		s.Display AS Status,
		f.FlsStatusComment
	FROM      
		dbo.FlsFeeder AS f LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS fp on f.FlsFeederID = fp.FolderId LEFT OUTER JOIN
		web.MntFolderList(@lang) AS fo on f.FlsFeederID = fo.FolderId LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS s on f.FlsStatus = s.RefItemID LEFT OUTER JOIN
		web.MntTextList(@lang) AS ft ON f.LoadSourceType = ft.ItemIdx AND ft.ObjectName = 'FeederLoadType' LEFT OUTER JOIN
		web.MntLocationTypeList(@lang) AS lt ON fo.LocationTypeID = lt.LocationTypeID 
	WHERE   
		(f.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[ScnProjectStagesList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ScnProjectStagesList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		s.ProjStageID AS ProjectStageId, 
		s.ProjectID, 
		s.ItemIndex, 
		s.StageName, 
		s.[Description], 
		s.StageNr, 
		ISNULL(u.UserName, s.Responsibility) AS Responsibility, 
		t.[Description] AS [Status]
	FROM	
		dbo.ScnProjStage AS s LEFT OUTER JOIN
		dbo.UsrUsers AS u ON REPLACE(s.Responsibility, '@@', '') = CAST(u.UserID AS CHAR(36)) LEFT OUTER JOIN
		web.MntTextList(@lang) AS t ON s.Status = t.ItemIdx AND t.ObjectName = 'ProjectStageStatus'
	WHERE 
		s.Deleted IS NULL 
)
GO
/****** Object:  UserDefinedFunction [web].[ScnProjectsBySelectedLocationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ScnProjectsBySelectedLocationList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT  
		p.ProjectID, 
		p.Name, 
		p.[Description], 
		s.[Description] AS [Status],
		t.Display AS ProjectType, 
		ISNULL(u.UserName, p.ProjectManagerName) AS ProjectManagerName,
		p.Comment,
		p.ProjectNr,
		ISNULL(r.UserName, p.Responsibility) AS Responsibility,
		m.FolderID,
		m.FolderPath AS FolderIDsPath, 
		m.LocationPath AS FolderPath
	FROM         
		dbo.ScnProject AS p LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS t ON p.ProjectType = t.RefItemID LEFT OUTER JOIN
		web.MntTextList(@lang) AS s ON p.Status = s.ItemIdx AND s.ObjectName = 'ProjectStatus' LEFT OUTER JOIN
		dbo.UsrUsers AS u ON REPLACE(p.ProjectManagerName, '@@', '') = CAST(u.UserID AS CHAR(36)) LEFT OUTER JOIN
		dbo.UsrUsers AS r ON REPLACE(p.Responsibility, '@@', '') = CAST(r.UserID AS CHAR(36)) LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS m ON p.LocationID = m.FolderID
	WHERE     
		(p.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[DiscardedAssetList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[DiscardedAssetList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT  
		a.DiscardDate,
		o.Display AS [Owner],
		a.OwnerID, 
		fm.LocationPath AS FolderPath,
		a.ParentAssetId, 
		a.Name, 
		t.Name AS AssetTypeName, 
		dv.Serial, 
		t.Manufacturer, 
		g.[Description] AS AssetGroupName, 
		d.[Description],   
		a.InternalRefNumber, 
		a.BookkeepingNumber, 
		a.SapEQUNR, 
		co.[Description] AS CreationOriginText, 
		a.Barcode, 
		a.Comment, 
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment,
		atm.HasAssetTypeAttachment,
		CAST(CASE WHEN attGroup.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAssetGroupAttachment, 
		lc.Location AS PreviousLocation,
		lc.LocationID AS PreviousLocationID,
		a.AssetId, 
		a.FolderId, 
		a.AssetTypeId, 
		t.MntGroupTypeID,
		a.LastUpdate 
	FROM
		dbo.MntAsset AS a 
		INNER JOIN web.MntAssetTypeList(@lang) AS t ON a.AssetTypeId = t.AssetTypeID 
		LEFT OUTER JOIN web.MntFolderPathList(@lang) AS fm ON a.FolderId = fm.FolderID 
		LEFT OUTER JOIN web.MntGroupTypeList(@lang) AS g ON t.MntGroupTypeID = g.MntGroupTypeID 
		LEFT OUTER JOIN web.MntAssetTypeDescriptionList(@lang) AS d ON t.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID 
		LEFT OUTER JOIN dbo.MntDevice AS dv ON a.AssetId = dv.AssetID 
		LEFT OUTER JOIN (SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON a.AssetId = att.RowID 
		LEFT OUTER JOIN (SELECT DISTINCT RowID FROM dbo.MntAttachment) AS attGroup ON t.MntGroupTypeID = attGroup.RowID 
		LEFT OUTER JOIN dbo.MntFolder AS f ON f.FolderId = fm.FolderID 
		LEFT OUTER JOIN web.AssetTypeMap AS atm ON atm.AssetTypeID = t.AssetTypeID 
		LEFT OUTER JOIN dbo.LocChange AS lc ON lc.LocChangeID = 
		(
			SELECT TOP 1  lc.LocChangeID
			FROM LocChange AS lc 
			LEFT OUTER JOIN web.MntRefItemList(@lang) AS ri ON lc.ActionID = ri.RefItemID 
			WHERE lc.Deleted IS NULL AND lc.OldAssetID = a.AssetId
			ORDER BY lc.LocChangeDate DESC
		) 
		LEFT OUTER JOIN web.MntTextList(@lang) AS co ON a.CreationOrigin = co.ItemIdx AND co.ObjectName = 'CreationOrigin'
		LEFT OUTER JOIN web.MntRefItemList(@lang) AS o ON a.OwnerID = o.RefItemID
	WHERE     
		(a.Deleted IS NULL) AND (a.DiscardDate IS NOT NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[DisconnectorAssetDeviceList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[DisconnectorAssetDeviceList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		d.AmObDisconnectorID, 
		d.AssetID, 
		d.Phase, 
		d.ConstructionTypeID, 
		ct.Display AS ConstructionType, 
		d.InsulatorTypeID, 
		it.Display AS InsulatorType, 
		d.GroundingKindID, 
		gt.Display AS GroundingType, 
		d.VnomRated, 
		d.InomRated, 
		d.FnomRated, 
		d.IpeakWithstandRated, 
		d.VlightingImpulsWithstand, 
		d.MechanialEndurance, 
		d.Vmotor, 
		d.VmotorAC, 
		d.MechanismTypeID, 
		mt.Display AS MechanismType, 
		d.MechanismMediumID, 
		mm.Display AS MechanismMedium, 
		d.TemperatureMax, 
		d.TemperatureMin, 
		d.PermissibleIce, 
		d.OpeningTime, 
		d.ClosingTime, 
		d.NumberOperatingCyles, 
		d.SerialR, 
		d.SerialS, 
		d.SerialT, 
		d.Deleted, 
		d.IshortCircuitRated_1s, 
		d.IshortCircuitRated_3s, 
		d.VpowerFreqWithstand
	FROM  
		dbo.AmObDisconnector AS d LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ct ON d.ConstructionTypeID = ct.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS it ON d.InsulatorTypeID = it.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS gt ON d.GroundingKindID = gt.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS mt ON d.MechanismTypeID = mt.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS mm ON d.MechanismMediumID = mm.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[DisconnectorAssetTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[DisconnectorAssetTypeList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		d.AmTypeDisconnectorID, 
		d.Phase, 
		ct.Display AS ConstructionType, 
		it.Display AS InsulationType, 
		gt.Display AS GroundingType, 
		d.VnomRated, 
		d.InomRated, 
		d.FnomRated, 
		d.IpeakWithstandRated, 
		d.IshortCircuitRated_1s, 
		d.IshortCircuitRated_3s, 
		d.VlightingImpulsWithstand, 
		d.VpowerFreqWithstand, 
		d.MechanialEndurance, 
		d.Vmotor, 
		d.VmotorAC, 
		mt.Display AS MechanismType, 
		mm.Display AS MechanismMedium, 
		d.TemperatureMax, 
		d.TemperatureMin, 
		d.PermissibleIce, 
		d.OpeningTime, 
		d.ClosingTime, 
		d.NumberOperatingCyles, 
		d.Deleted, 
		d.AssetTypeID, 
		d.ConstructionTypeID, 
		d.InsulatorTypeID, 
		d.GroundingKindID, 
		d.MechanismTypeID, 
		d.MechanismMediumID
	FROM
	dbo.AmTypeDisconnector AS d LEFT OUTER JOIN
	web.MntRefItemList(@lang) AS ct ON d.ConstructionTypeID = ct.RefItemID LEFT OUTER JOIN
	web.MntRefItemList(@lang) AS it ON d.InsulatorTypeID = it.RefItemID LEFT OUTER JOIN
	web.MntRefItemList(@lang) AS gt ON d.GroundingKindID = gt.RefItemID LEFT OUTER JOIN
	web.MntRefItemList(@lang) AS mt ON d.MechanismTypeID = mt.RefItemID LEFT OUTER JOIN
	web.MntRefItemList(@lang) AS mm ON d.MechanismMediumID = mm.RefItemID
)
GO
/****** Object:  UserDefinedFunction [web].[SafeLoadCalculationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[SafeLoadCalculationList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
			mf.FolderId, 
			mf.Name, -- IP refactor : ENU excluded
			mfp.LocationPath, -- IP refactor : ENU excluded
			mt.[Description] as Designation 
	FROM 
			web.MntFolderList(@language) mf INNER JOIN 
			web.MntFolderPathList(@language) mfp ON mf.FolderId = mfp.FolderID INNER JOIN 
			dbo.MntLocationType mlt ON mf.LocationTypeID = mlt.LocationTypeID INNER JOIN 
			web.MntTextList(@language) mt ON mt.ItemIdx = mlt.Designation
	WHERE 
			mt.ObjectName LIKE '%LocationDesignation%' AND 
			mlt.Designation = 1
)
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayParameterValueVerificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[FDCRelayParameterValueVerificationList] (@language SMALLINT,@LocationId UNIQUEIDENTIFIER) RETURNS TABLE AS

RETURN
(
SELECT 
		rpl.[ParameterValueID],
		rpl.[RelayParameterID],
		rpl.[AssetID],
		rpl.[RecordID],
		rt.[RelayName] ,
		rpl.[RelayParameterName] AS [Name],
		rpl.[DataType] AS [Unit],
        rpl.[ParameterValue] AS [Value],
        rpl.[RelayParameterComment] AS [Comment],
        rpv.[CreationDate],
        rpv.[CreatedByLogin],
        rpv.[CreatedOnMachine],
        rpv.[IpsUserNameCreated],
        rpv.[SyncStatus],
        rpv.[FDCSyncLogID],
        rpv.[ExportStatus],
        rpv.[FDCExportLogID],
        rpv.[RelayTypeId],
        rpv.[FDCVerificationID],
        rpv.[FDCVerificationState],
		fdad.[LocationId],
		fdad.[AssetName],
		CASE WHEN (SELECT TOP 1 RecordId FROM [web].[FDCError]  WHERE ObjectId= rpv.ParameterValueID ) IS NULL THEN 0 ELSE 1 END AS HasError

	FROM 
		(SELECT  
			ad.AssetId,
			ad.AssetName,
			ad.AssetTypeId,
			ad.LocationId 
		FROM web.FDCAssetData ad INNER JOIN 
			(SELECT
				AssetId,
				MAX(CreationDate) AS CreationDate 
			FROM web.FDCAssetData 
			WHERE [FDCExportLogID] IS NULL AND Deleted IS NULL
			GROUP BY  AssetId
			) AS atd ON ad.AssetId=atd.AssetId AND ad.CreationDate=atd.CreationDate
		) AS fdad CROSS APPLY 
		[web].[FDCRelayParametersList] (@language,fdad.AssetTypeId,fdad.AssetId) rpl INNER JOIN 
		[web].[FDCRelayType] rt ON rpl.RelayTypeID=	rt.RelayTypeID	INNER JOIN 
		[web].FDCRelayParameterValue rpv ON rpl.ParameterValueID=rpv.ParameterValueID
		WHERE rpl.ParameterValueID IS NOT NULL
		AND fdad.[LocationId] IN (SELECT [FolderID] FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' )


		UNION

		
	SELECT 
		rpl.[ParameterValueID],
		rpl.[RelayParameterID],
		rpl.[AssetID],
		rpl.[RecordID],
		rt.[RelayName] ,
		rpl.[RelayParameterName] AS [Name],
		rpl.[DataType] AS [Unit],
        rpl.[ParameterValue] AS [Value],
        rpl.[RelayParameterComment] AS [Comment],
        rpv.[CreationDate],
        rpv.[CreatedByLogin],
        rpv.[CreatedOnMachine],
        rpv.[IpsUserNameCreated],
        rpv.[SyncStatus],
        rpv.[FDCSyncLogID],
        rpv.[ExportStatus],
        rpv.[FDCExportLogID],
        rpv.[RelayTypeId],
        rpv.[FDCVerificationID],
        rpv.[FDCVerificationState],
		fdad.[LocationId],
		fdad.[AssetName],
		CASE WHEN (SELECT TOP 1 RecordId FROM [web].[FDCError]  WHERE ObjectId= rpv.ParameterValueID ) IS NULL THEN 0 ELSE 1 END AS HasError
	FROM 
		(SELECT  
			ad.AssetId,
			ad.AssetName,
			ad.AssetTypeId,
			ad.LocationId 
		FROM web.FDCAssetData ad INNER JOIN 
			(SELECT
				AssetId,
				MAX(CreationDate) AS CreationDate 
			FROM web.FDCAssetData 
			WHERE [FDCExportLogID] IS NULL 
			GROUP BY  AssetId
			) AS atd ON ad.AssetId=atd.AssetId AND ad.CreationDate=atd.CreationDate
		) AS fdad CROSS APPLY 
		[web].[FDCRelayParametersList] (@language,fdad.AssetTypeId,fdad.AssetId) rpl INNER JOIN 
		[dbo].[RelayType] rt ON rpl.RelayTypeID=rt.RelayTypeID	INNER JOIN 
		[web].FDCRelayParameterValue rpv ON rpl.ParameterValueID=rpv.ParameterValueID
		WHERE rpl.ParameterValueID IS NOT NULL
		AND fdad.[LocationId] IN (SELECT [FolderID] FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' )


) 
/*
ALTER FUNCTION [web].[FDCRelayParameterValueVerificationList] (@language SMALLINT) RETURNS TABLE AS

RETURN
(
SELECT 
		fpv.[ParameterValueID]
        ,fpv.[RelayParameterID]
        ,fpv.[AssetID]
		,fpv.[RecordID]
		,pt.[PatternName] AS [RelayName]
		,pml.[ParamDesc] AS [Name]
		,pml.[DataType] AS [Unit]
        ,fpv.[Value]
        ,fpv.[Comment]
        ,fpv.[CreationDate]
        ,fpv.[CreatedByLogin]
        ,fpv.[CreatedOnMachine]
        ,fpv.[IpsUserNameCreated]
        ,fpv.[SyncStatus]
        ,fpv.[FDCSyncLogID]
        ,fpv.[ExportStatus]
        ,fpv.[FDCExportLogID]
        ,fpv.[RelayTypeId]
        ,fpv.[FDCVerificationID]
        ,fpv.[FDCVerificationState]
		,fad.[LocationId]
		,fad.[AssetName]
FROM web.RelParModelList(0) pml INNER JOIN 
(SELECT RelayParameterID,MAX(CreationDate)AS CreationDate FROM  [web].[FDCRelayParameterValue] GROUP BY RelayParameterID )  tpv
ON pml.RelParModelID = tpv.RelayParameterID
INNER JOIN [web].[FDCRelayParameterValue] fpv ON fpv.CreationDate=tpv.CreationDate AND fpv.RelayParameterID=tpv.RelayParameterID INNER JOIN
(
	 SELECT ad.AssetId, ad.LocationId, ad.AssetName,ad.CreationDate
	 FROM [web].[FDCAssetData] ad
	 WHERE  ad.CreationDate = (SELECT MAX([CreationDate]) FROM [web].[FDCAssetData] WHERE [AssetId]=ad.[AssetId])
) fad  ON fpv.AssetID=fad.AssetId  INNER JOIN
[dbo].[RelParPattern] pt ON pml.RelParPatternId=pt.RelParPatternId
WHERE  fpv.[FDCExportLogID] IS NULL
UNION 
SELECT
		rpl.[ParameterValueID]
        ,rpl.[RelayParameterID]
        ,rpl.[AssetID]
		,rpl.[RecordID]
		,rt.[RelayName] AS [RelayName]
		,rpl.[RelayParameterName] AS [Name]
		,rpl.[Unit]
        ,rpl.[ParameterValue] AS [Value]
        ,rpl.[Comment]
        ,rpl.[CreationDate]
        ,rpl.[CreatedByLogin]
        ,rpl.[CreatedOnMachine]
        ,rpl.[IpsUserNameCreated]
        ,rpl.[SyncStatus]
        ,rpl.[FDCSyncLogID]
        ,rpl.[ExportStatus]
        ,rpl.[FDCExportLogID]
        ,rpl.[RelayTypeId]
        ,rpl.[FDCVerificationID]
        ,rpl.[FDCVerificationState]
		,fad.[LocationId]
		,fad.[AssetName]

 FROM (SELECT
    rp.RelayParameterID,
    pv.ParameterValueID,
	rt.RelayTypeID,
    pv.AssetID,
	rp.Name AS RelayParameterName,
	pv.Value AS ParameterValue,
    rp.Unit,
	pv.RecordID,
	pv.Comment,
	pv.CreationDate,
	pv.CreatedByLogin,
	pv.CreatedOnMachine,
	pv.IpsUserNameCreated,
	pv.SyncStatus,
	pv.FDCSyncLogID,
	pv.ExportStatus,
	pv.FDCExportLogID,
	pv.FDCVerificationID,
	pv.FDCVerificationState
FROM  
	web.FDCRelayType AS rt JOIN
    web.FDCRelayParameter AS rp ON rt.RelayTypeID = rp.RelayTypeID LEFT OUTER JOIN
	-- dusan added
	(
		select rpv1.* from web.FDCRelayParameterValue rpv1 join 
		(
		  select distinct v.RelayParameterID, v.assetID, max(v.CreationDate) CreationDate  
		  from web.FDCRelayParameterValue v
		  WHERE  v.[FDCExportLogID] IS NULL
		  group by v.RelayParameterID,assetID
		)
		rpv2 on rpv1.CreationDate=rpv2.CreationDate and rpv1.RelayParameterID=rpv2.RelayParameterID
		--order by CreationDate desc
		
	  ) as pv  on rp.RelayParameterID = pv.RelayParameterID) rpl INNER JOIN 
(SELECT RelayParameterID,MAX(CreationDate)AS CreationDate FROM  [web].[FDCRelayParameterValue] GROUP BY RelayParameterID )  tpv
	ON rpl.RelayParameterID = tpv.RelayParameterID INNER JOIN 

(
	 SELECT ad.AssetId, ad.LocationId, ad.AssetName,ad.CreationDate
	 FROM [web].[FDCAssetData] ad
	 WHERE  ad.CreationDate = (SELECT MAX([CreationDate]) FROM [web].[FDCAssetData] WHERE [AssetId]=ad.[AssetId])
) fad  ON rpl.AssetID=fad.AssetId INNER JOIN 
[web].[FDCRelayType] rt ON rpl.RelayTypeID=rt.RelayTypeID
UNION
		SELECT 
		rpv.ParameterValueID,
		rpv.RelayParameterID ,
		rpv.AssetID ,
		rpv.RecordID,
		rt.RelayName,
		rpl.RelayParameterName AS Name,
		rpl.Unit,
		rpv.Value,
		rpv.Comment,
		rpv.CreationDate,
		rpv.CreatedByLogin,
		rpv.CreatedOnMachine,
		rpv.IpsUserNameCreated,
		rpv.SyncStatus,
		rpv.FDCSyncLogID,
		rpv.ExportStatus,
		rpv.FDCExportLogID,
		rpv.RelayTypeId,
		rpv.FDCVerificationID,
		rpv.FDCVerificationState,
		ad.LocationId,
		ad.AssetName
	FROM web.FDCRelayParameterValue  rpv INNER JOIN 
		( SELECT DISTINCT v.RelayParameterID, v.assetID, MAX(v.CreationDate) CreationDate  
		  FROM web.FDCRelayParameterValue v WHERE v.FDCExportLogID IS NULL
		  GROUP BY v.RelayParameterID,assetID)rpv1 ON rpv.CreationDate=rpv1.CreationDate and rpv.RelayParameterID=rpv1.RelayParameterID INNER JOIN 
		(SELECT MAX([CreationDate])AS [CreationDate],[AssetId] FROM [web].[FDCAssetData] WHERE [FDCExportLogID] IS NULL  GROUP BY [AssetId] )mad ON  mad.[AssetId]=rpv.[AssetId] INNER JOIN 
	web.FDCAssetData ad ON rpv.AssetID=ad.AssetId AND ad.CreationDate=mad.CreationDate INNER JOIN 
	[web].[FDCRelayParametersList] (0) rpl  ON ad.AssetId=rpl.AssetID AND ad.AssetTypeId=rpl.AssetTypeID AND rpv.RelayParameterID=rpl.RelayParameterID  INNER JOIN 
	dbo.AmTypeRelayModel am ON rpl.RelayTypeID=am.RelayTypeID and am.AssetTypeID=ad.AssetTypeId INNER JOIN 
	dbo.RelayType rt on am.RelayTypeID=rt.RelayTypeID

) 
*/
GO
/****** Object:  UserDefinedFunction [web].[MntPropDefList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntPropDefList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [MntPropDefID]
		,[Name]
		,[DefaultValue]
		,[TypeID]
		,[ItemIndex]
		,[Deleted]
		,[MntPropGroupID]
		,[UserDefined]
		,[Unit]
		,[MinValue]
		,[MaxValue]
		,[ValueType]
		,[ValueTypeExt]
		,[HasFilter]
		,[HasColumn]
		,[Display]
		,CASE WHEN @lang = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
			 WHEN @lang = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
			 WHEN @lang = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS DisplayLocalised
		,[Description]
		,CASE WHEN @lang = 0 THEN COALESCE(DescriptionENU, DescriptionA, DescriptionB) 
			 WHEN @lang = 1 THEN COALESCE(DescriptionA, DescriptionENU, DescriptionB) 
			 WHEN @lang = 2 THEN COALESCE(DescriptionB, DescriptionENU, DescriptionA) END AS DescriptionLocalised
		,[TypeDescriptorID]
		,[FormulaType]
		,[FormulaCode]
		,[Enabled]
	FROM 
		[dbo].[MntPropDef]
)
GO
/****** Object:  UserDefinedFunction [web].[PropertyDefinitionList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[PropertyDefinitionList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		d.[MntPropDefID],
		d.[Name],
		d.[DefaultValue],
		d.[TypeID],
		d.[ItemIndex],
		d.[Deleted],
		d.[MntPropGroupID],
		d.[UserDefined],
		d.[Unit],
		d.[MinValue],
		d.[MaxValue],
		d.[ValueType],
		d.[ValueTypeExt],
		d.[HasFilter],
		d.[HasColumn],
		d.[Display],
		d.[DisplayLocalised],
		d.[Description],
		d.[DescriptionLocalised],
		d.[TypeDescriptorID],
		d.[FormulaType],
		d.[FormulaCode],
		d.[Enabled],
		t.Description AS RestrictionName,
		g.GroupID AS RestrictedGroupID,
		g.Name AS RestrictedGroup
	FROM 
		[web].[MntPropDefList](@lang) AS d LEFT OUTER JOIN
		[dbo].[UsrInvisibleObjects] AS i ON d.MntPropDefID = i.ObjectID LEFT OUTER JOIN
		[web].[UsrGroupsList](@lang) AS g on i.GroupID = g.GroupID LEFT OUTER JOIN
		[web].[MntTextList](@lang) AS t on i.TypeID = t.ItemId
)

GO
/****** Object:  UserDefinedFunction [web].[RepairsList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RepairsList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		r.RprRepairID,
		a.AssetId,
		r.RepairStatusID,
		r.RprReasonID AS RepairReasonID,
		r.RprTypeID AS RepairTypeID,
		r.RepairLocation,
		r.RepairService,
		r.DateOpen,
		r.DateSent,
		r.DateRepairStarted,
		r.DateRepairFinished,
		r.DateRelocated,
		r.DateReceived,
		r.DateCleared,
		fm.LocationPath AS FolderPath, 
		a.Name,
		r.ReferenceID,
		s.[Description] AS RepairStatus,
		rt.Display AS RepairType, 
		r.Responsibility, 
		r.Assessment,
		r.AssessComment,
		r.EstimatedCost,
		r.RealCost,
		r.CurrencyType,
		rr.Display AS RepairReason,
		r.Comment, 
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment,t.Name AS AssetTypeName,
		g.[Description] AS AssetGroupName,
		t.AssetTypeID,
		g.MntGroupTypeID,
		atm.AssetTypeIDsPath
	FROM      
		dbo.RprRepair AS r INNER JOIN
		dbo.MntAsset AS a on r.TestObjectID = a.AssetId INNER JOIN
		dbo.MntAssetType AS t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS fm ON a.FolderId = fm.FolderID LEFT OUTER JOIN
		web.MntGroupTypeList(@lang) AS g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
		web.MntTextList(@lang) AS s ON r.RepairStatusID = s.ItemId LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS rt ON r.RprTypeID = rt.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS rr ON r.RprReasonID = rr.RefItemID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON r.RprRepairID = att.RowID LEFT OUTER JOIN
		web.AssetTypeMap AS atm ON atm.AssetTypeID = a.AssetTypeID LEFT OUTER JOIN
		dbo.MntFolder AS f ON f.FolderId = fm.FolderID
	WHERE    
	   (r.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[AssetWorkingList_3]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[AssetWorkingList_3](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
--select * from web.AssetWorking_Search
       SELECT
              h.AlertClassIndex AS HealthIndex,
              a.AssetId,
              a.FolderId,
              o.Display AS Owner,
              a.OwnerID,
              fm.LocationPath AS Location,
              a.Name,
              t.Name AS AssetTypeName,
              dv.Serial as SerialNumber,
              t.Manufacturer,
              g.[Description] AS AssetGroupName,
              d.[Description], 
              a.InternalRefNumber,
              a.SapEQUNR,
              a.CreationOrigin,
              a.Barcode,
              a.Comment,
              t.MntGroupTypeID as AssetGroupID, 
              a.BookkeepingNumber as InventoryNumber,
              CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment, 
              atm.HasAssetTypeAttachment, 
              CAST(CASE WHEN attGroup.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAssetGroupAttachment, 
              a.AssetTypeId,
              f.LocationTypeID,
              t.MntAssetTypeDescriptionID as AssetTypeDescriptionID, 
              t.MntTechnologyID as TechnologyID,
              fm.FolderPath AS LocationPathIDs,
              a.CreationDate,
              a.GPS_Latitude,
              a.GPS_Longitude,
              a.ParentAssetId,
              atm.AssetTypeIDsPath, 
              co.[Description] AS CreationOriginText, 
              a.ExcludedFromSAP, 
              a.DiscardDate,
              (SELECT COUNT(*) FROM MntNotification WHERE SourceObjectID = a.AssetId AND Deleted IS NULL) AS NotCount,
              pv.PropValue AS SubstationShortName,
              pv1.PropValue AS CB_NO
       FROM
         (
                     SELECT 
                           assetid,
                           folderid,
                           assettypeid,
                           creationorigin,
                           ownerid,
                           deleted,
                           creationdate,
                           Name,
                           InternalRefNumber,
                           sapEqunr,
                           comment,
                           barcode,
                           bookkeepingnumber,
                           gps_latitude,
                           gps_longitude,
                           parentAssetid,
                           excludedfromSap,
                           discardDate
                     FROM
                           dbo.MntAsset 
              ) a INNER JOIN
              (SELECT  folderId,folderpath,LocationPathENU as LocationPath FROM dbo.MntFolderPath) fm ON a.FolderID = fm.FolderID INNER JOIN
              (SELECT MntGroupTypeID, MntAssetTypeDescriptionID, AssetTypeID,Name,Manufacturer,MntTechnologyID FROM web.MntAssetTypeList(@language) ) t ON a.AssetTypeId = t.AssetTypeID LEFT OUTER JOIN
              (SELECT MntGroupTypeID,[description] FROM web.MntGroupTypeList(@language)) g ON t.MntGroupTypeID = g.MntGroupTypeID LEFT OUTER JOIN
              (SELECT [description],MntAssetTypeDescriptionID FROM web.MntAssetTypeDescriptionList(@language))  d ON t.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID LEFT OUTER JOIN
              (SELECT assetid,serial FROM dbo.MntDevice ) dv ON a.AssetId = dv.AssetID LEFT OUTER JOIN
              (SELECT DISTINCT RowID FROM dbo.MntAttachment) att ON a.AssetId = att.RowID LEFT OUTER JOIN
              (SELECT DISTINCT RowID FROM dbo.MntAttachment) attGroup ON t.MntGroupTypeID = attGroup.RowID LEFT OUTER JOIN
              (SELECT fd.folderid,fd.deleted,fd.LocationTypeID, fd.StationID, fd.FeederID,S.LocationTypeID AS StationTypeID FROM dbo.MntFolder fd LEFT JOIN dbo.MntFolder s ON fd.StationID=s.FolderId) f ON f.FolderId = fm.FolderID LEFT OUTER JOIN
              (SELECT assettypeid,HasAssetTypeAttachment,AssetTypeIDsPath FROM web.AssetTypeMap ) atm ON atm.AssetTypeID = t.AssetTypeID LEFT OUTER JOIN
              (SELECT itemidx, objectname, [Description] FROM web.MntTextList(@language)) co ON a.CreationOrigin = co.ItemIdx AND co.ObjectName = 'CreationOrigin' LEFT OUTER JOIN
              (SELECT refitemid,display FROM web.MntRefItemList(@language))  o ON a.OwnerID = o.RefItemID LEFT JOIN
              dbo.CmHealthIndex h ON a.AssetID = h.HealthIndexID LEFT JOIN 
              (SELECT PropValue, ObjectID,pd.TypeID FROM dbo.MntPropValue p INNER JOIN MntPropDef pd ON p.MntPropDefID=pd.MntPropDefID AND pd.Deleted IS NULL AND pd.[Name] ='ShortName') pv ON f.StationID = pv.ObjectID  AND pv.TypeID=f.StationTypeID LEFT JOIN
              (SELECT PropValue, ObjectID FROM dbo.MntPropValue pv INNER JOIN dbo.MntPropDef pd ON pv.MntPropDefID = pd.MntPropDefID where name = 'TNB_CB_NO') pv1 ON f.FeederID = pv1.ObjectID  

       WHERE      
              (a.Deleted IS NULL) AND (f.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[AssetSearch]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[AssetSearch](@searchCriteria nvarchar(50))
RETURNS TABLE
AS

RETURN
(
SELECT  folderId,assetid 
FROM 
(
-- owner
SELECT  a.FolderId, a.AssetId
FROM MntAsset a INNER JOIN web.MntRefItemList(0) ri
ON a.[OwnerID] = ri.RefItemID  
WHERE ri.Display LIKE '%'+@searchCriteria+'%'

UNION ALL  

-- Location
SELECT  a.FolderId, a.AssetId
FROM MntAsset a INNER JOIN MntFolderPath fp
ON a.folderid = fp.folderid  
where fp.LocationPathENU LIKE '%'+@searchCriteria+'%'
UNION ALL  
-- Name
select  a.FolderId, a.AssetId
from MntAsset a where a.name LIKE '%'+@searchCriteria+'%'
UNION ALL  
-- AssetTypeName
select  a.FolderId, a.AssetId
from MntAsset a INNER JOIN web.assettypeList(0) fp
on a.assettypeId = fp.AssetTypeid
where fp.Name LIKE '%'+@searchCriteria+'%'
UNION ALL  
--Serial
select 	a.FolderId, a.AssetId
from MntAsset a INNER JOIN dbo.mntdevice fp on a.AssetId = fp.AssetID
where fp.Serial LIKE '%'+@searchCriteria+'%'
UNION ALL  
-- Manufacturer
select  a.FolderId, a.AssetId
from MntAsset a INNER JOIN web.assettypeList(0) fp
on a.assettypeId = fp.AssetTypeid
where fp.Manufacturer LIKE '%'+@searchCriteria+'%'
UNION ALL  
-- AssetGroupName
select  a.FolderId, a.AssetId
from MntAsset a INNER JOIN web.assettypeList(0) fp INNER JOIN web.MntGroupTypeList(0) AS g ON fp.MntGroupTypeID = g.MntGroupTypeID
on a.assettypeId = fp.AssetTypeid
where g.[Description] like '%'+@searchCriteria+'%'
UNION ALL  
-- [Description]
select  a.FolderId, a.AssetId
from MntAsset a INNER JOIN web.assettypeList(0) fp INNER JOIN web.MntAssetTypeDescriptionList(0) AS d ON fp.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID
on a.assettypeId = fp.AssetTypeid
where d.[Description] like '%'+@searchCriteria+'%'
 UNION ALL   
 --InternalRefNumber
select  a.FolderId, a.AssetId
from MntAsset a where a.InternalRefNumber like '%'+@searchCriteria+'%') A
group by FolderId, assetid
)
GO
/****** Object:  UserDefinedFunction [web].[AssetSearchList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[AssetSearchList](@searchCriteria nvarchar(50))
RETURNS TABLE
AS

RETURN
(
SELECT  folderId,assetid 
FROM 
(
-- owner
	SELECT  a.FolderId, a.AssetId
	FROM MntAsset a INNER JOIN web.MntRefItemList(0) ri
	ON a.[OwnerID] = ri.RefItemID  
	WHERE ri.Display LIKE '%'+@searchCriteria+'%'

	UNION ALL  

	-- Location
	SELECT  a.FolderId, a.AssetId
	FROM MntAsset a INNER JOIN MntFolderPath fp
	ON a.folderid = fp.folderid  
	where fp.LocationPathENU LIKE '%'+@searchCriteria+'%'
	UNION ALL  
	-- Name
	select  a.FolderId, a.AssetId
	from MntAsset a where a.name LIKE '%'+@searchCriteria+'%'
	UNION ALL  
	-- AssetTypeName
	select  a.FolderId, a.AssetId
	from MntAsset a INNER JOIN web.assettypeList(0) fp
	on a.assettypeId = fp.AssetTypeid
	where fp.Name LIKE '%'+@searchCriteria+'%'
	UNION ALL  
	--Serial
	select 	a.FolderId, a.AssetId
	from MntAsset a INNER JOIN dbo.mntdevice fp on a.AssetId = fp.AssetID
	where fp.Serial LIKE '%'+@searchCriteria+'%'
	UNION ALL  
	-- Manufacturer
	select  a.FolderId, a.AssetId
	from MntAsset a INNER JOIN web.assettypeList(0) fp
	on a.assettypeId = fp.AssetTypeid
	where fp.Manufacturer LIKE '%'+@searchCriteria+'%'
	UNION ALL  
	-- AssetGroupName
	select  a.FolderId, a.AssetId
	from MntAsset a INNER JOIN web.assettypeList(0) fp INNER JOIN web.MntGroupTypeList(0) AS g ON fp.MntGroupTypeID = g.MntGroupTypeID
	on a.assettypeId = fp.AssetTypeid
	where g.[Description] like '%'+@searchCriteria+'%'
	UNION ALL  
	-- [Description]
	select  a.FolderId, a.AssetId
	from MntAsset a INNER JOIN web.assettypeList(0) fp INNER JOIN web.MntAssetTypeDescriptionList(0) AS d ON fp.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID
	on a.assettypeId = fp.AssetTypeid
	where d.[Description] like '%'+@searchCriteria+'%'
	UNION ALL   
	 --InternalRefNumber
	select  a.FolderId, a.AssetId
	from MntAsset a where a.InternalRefNumber like '%'+@searchCriteria+'%'
	UNION ALL   
	 --SapEqunr
	select  a.FolderId, a.AssetId
	from MntAsset a where a.SapEQUNR like '%'+@searchCriteria+'%'
	UNION ALL   
	 --BookkeepingNumber
	select  a.FolderId, a.AssetId
	from MntAsset a where a.BookkeepingNumber like '%'+@searchCriteria+'%'

	UNION ALL   
	 --ProjectID
	select  a.FolderId, a.AssetId
	from MntAsset a INNER JOIN MntFolder f on a.FolderId = f.FolderId INNER JOIN (SELECT ProjectID, AssetID FROM web.AipNeed WHERE LEN(ProjectID) > 0) n ON a.AssetId = n.AssetID
	where ProjectID like '%'+@searchCriteria+'%'

	UNION ALL   
	 --ProjectID
	select  a.FolderId, a.AssetId
	from MntAsset a INNER JOIN MntFolder f on a.FolderId = f.FolderId INNER JOIN (SELECT ProjectID, FolderID FROM web.AipNeed WHERE LEN(ProjectID) > 0) n ON f.FolderId = n.FolderID
	where ProjectID like '%'+@searchCriteria+'%'
) A
group by FolderId, assetid
)
GO
/****** Object:  UserDefinedFunction [web].[AssignedAssetsLinearModelList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[AssignedAssetsLinearModelList](@OhlID UNIQUEIDENTIFIER, @language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT
		a.AssetID,
		h.AlertClassIndex AS HealthIndex,
		a.AssetTypeID,
		at.MntGroupTypeID,
		a.FolderID,
		f.LocationTypeID,
		a.ParentAssetId,
		a.OwnerID,
		o.Display AS Owner,
		fm.LocationPath AS LocationPanth,
		fm.FolderPath AS FolderPath,
		a.Name,
		at.Name AS AssetTypeName,
		dv.Serial,
		at.Manufacturer,
		gt.[Description] AS AssetGroupName, 
		d.[Description],
		t.Display AS Technology,
		a.InternalRefNumber,
		a.BookkeepingNumber,
		a.SapEQUNR,
		a.CreationDate,
		co.[Description] AS CreationOriginText, 
		a.Barcode,
		a.Comment,
		(SELECT COUNT(*) FROM MntNotification WHERE SourceObjectID = a.AssetId AND Deleted IS NULL) AS NotCount,
		CASE 
			WHEN a.DiscardDate IS NOT NULL THEN 1
			ELSE 0
		END AS IsDiscarded
	FROM
	    AmParentPoint AS pp
		JOIN AmPoint AS p ON p.PointID = pp.PointID
		JOIN MntRefItem AS pt ON pt.RefItemID = p.PointType
		JOIN MntAsset AS a ON a.AssetId = p.ExternalLinkID
		INNER JOIN web.MntAssetTypeList(@language) AS at ON a.AssetTypeId = at.AssetTypeID 
		LEFT OUTER JOIN web.MntFolderPathList(@language) AS fm ON a.FolderId = fm.FolderID 
		LEFT OUTER JOIN web.MntGroupTypeList(@language) AS gt ON at.MntGroupTypeID = gt.MntGroupTypeID 
		LEFT OUTER JOIN web.MntAssetTypeDescriptionList(@language) AS d ON at.MntAssetTypeDescriptionID = d.MntAssetTypeDescriptionID 
		LEFT OUTER JOIN dbo.MntDevice AS dv ON a.AssetId = dv.AssetID 
		LEFT OUTER JOIN (SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON a.AssetId = att.RowID 
		LEFT OUTER JOIN (SELECT DISTINCT RowID FROM dbo.MntAttachment) AS attGroup ON at.MntGroupTypeID = attGroup.RowID 
		LEFT OUTER JOIN web.MntFolderList(@language) AS f ON f.FolderId = fm.FolderID 
		LEFT OUTER JOIN web.AssetTypeMap AS atm ON atm.AssetTypeID = at.AssetTypeID 
		LEFT OUTER JOIN web.MntTextList(@language) AS co ON a.CreationOrigin = co.ItemIdx AND co.ObjectName = 'CreationOrigin' 
		LEFT OUTER JOIN web.MntRefItemList(@language) AS o ON a.OwnerID = o.RefItemID AND o.TypeID = 'C12CB81A-D3C6-E211-ABCA-E06995AC567B'
		LEFT OUTER JOIN web.MntTechnologyList(@language) AS t ON at.MntTechnologyID = t.MntTechnologyID LEFT JOIN
		dbo.CmHealthIndex h ON a.AssetID = h.HealthIndexID
	WHERE     
		a.Deleted IS NULL 
		AND f.Deleted IS NULL
		AND d.Deleted IS NULL
		AND pt.ShortName = 'Pylon/Pole'
		AND pp.ParentID = @OhlID
)

					
GO
/****** Object:  UserDefinedFunction [web].[RelayAsmtList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelayAsmtList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [RelayAsmtID]
		,[Sort]
		,[Value]
		,CASE WHEN @language = 0 THEN COALESCE(TextENU, TextA, TextB) 
			 WHEN @language = 1 THEN COALESCE(TextA, TextENU, TextB) 
			 WHEN @language = 2 THEN COALESCE(TextB, TextENU, TextA) END AS [Text]
	FROM 
		[dbo].[RelayAsmt]
)
GO
/****** Object:  UserDefinedFunction [web].[RelayTestingResultList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelayTestingResultList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		--TOP 100 Percent  -- IP refactor:  why order in view??
		tr.RelTestResID,
		tr.AssetID,
		tr.TaskID,
		tr.ParentID,
		tr.ParentTable,
		tr.DateTest,
		tr.Assessment,
		tr.Responsibility,
		tr.[Description],
		tr.Comment,
		tr.IpsUserName,
		tr.LoginName,
		tr.MachineName,
		tr.DateLastUpdate,
		CASE WHEN (tr.TaskID IS NULL) THEN CONVERT(bit, 0) ELSE CONVERT(bit, 1) END AS TaskFlag,
		a.[Owner],
		f.LocationPath,
		a.Name AS AssetName,
		t.Manufacturer,
		t.Name AS AssetTypeName,
		td.[Description] AS AssetTypeDesc,
		rs.DateSetting,
		rs.DateInService,
		rs.DateSiteSettingCreated,
		rs.SRI,
		ps.RelaySettingID,
		ps.SetName,
		ra.[Text] AS TextAsmt,
		st.TypeName AS SettingTypeName,
		ss.StatusName AS SettingStatusName

	FROM 
		dbo.RelTestRes tr LEFT OUTER JOIN 
		dbo.MntAsset a ON tr.AssetID = a.AssetID LEFT OUTER JOIN 
		web.MntFolderPathList(@lang) f ON a.FolderId = f.FolderId LEFT OUTER JOIN 
		web.MntAssetTypeList(@lang) t ON a.AssetTypeID = t.AssetTypeID	LEFT OUTER JOIN 
		web.MntAssetTypeDescriptionList(@lang) td ON t.MntAssetTypeDescriptionID = td.MntAssetTypeDescriptionID LEFT OUTER JOIN 
		dbo.RelayParamSet ps ON tr.ParentID = ps.RelayParamSetID LEFT OUTER JOIN 
		dbo.RelaySetting rs ON ps.RelaySettingID = rs.RelaySettingID LEFT OUTER JOIN 
		web.RelayAsmtList(@lang) ra ON tr.Assessment = ra.Value LEFT OUTER JOIN 
		web.RelaySettingTypeList(@lang) st ON rs.RelaySettingTypeID = st.RelaySettingTypeID LEFT OUTER JOIN 
		web.RelaySettingStatusList(@lang) ss ON rs.RelaySettingStatusID = ss.RelaySettingStatusID
	WHERE
		(tr.Deleted IS NULL) AND (a.DiscardDate IS NULL)

	-- IP refactor:  why order in view??
	--ORDER BY Owner, LocationPath, AssetName, DateSetting DESC, SetName, DateTest DESC

)
GO
/****** Object:  UserDefinedFunction [web].[ExecuteGetLocationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ExecuteGetLocationList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		mntFolder.FolderId AS LocationID, 
		att.RowID, 
		folderMap.LocationPath AS FolderPath, 
		mntFolder.Name AS Name, 
		locationType.Name AS LocationType, 
		locationType.LocationTypeID, 
		mntFolder.[Description], 
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment,
		mntFolder.SapTPLNR, 
		mntFolder.CreationDate, 
		mntFolder.CreationOrigin, 
		creationorigin.[Description] AS CreationOriginText, 
		designation.[Description] AS DesignationDescription, 
		designation.[ItemIdx] AS Designation, 
		mntFolder.Deleted, 
		locationType.Deleted AS locationDeleted, 
		folderMap.FolderPath AS FolderIDsPath
	FROM
		web.MntFolderList(@lang) AS mntFolder LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS folderMap ON mntFolder.FolderId = folderMap.FolderID LEFT OUTER JOIN
		web.MntLocationTypeList(@lang) AS locationType ON mntFolder.LocationTypeID = locationType.LocationTypeID LEFT OUTER JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment WHERE Deleted IS NULL) AS att ON mntFolder.FolderId = att.RowID LEFT OUTER JOIN
		web.MntTextList(@lang) AS creationorigin ON mntFolder.CreationOrigin = creationorigin.ItemIdx AND creationorigin.ObjectName = 'CreationOrigin' LEFT OUTER JOIN
		web.MntTextList(@lang) AS designation ON locationType.Designation = designation.ItemIdx AND designation.ObjectName = 'LocationDesignation'
	WHERE
		(mntFolder.Deleted IS NULL) AND (locationType.Deleted IS NULL) AND (mntFolder.Type IS NULL OR (mntFolder.Type IS NOT NULL AND mntFolder.Type NOT IN (1, 2)))
)
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingRequestList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[RelaySettingRequestList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		rq.RelSetReqID, 
		rq.GlobSetReqID,
		rq.AssetID, 
		fp.LocationPath AS AssetFolderPath, 
		[web].[uf_ActionLocationPath](rq.LocationID, a.FolderId, @lang) AS Location,--only for showing Location in Grid
		fp.FolderPath,
		at.Manufacturer, 
		at.Name AS AssetType,  --- IP refactor:  ENU excluded  and  renamed (NameENU) to AssetType
		a.Name, 
		dv.Serial,
		rq.SettingID, 
		rs.DateSetting,
		rq.ObjectName, 
		rq.SRI,
		rq.SRIIndex,
		gr.GlobalSRI, 
		rq.DateCreated, 
		rq.DateCanceled, 
		rq.DateStandby, 
		rq.DateRefused, 
		rq.DateClosed,
		rq.UserCreated, 
		rq.UserCanceled, 
		rq.UserStandby, 
		rq.UserRefused, 
		rq.UserClosed,

		rq.Commissioner AS RSRCommissioner,
		CASE WHEN PATINDEX ('%@@%', ISNULL(uc.UserName, rq.Commissioner)) > 0 THEN '' ELSE ISNULL(uc.UserName, rq.Commissioner) END AS CommissionerName,	 
		rq.Setter AS RSRSetter,
		CASE WHEN PATINDEX ('%@@%', ISNULL(us.UserName, rq.Setter)) > 0 THEN '' ELSE ISNULL(us.UserName, rq.Setter) END AS SetterName,		 
		gr.Commissioner AS GSRCommissioner, 
		CASE WHEN PATINDEX ('%@@%', ISNULL(ugc.UserName, gr.Commissioner)) > 0 THEN '' ELSE ISNULL(ugc.UserName, gr.Commissioner) END AS GSRCommissionerName,
		gr.Setter AS GSRSetter,
		CASE WHEN PATINDEX ('%@@%', ISNULL(ugs.UserName, gr.Setter)) > 0 THEN '' ELSE ISNULL(ugs.UserName, gr.Setter) END AS GSRSetterName,
		gr.Supervisor, 
		CASE WHEN PATINDEX ('%@@%', ISNULL(ugsup.UserName, gr.Supervisor)) > 0 THEN '' ELSE ISNULL(ugsup.UserName, gr.Supervisor) END AS SupervisorName,

		rq.WorkOrderID, 
		wo.WorkOrderNr,  
		gr.NotificationID, 
		ri.Display AS GSRWfType,
		dbo.uf_LastGSRWfState_Description( gr.GlobSetReqID ) AS GSRStateDescription,
		dbo.uf_LastGSRWfState_WfDefID( rq.RelSetReqID ) AS WfDefID,
		dbo.uf_LastGSRWfState_Description( rq.RelSetReqID ) AS WfStateDescription,
		dbo.uf_LastGSRWfState_CreateTime( rq.RelSetReqID ) AS WfStateTime,
		rq.DateImplFrom, 
		rq.DateImplTo, 
		rq.ReadyForSiteImp,
		rq.DateCalculated, 
		rq.DateApproved, 
		rq.DateIssued, 
		rq.DateApplied, 
		rq.DateTested,
		rq.UserCalculated, 
		rq.UserApproved, 
		rq.UserIssued, 
		rq.UserApplied, 
		rq.UserTested,
		rs.DateNomSettingCalculated,
		rs.DateNomSettingApproved,
		rs.DateSiteSettingCreated, 
		rs.DateSiteControl, 
		rs.DateInService, 
		rs.NomSettingCalculatedBy,
		rs.NomSettingApprovedBy, 
		rs.SiteSettingCreatedBy, 
		rs.SiteControlBy,

		[web].[uf_LastGSRWfState_StatusDescription](sn.NotificationID , @lang, 'SCNStatusEx', 'SCN') AS ScnStatusName,
		rq.[Status] AS RSRStatus, 
		[web].[uf_LastGSRWfState_StatusDescription](rq.RelSetReqID, @lang, 'RSRStatusEx', 'RSR') AS RSRStatusName,
		dbo.uf_LastGSRWfState_Status( gr.GlobSetReqID ) AS GSRStatus, 
		gsrText.[Description] AS GSRStatusName,

		ISNULL(rq.LocationID, [dbo].[uf_GetFolderID](rq.AssetID)) As LocationID, -- needed for visibility handling
		LocationFolderMap.LocationPath AS LocationFolderPath, 
		fp.FolderID AS AssetLocationID,
		sc.Name AS ProjectName, 
		sc.ProjectNr AS ProjectNumber, 
		sc.ProjectManagerName AS ProjectManager,
		CASE WHEN PATINDEX ('%@@%', ISNULL(up.UserName, sc.ProjectManagerName)) > 0 THEN '' ELSE ISNULL(up.UserName, sc.ProjectManagerName) END AS ProjectManagerName,

		rq.[Description], 
		rq.TypeID, 
		st.Display AS TypeIDDescription, 
		rq.RespType, 
		rq.WfTypeID, 
		sw.Display AS WfTypeIDDescription,
		rq.CIRI,

		ISNULL(rq.RSRRecordType, 0) AS RSRRecordType,

		CASE 
			WHEN (rq.RSRRecordType IS NULL) THEN (SELECT TOP 1 rsrRecType.Description FROM web.MntTextList(@lang) rsrRecType WHERE rsrRecType.ItemIdx = 0 AND rsrRecType.ObjectName = 'RSRRecordType') 
			ELSE rsrRecType.Description 
		END AS RSRRecordTypeDescription,

		rq.ConfigItemID,
		ci.DateCreated AS ConfigItemDateCreated,

		at.MntGroupTypeID,
		CAST((CASE WHEN (EXISTS (SELECT * FROM MntAttachment WHERE RowID = rq.RelSetReqID)) THEN 1 ELSE 0 END) AS BIT) AS HasAttachment
	FROM  
			dbo.ScnRelSetReq rq LEFT OUTER JOIN
			dbo.ScnGlobSetReq gr ON gr.GlobSetReqID = rq.GlobSetReqID LEFT OUTER JOIN
			dbo.MntAsset a ON rq.AssetID = a.AssetId LEFT OUTER JOIN
			web.MntAssetTypeList(@lang) at ON a.AssetTypeId = at.AssetTypeID LEFT OUTER JOIN
			dbo.MntDevice dv ON a.AssetId = dv.AssetID LEFT OUTER JOIN
			dbo.MntWorkOrder wo ON wo.MntWorkOrderId = rq.WorkOrderID LEFT OUTER JOIN
			dbo.ScnNotification sn ON gr.NotificationID = sn.NotificationID LEFT OUTER JOIN
			web.MntFolderPathList(@lang) AS fp ON a.FolderId = fp.FolderID LEFT OUTER JOIN
			web.MntTextList(@lang) AS scnText ON sn.Status = scnText.ItemIdx AND scnText.ObjectName = 'NotificationStatus' LEFT OUTER JOIN
			web.MntTextList(@lang) AS gsrText ON dbo.uf_LastGSRWfState_Status( gr.GlobSetReqID ) = gsrText.ItemIdx AND gsrText.ObjectName = 'GSRStatus' LEFT OUTER JOIN
			web.MntTextList(@lang) AS rsrRecType ON rq.RSRRecordType = rsrRecType.ItemIdx AND rsrRecType.ObjectName = 'RSRRecordType' LEFT OUTER JOIN
			web.MntRefItemList(@lang) ri ON gr.WfTypeID = ri.RefItemID LEFT OUTER JOIN
			dbo.RelaySetting rs ON rq.SettingID = rs.RelaySettingID LEFT OUTER JOIN
			dbo.AmConfigItem ci ON rq.ConfigItemID = ci.ConfigItemID LEFT OUTER JOIN
			web.MntFolderPathList(@lang) AS LocationFolderMap ON rq.LocationID = LocationFolderMap.FolderID LEFT OUTER JOIN
			dbo.ScnObjectToProject ON rq.RelSetReqID = dbo.ScnObjectToProject.RelSetReqID LEFT OUTER JOIN
			dbo.ScnProject sc ON dbo.ScnObjectToProject.ProjectID = sc.ProjectID LEFT OUTER JOIN
			web.MntRefItemList(@lang) AS st ON rq.TypeID = st.RefItemID LEFT OUTER JOIN
			web.ScnWfTypeList(@lang) sw ON rq.WfTypeID = sw.WfTypeID LEFT OUTER JOIN
			UsrUsers uc ON REPLACE(rq.Commissioner , '@@', '') = CAST(uc.UserID AS CHAR(36)) LEFT OUTER JOIN
			UsrUsers us ON REPLACE(rq.Setter , '@@', '') = CAST(us.UserID AS CHAR(36)) LEFT OUTER JOIN
			UsrUsers ugc ON REPLACE(gr.Commissioner , '@@', '') = CAST(ugc.UserID AS CHAR(36)) LEFT OUTER JOIN
			UsrUsers ugs ON REPLACE(gr.Setter , '@@', '') = CAST(ugs.UserID AS CHAR(36)) LEFT OUTER JOIN
			UsrUsers ugsup ON REPLACE(gr.Supervisor , '@@', '') = CAST(ugsup.UserID AS CHAR(36)) LEFT OUTER JOIN
			UsrUsers up ON REPLACE(sc.ProjectManagerName , '@@', '') = CAST(up.UserID AS CHAR(36))
	WHERE 
		(rq.Deleted IS NULL) AND (gr.Deleted IS NULL) AND (sn.Deleted IS NULL)
)




GO
/****** Object:  UserDefinedFunction [web].[FaultRecordList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FaultRecordList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT     
		f.FaultRecordID,
		f.Name AS RecordName, 
		f.ReferenceID, 
		--f.FolderID,
		--l.LocationPath AS Location, 
		--f.ClassID,
		f.FaultReasonID,
		fr.Name AS Reason, 
		f.FaultTypeID,
		ft.Display AS FaultType,  
		f.FaultDateTime,
		f.FaultTimeQualityID,  
		mri.Display AS FaultTimeQuality, 
		f.FaultDescription, 
		f.PowerOutage,
		f.PowerOutageDuration,
		f.FaultInfoSourceID, 
		mriSource.Display AS SourceInfo, 
		f.SourceName, 
		f.FaultOnProtectedObject,
		f.FaultProtectedObjectTypeID,
		pot.Display AS ProtectionObjectType, 
		f.ProtectedObjectName, 
		f.ProtectedObjectDetailedLocation, 
		f.Comment, 
		f.FaultStatusID,
		fs.Display AS [Status], 
		f.DisturbanceOnly, 
		f.Deleted,
		m.Memo,
		CAST((CASE WHEN (EXISTS (SELECT * FROM MntAttachment WHERE RowID = f.FaultRecordID)) THEN 1 ELSE 0 END) AS BIT) AS HasAttachment
	FROM
		dbo.FaultRecord AS f LEFT OUTER JOIN
		dbo.FaultReason AS fr ON f.FaultReasonID = fr.FaultReasonID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS fs ON f.FaultStatusID = fs.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS mri ON f.FaultTimeQualityID = mri.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS ft ON f.FaultTypeID = ft.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS pot ON f.FaultProtectedObjectTypeID = pot.RefItemID LEFT OUTER JOIN
		web.MntRefItemList(@lang) AS mriSource ON f.FaultInfoSourceID = mriSource.RefItemID LEFT OUTER JOIN
		--web.MntFolderPathList(@lang) l ON f.FolderID = l.FolderId LEFT OUTER JOIN
		dbo.MntMemo m ON f.FaultRecordID = m.MemoID
)
GO
/****** Object:  UserDefinedFunction [web].[RelaySettingRequestDependencyList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelaySettingRequestDependencyList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		sc.RSRDepnDefID,
		sc.RelSetReqID, 
		sc.Condition, 
		ConditionDesc.[Description] AS ConditionDescription, 
		sc.DepnRelSetReqID,
		DependingRSR.SRI AS DependingRSR, 
		sc.RSRStatus,
		RSRStatus.[Description] AS RSRStatusName, 
		sc.DepnRSRStatus,
		DepnRSRStatus.[Description] AS DepnRSRStatusName,
		sr.SRI
	FROM  
		dbo.ScnRSRDepnDef  AS sc INNER JOIN
		dbo.ScnRelSetReq AS sr ON sc.RelSetReqID = sr.RelSetReqID LEFT OUTER JOIN
		dbo.ScnRelSetReq AS DependingRSR ON DependingRSR.RelSetReqID = sc.DepnRelSetReqID LEFT OUTER JOIN
		web.MntTextList(@lang) AS RSRStatus ON sc.RSRStatus = RSRStatus.ItemId LEFT OUTER JOIN
		web.MntTextList(@lang) AS DepnRSRStatus ON sc.DepnRSRStatus = DepnRSRStatus.ItemId LEFT OUTER JOIN
		web.MntTextList(@lang) AS ConditionDesc ON  ConditionDesc.ObjectName = 'RSRDepnDefCondition' AND  sc.Condition = ConditionDesc.ItemIdx
	WHERE 
		(sc.Deleted IS NULL)
)
GO
/****** Object:  UserDefinedFunction [web].[LinkLocationsList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[LinkLocationsList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT   
		link.MntLinkID,
		link.ItemIndex,
		link.ObjectSrcID,
		link.LinkTypeID,
		link.SystemLinkType,  
		dstFolder.FolderId, 
		dstFolder.Name AS ObjectName, 
		folderPath.LocationPath AS ObjectPath,
		locationType.Name AS ObjectType, 
		locationType.LocationTypeID AS ObjectTypeID, 
		dstFolder.Description AS ObjectDescription,
		dstFolder.SapTPLNR, 
		dstFolder.CreationDate AS LocationCreationDate, 
		dstFolder.CreationOrigin AS LocationCreationOrigin, 
		creationorigin.[Description] AS LocationCreationOriginText,
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS LocationHasAttachment
	FROM    
		dbo.MntLink AS link JOIN     
		web.MntFolderList(@lang) AS dstFolder ON link.ObjectDstID = DstFolder.FolderID LEFT OUTER JOIN
		web.MntFolderPathList(@lang) AS folderPath ON dstFolder.FolderId = folderPath.FolderId LEFT OUTER JOIN
		web.MntLocationTypeList(@lang) AS locationType ON DstFolder.LocationTypeID = locationType.LocationTypeID LEFT OUTER JOIN
		web.MntTextList(@lang) AS creationOrigin ON DstFolder.CreationOrigin = creationorigin.ItemIdx  AND creationOrigin.ObjectName = 'CreationOrigin' LEFT OUTER JOIN
	    (SELECT DISTINCT RowID FROM dbo.MntAttachment) AS att ON dstFolder.FolderId = att.RowID
	WHERE
		link.Deleted IS NULL AND dstFolder.Deleted IS NULL
)

GO
/****** Object:  UserDefinedFunction [web].[ActionHistoryList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[ActionHistoryList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		a.MntActionId,
		ISNULL(tmpla.[Name], a.[Name]) AS [Name],
		a.Created,
		a.Comment,
		a.AssetId,
		s.Name AS AssetName,
		s.InternalRefNumber,
		a.MntWorkOrderId,
		w.WorkOrderNr, 
		w.ProcStatus AS WorkOrderStatus,
		tw.Description AS WorkOrderStatusDescription,
		a.Status,
		t.Description AS ActionStatusDescription,
		a.PlanTime,
		a.ExecuteTime,
		a.MntTemplActionId,
		tmpla.[Name] AS TemplateActionName,
		a.DeadlineTime,
		a.Deleted,	
		a.MntActionGroupID,
		ag.Name AS ActionGroupName,	
		a.ItemIdxWorkOrder,
		ISNULL(a.FolderId,s.Folderid) As FolderId, -- needed for visibility handling
		ISNULL(f.LocationPath,al.LocationPath) AS Location,
		a.InternalType,
		CASE a.Assessment WHEN 0 THEN '0' WHEN 1 THEN '1' ELSE '-1' END AS Assessment,
		a.Responsibility,
		CASE WHEN PATINDEX ('%@@%', ISNULL(ISNULL(u.UserName, g.Name), a.Responsibility)) > 0 THEN '' ELSE ISNULL(ISNULL(u.UserName, g.Name), a.Responsibility) END AS ResponsibilityUserName,
		ast.Description AS AssessmentText,
		a.TemplClass,
		tc.Description AS ActionTemplClassDescription,
		a.TemplType,
		tt.Description AS ActionTemplTypeDescription,
		a.TemplPriority,
		a.TemplATTreeID,
		a.TemplATNodeID,
		a.TemplTolerance,
		a.TemplShortName,
		a.OrderingTag,
		a.OrderingEntry,
		a.IPSUser,
		a.LoginName,
		a.MachineName,
		a.WorkCenterID,
		wc.Display AS WorkCentar,
		p.Description AS ActionPlanName,
		CAST(CASE WHEN att.RowID IS NULL THEN 0 ELSE 1 END AS BIT) AS HasAttachment,
		(SELECT COUNT(*) FROM MntNotification WHERE SourceEventID = a.MntActionId AND Deleted IS NULL) AS NotCount,
		a.ExecutionExclusive,
		a.ShutdownRequired,
		a.ExternalWorkOrderNumber

	FROM  
		MntAction a LEFT JOIN
		MntWorkOrder w ON a.MntWorkOrderId = w.MntWorkOrderId LEFT JOIN
		MntAsset s ON a.AssetId = s.AssetId LEFT JOIN --TODO We are only collecting Action defined on Asset we should include Locations as well
		web.MntFolderPathList(@language) f ON a.FolderID = f.FolderId LEFT JOIN
		web.MntFolderPathList(@language) al ON s.FolderId=al.FolderId LEFT JOIN 
		web.MntTextList(@language) t ON a.Status = t.ItemIdx AND t.ObjectName = 'ActionStatus' LEFT JOIN
		web.MntTextList(@language) tc ON a.TemplClass = tc.ItemIdx AND tc.ObjectName = 'ActionTemplClass' LEFT JOIN
		web.MntTextList(@language) tt ON a.TemplType = tt.ItemIdx AND tt.ObjectName = 'ActionTemplType' LEFT JOIN
		web.MntTextList(@language) tw ON w.ProcStatus = tw.ItemIdx AND tw.ObjectName = 'WorkOrderStatus' LEFT JOIN
		web.MntTextList(@language) ast ON a.Assessment = ast.ItemIdx AND ast.ObjectName = 'AssessmentStatus' LEFT JOIN  
		web.MntRefItemList(@language) wc ON wc.RefItemID = a.WorkCenterID LEFT JOIN 
		UsrUsers u ON REPLACE(a.Responsibility, '@@','') = CAST(u.UserID AS CHAR(36)) LEFT JOIN
		web.UsrGroupsList(@language) g ON REPLACE(a.Responsibility, '@@','') = CAST(g.GroupID AS CHAR(36)) LEFT JOIN
		MntHPlanAction h ON a.MntActionId = h.MntActionId LEFT JOIN
		MntHPlan p ON h.MntHPlanId = p.MntHPlanId LEFT JOIN
		(SELECT DISTINCT RowID FROM dbo.MntAttachment) att ON a.MntTemplActionId = att.RowID LEFT OUTER JOIN
	    MntActionGroup AS ag ON ag.MntActionGroupID = a.MntActionGroupID LEFT OUTER JOIN
		web.MntTemplActionList(@language) tmpla ON tmpla.MntTemplActionId = a.MntTemplActionId
	WHERE 
		a.Deleted IS NULL --AND [web].[uf_ActionLocationPath](a.FolderId, s.FolderId, @language) IS NOT NULL --AND s.FolderId <> '00000000-0000-0000-0000-000000000000'

);

GO
/****** Object:  UserDefinedFunction [web].[ActionHasMO]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[ActionHasMO](@RefItemShortname NVARCHAR(50), @SelectedAsset uniqueidentifier, @SelectedFolder uniqueidentifier, @SelectedTemplTask uniqueidentifier) 
RETURNS TABLE 
AS
RETURN 

SELECT TOP 1 
	tbl.* 
FROM 
(
	SELECT 
		'SAP WO' AS OrderType,
		w.FolderId,
		w.AssetId,
		ttl.MntTemplTaskId,
		--w.Comment
		'Correct Order already requested. Create additional request?' as Comment																
	FROM
		MntTask t INNER JOIN
		MntTemplTask ttl ON t.MntTemplTaskId = ttl.MntTemplTaskId INNER JOIN
		MntAction a ON t.MntActionId = a.MntActionId LEFT JOIN
		MntWorkOrder w ON a.AssetID = w.AssetID AND REPLACE(REPLACE(RIGHT(ttl.ShortName, 4), 'e', ''), '_', '') = REPLACE(REPLACE(RIGHT(w.Comment, LEN(w.Comment) - CHARINDEX('(CORRECT ', w.Comment)), ')', ''), 'CORRECT ', 'C')
	WHERE
		w.Deleted IS NULL AND
		w.AssetID IS NOT NULL AND
		w.ProcStatus = 2 AND
		w.ExecutedDate IS NULL AND
		w.WorkOrderTypeID = (SELECT RefItemID FROM MntRefItem WHERE ShortName = 'Correct') AND
		w.[Description] NOT LIKE 'TECO%' AND
		(( w.AssetID IS NOT NULL AND w.AssetID = @SelectedAsset) OR (w.AssetID IS NULL AND w.FolderID IS NOT NULL AND w.FolderID = @SelectedFolder))
       
		--> ADD FILTER FOR SELECTED ASSET : w.AssetID IS NOT NULL AND w.AssetID = @@SelectedAsset
		--> OR FOR SELECTED LOCATION : w.AssetID IS NULL AND w.FolderID IS NOT NULL AND w.FolderID = @@SelectedFolder

	UNION ALL


	SELECT 
		'Correct WO Request' AS OrderType,
		a.FolderId,
		a.AssetId,
		ttl.MntTemplTaskId,
		'Correct Order already requested. Create additional request?' as Comment																	
		--ttl.NameENU
	FROM
		web.WorkOrderMemoTaskValue o INNER JOIN 
		MntTask t ON o.TaskId = t.MntTaskId INNER JOIN
		MntTemplTask ttl ON t.MntTemplTaskId = ttl.MntTemplTaskId INNER JOIN
		MntAction a ON t.MntActionId = a.MntActionId 
	WHERE
		t.Deleted IS NULL AND
		a.Deleted IS NULL AND
		ISNULL(o.Value, '') <> 'Approved and Executed' AND 
		((ttl.MntTemplTaskId = @SelectedTemplTask AND a.AssetID IS NOT NULL AND a.AssetID = @SelectedAsset) OR (ttl.MntTemplTaskId = @SelectedTemplTask AND a.AssetID IS NULL AND a.FolderID IS NOT NULL AND a.FolderId = @SelectedFolder))
	   																								   
	) tbl
--WHERE
	-->(tbl.MntTemplTaskId = @SelectedTemplTask AND tbl.AssetID IS NOT NULL AND tbl.AssetID = @SelectedAsset) OR 
	-->(tbl.MntTemplTaskId = @SelectedTemplTask AND tbl.AssetID IS NULL AND tbl.FolderID IS NOT NULL AND tbl.FolderId = @SelectedFolder)

--WHERE
    
    --> ADD FILTER FOR SELECTED ASSET AND SELECTED (TASK) TEMPLATE : ttl.MntTemplTaskId = @@SelectedTemplTask AND a.AssetID IS NOT NULL AND a.AssetID = @@SelectedAsset
    --> OR FOR SELECTED LOCATION AND SELECTED (TASK) TEMPLATE : ttl.MntTemplTaskId = @@SelectedTemplTask AND a.AssetID IS NULL AND a.FolderID IS NOT NULL AND AND a.AssetID = @@SelectedAsset

ORDER BY
       OrderType DESC

GO
/****** Object:  UserDefinedFunction [web].[ActionMO]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE FUNCTION [web].[ActionMO](@RefItemShortname NVARCHAR(50))
RETURNS TABLE 
AS
RETURN 
(
	SELECT 
       w.[WorkOrderNr] AS OrderNr,
       w.[CreateDate],
       w.[Comment],
       w.[Description],
	   w.[AssetId],
	   W.[FolderId],
	   w.[MntWorkOrderID]
FROM
       MntWorkOrder w
WHERE
       w.Deleted IS NULL AND
       w.ProcStatus = 2 AND
       w.ExecutedDate IS NULL AND
       w.WorkOrderTypeID = (SELECT RefItemID FROM MntRefItem WHERE ShortName = @RefItemShortname) 
	   
UNION ALL


SELECT 
        wo.WorkOrderNr AS OrderNr, -- got inner join below, having that info now
       CASE 
              WHEN o.[CreatedDate] IS NOT NULL AND o.DateUpdated IS NULL THEN o.[CreatedDate]
              WHEN o.[CreatedDate] IS NOT NULL AND o.DateUpdated IS NOT NULL THEN o.[DateUpdated] END AS [CreateDate],
       o.[Description] AS [Comment],
       o.ActionResponse AS [Description],
	   a.[AssetId],
	   a.[FolderId],
	   wo.MntWorkOrderID
FROM 
       web.WorkOrderMemoTaskValue o INNER JOIN
       dbo.MntTask t ON o.TaskId = t.MntTaskId INNER JOIN
       dbo.MntAction a ON t.MntActionId = a.MntActionId INNER JOIN 
	   dbo.MntWorkOrder wo ON a.MntWorkOrderID=wo.MntWorkOrderID
WHERE
       t.Deleted IS NULL AND
       a.Deleted IS NULL 
       ---> ... if action assigned to Asset then add   WHERE a.AssetID IS NOT NULL AND a.AssetID = @SelectedAssetID
       ---> ... if action assigned to Location then add   WHERE a.AssetID IS NULL AND a.FolderID IS NOT NULL AND a.FolderID = @SelectedFolderID


)
GO
/****** Object:  UserDefinedFunction [web].[AssetGroupTypeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[AssetGroupTypeList](@language SMALLINT)
RETURNS TABLE
AS
RETURN
(
	SELECT 
		FolderId, 
		MntGroupTypeID 
	FROM MntAsset a INNER JOIN 
		MntAssetType at ON a.AssetTypeId=at.AssetTypeID
	WHERE  a.Deleted IS NULL
)
GO
/****** Object:  UserDefinedFunction [web].[FDCAssetDataVerificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FDCAssetDataVerificationList] (@language SMALLINT,@LocationId UNIQUEIDENTIFIER) RETURNS  TABLE AS

RETURN
(

SELECT  fad.[RecordId]
		,fad.[AssetId]
		,fad.[AssetTypeId]
		,fad.[LocationId]
		,fad.[Manufacturer]
		,fp.[FolderPath]
		,fp.[LocationPathENU]
		,fad.[AssetType]
		,fad.[AssetName]
		,fad.[InternalRefNumber]
		,fad.[Serial]
		,fad.[ManufacturingYear]
		,fad.[ManufacturingMonth]
		,fad.[Status]
		,fad.[Technology]
		,REPLACE (REPLACE
				(REPLACE(CASE WHEN @language = 0 THEN COALESCE (ety.[DisplayENU],ety.[DisplayA],ety.[DisplayB])
							  WHEN @language = 1 THEN COALESCE (ety.[DisplayA],ety.[DisplayENU],ety.[DisplayB])
							  WHEN @language = 2 THEN COALESCE (ety.[DisplayB],ety.[DisplayENU],ety.[DisplayA]) END
					,CHAR(9),''),CHAR(10),''),CHAR(13),'') AS [TechnologyName]
		,fad.[Comment]
		,fad.[CreationDate]
		,fad.[CreatedByLogin]
		,fad.[CreatedOnMachine]
		,fad.[IpsUserNameCreated]
		,fad.[ModelNumber]
		,fad.[SyncStatus]
		,fad.[FDCSyncLogID]
		,fad.[ExportStatus]
		,fad.[FDCExportLogID]
		,fad.[FDCVerificationID]
		,fad.[FDCVerificationState]
FROM [web].[FDCAssetData] fad INNER JOIN 
	 [dbo].[MntFolderPath] fp ON fad.LocationId=fp.FolderID LEFT JOIN
	 [dbo].[MntTechnology] ety ON fad.[Technology]=ety.[MntTechnologyID]
WHERE fad.[FDCExportLogID] IS NULL AND fad.CreationDate =(SELECT MAX([CreationDate]) FROM [web].[FDCAssetData] WHERE [AssetId]=fad.[AssetId] AND [FDCExportLogID] IS NULL)
AND fad.LocationId IN (SELECT FolderID FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' ) AND fad.Deleted IS NULL
)
GO
/****** Object:  UserDefinedFunction [web].[FDCAssetGridList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[FDCAssetGridList](@locationId uniqueidentifier)
RETURNS TABLE
AS

RETURN
(
   select 
		ad.assetid as AssetId,
		ad.AssetName,
		ad.AssetType,
		ad.InternalRefNumber,
		ad.LocationId,
		 case
         when at.[type] is null
         then 0
         else 1 end as HasNamePlateAttachment ,
		 case
         when at1.[type] is null
         then 0
         else 1 end as HasFrontPlateAttachment,
		 case
         when at2.[type] is null
         then 0
         else 1 end as HasOtherAttachment,
		 rd.HasNativeFile,
		 rd.HasConvertedFile,
		 ad.CreationDate,
		 ad.FDCSyncLogID,
		 ad.SyncStatus,
		 ad.FDCExportLogID,
		 ad.ExportStatus	 
	from web.FDCAssetData ad inner join 
	(
		select distinct adDistinct.assetid as assetId, adDistinct.locationid as locationId, MAX(adDistinct.creationdate) as creationDate
		from web.FDCAssetData adDistinct
		group by assetid, LocationId
	)  ad1 on ad.AssetId = ad1.AssetId and ad.creationdate = ad1.creationDate
	 
 -- name plate attachment
	left join 
		 (
		 select at.AssetId, at.[type]   
		 from web.FDCAttachment at inner join 
		 (
			select distinct at1.assetid, at1.[Type], MAX(at1.creationdate) creationDate
			from web.FDCAttachment at1
			group by at1.assetid,  at1.[Type]	 
		 )  at1  on at.AssetId = at1.AssetId and at.creationdate = at1.creationDate
		 where at.[type]='0' ) at
		 on ad.assetid = at.assetid 
 -- front plate attachment 
   left join 
		(
		 select at.AssetId,at.[type]  
		 from web.FDCAttachment at inner join  
		 (
			select distinct at1.assetid, at1.[Type], MAX(at1.creationdate) creationDate
			from web.FDCAttachment at1
			group by at1.assetid,  at1.[Type]
		 ) at1 on at.AssetId = at1.AssetId and at.creationdate = at1.creationDate
		 where at.[type]='1') at1 
		 on ad.assetid = at1.assetid
-- other attachment 
	left join 
		(
		  select at.AssetId,at.[type]  
		  from web.FDCAttachment at inner join  
		  (select distinct at2.assetid, at2.[Type], MAX(at2.creationdate) creationDate
			from web.FDCAttachment at2
			group by at2.assetid,  at2.[Type]) at2
			on at.AssetId = at2.AssetId and at.creationdate = at2.creationDate
		  where at.[type]='2') at2
		  on ad.assetid = at2.assetid
-- has native file and exported file imported
	left join 
		(
		  select rd.AssetId,rd.relaytypeid,
		   case
         when rd.NativFile is null
         then 0
         else 1  end as HasNativeFile ,
		case
         when rd.ConvertedFile is  null
         then 0
         else 1  end as HasConvertedFile
		  from web.FDCRelayData rd inner join  
		  (
		 -- select distinct rd.relaytypeid, rd.assetid, MAX(rd.creationdate) creationDate
			--from web.fdcRelayData rd
			--group by rd.assetid,  rd.relaytypeid
			select  rd.relaytypeid, rd.assetid, rd.CreationDate
			from web.fdcRelayData rd inner join 
			(select AssetID,max(CreationDate) AS Creationdate FROM web.fdcRelayData GROUP BY AssetID) rdt
			on rd.AssetID=rdt.AssetID AND rd.CreationDate=rdt.CreationDate
			) rd1 on rd.AssetId = rd1.AssetId and rd.creationdate = rd1.creationDate) rd
		    on rd.assetid = ad.assetid

where ad.LocationId = @locationId and ad.Deleted IS NULL
group by
		ad.assetid,
		ad.AssetName,
		ad.AssetType ,
		ad.InternalRefNumber,
		ad.LocationId,
		at.[type] ,
		at1.[type] ,
		at2.[type] ,
		rd.HasNativeFile,
		rd.HasConvertedFile,
		ad.CreationDate,		
		 ad.FDCSyncLogID,
		 ad.SyncStatus,
		 ad.FDCExportLogID,
		 ad.ExportStatus	 	 
  )



GO
/****** Object:  UserDefinedFunction [web].[FDCAssetTypeVerificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FDCAssetTypeVerificationList] (@language SMALLINT) RETURNS TABLE AS

RETURN
(
SELECT DISTINCT fat.[AssetTypeId]
        ,fat.[AssetTypeName]
        ,fat.[ManufacturerName]
        ,fat.[TehnologyId]
		,REPLACE (REPLACE
				(REPLACE(CASE WHEN @language = 0 THEN COALESCE (ety.[DisplayENU],ety.[DisplayA],ety.[DisplayB])
							  WHEN @language = 1 THEN COALESCE (ety.[DisplayA],ety.[DisplayENU],ety.[DisplayB])
							  WHEN @language = 2 THEN COALESCE (ety.[DisplayB],ety.[DisplayENU],ety.[DisplayA]) END
					,CHAR(9),''),CHAR(10),''),CHAR(13),'') AS [TechnologyName]
        ,fat.[CreationDate]
        ,fat.[CreatedByLogin]
        ,fat.[CreatedOnMachine]
        ,fat.[IpsUserNameCreated]
        ,fat.[DefaultRelayTypeId]
        ,fat.[SyncStatus]
        ,fat.[FDCSyncLogID]
        ,fat.[ExportStatus]
        ,fat.[FDCExportLogID]
        ,fat.[FDCVerificationID] 
		,fat.[FDCVerificationState] 
		,fad.[LocationId]
		
FROM [web].[FDCAssetType] fat INNER JOIN 
	 [web].[FDCAssetData] fad ON fat.[AssetTypeId]=fad.[AssetTypeId] LEFT JOIN
	 [dbo].[MntTechnology] ety ON fat.[TehnologyId]=ety.[MntTechnologyID]
WHERE  fat.[FDCExportLogID] IS NULL AND fad.Deleted IS NULL

)

GO
/****** Object:  UserDefinedFunction [web].[FDCAttachmentVerificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FDCAttachmentVerificationList] (@language SMALLINT,@LocationID UNIQUEIDENTIFIER) RETURNS TABLE AS

RETURN
(
SELECT	fatm.[RecordId]
		,fatm.[AttachmentId]
		,fatm.[AssetId]
		,fp.[LocationPathENU]
		,null  Picture
		,fatm.[Type]
		,fatm.[CreationDate]
		,fatm.[CreatedByLogin]
		,fatm.[CreatedOnMachine]
		,fatm.[IpsUserNameCreated]
		,fatm.[Name]
		,fatm.[Extension]
		,fatm.[SyncStatus]
		,fatm.[FDCSyncLogID]
		,fatm.[ExportStatus]
		,fatm.[FDCExportLogID]
		,fatm.[FDCVerificationID]
		,fatm.[FDCVerificationState]
		,fad.[LocationId]
		,fad.[AssetName]
FROM [web].[FDCAttachment] fatm INNER JOIN 
	 [web].[FDCAssetData] fad ON fatm.AssetId=fad.AssetId INNER JOIN 
	 [dbo].[MntFolderPath] fp ON fad.LocationId=fp.FolderID
WHERE fatm.[CreationDate]=(SELECT MAX([CreationDate])FROM [web].[FDCAttachment] WHERE [AssetId]=fatm.[AssetId] AND fatm.[FDCExportLogID] IS NULL )
		AND fad.[CreationDate]=(SELECT MAX([CreationDate])FROM  [web].[FDCAssetData] WHERE [AssetId]=fad.[AssetId] )
		AND fad.[LocationId] IN (SELECT [FolderID] FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' )  
		AND fad.Deleted IS NULL
)
GO
/****** Object:  UserDefinedFunction [web].[FDCProgressMapList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FDCProgressMapList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(

SELECT 
	CONVERT (UNIQUEIDENTIFIER,'00000000-0000-0000-0000-000000000000') AS AssetId,
	'Substation' AS ObjectType,
	REPLACE (REPLACE
				(REPLACE(CASE WHEN @language = 0 THEN COALESCE (f.NameENU,f.NameA,f.NameB)
							  WHEN @language = 1 THEN COALESCE (f.NameA,f.NameENU,f.NameB)
							  WHEN @language = 2 THEN COALESCE (f.NameB,f.NameENU,f.NameA) END
					,CHAR(9),''),CHAR(10),''),CHAR(13),'') AS Name,
	f.GPS_Latitude AS Latitude,
	f.GPS_Longitude AS Longitude,
	NULL AS LatitudeEND,
	NULL AS LongitudeEND,
	ISNULL(CASE WHEN v.DisplayENU= 'Not Visited' THEN 'gray' WHEN v.DisplayENU= 'In Progress' THEN 'yellow' WHEN v.DisplayENU= 'Finished' THEN 'green'END,'gray') AS Importance,
	'NA' AS Condition
FROM 
	dbo.MntFolder f  LEFT JOIN ( SELECT v.PropValue,v.ObjectId, v.Deleted,e.DisplayENU  FROM 
	dbo.MntPropValue v INNER JOIN
	dbo.MntPropDef pd ON v.MntPropDefId=pd.MntPropDefId  AND pd.Name='FDCStatus' LEFT JOIN
	dbo.MntPropEnumItem	e ON v.PropValue=e.MntPropEnumItemId  AND e.Deleted IS NULL) v ON f.FolderId=v.ObjectId  AND v.Deleted IS NULL 
WHERE f.FolderId = f.Stationid and f.StationId is not null
	AND f.LocationTypeID IN (SELECT LocationTypeID FROM dbo.MntLocationType WHERE Designation = 3)
	AND f.Deleted IS NULL
	AND f.GPS_Longitude IS NOT NULL 
    AND f.GPS_Latitude IS NOT NULL

)
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayDataVerificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[FDCRelayDataVerificationList] (@language SMALLINT,@LocationId UNIQUEIDENTIFIER) RETURNS TABLE AS

RETURN
(
SELECT  frd.[RelayDataId]
		,frd.[AssetId]
		,fp.[LocationPathENU]
		,fda.[AssetName]
		,frd.[RelayTypeID]
		,frd.[AuxVoltage]
		,NULL AS [NativFile]
		,NULL AS [ConvertedFile]
		,frd.[CreationDate]
		,frd.[CreatedByLogin]
		,frd.[CreatedOnMachine]
		,frd.[IpsUserNameCreated]
		,frd.[SoftwareType]
		,frd.[SoftwareVersion]
		,frd.[IsRelayDownloadable]
		,frd.[RelayHasSettings]
		,frd.[NativeFileName]
		,frd.[NativeFileExtension]
		,frd.[ConvertedFileName]
		,frd.[ConvertedFileSize]
		,frd.[ConvertedFileExtension]
		,frd.[AuxAC]
		,frd.[SyncDate]
		,frd.[ExportDate]
		,frd.[SyncStatus]
		,frd.[FDCSyncLogID]
		,frd.[ExportStatus]
		,frd.[FDCExportLogID]
		,frd.[FDCVerificationID]
		,frd.[FDCVerificationState]
		,fda.[LocationId]
FROM [web].[FDCRelayData] frd INNER JOIN 
	 ( 
	 SELECT ad.AssetId, ad.LocationId, ad.AssetName,ad.CreationDate
	 FROM [web].[FDCAssetData] ad
	 WHERE  ad.CreationDate = (SELECT MAX([CreationDate]) FROM [web].[FDCAssetData] WHERE [AssetId]=ad.[AssetId] AND ad.[Deleted] IS NULL) 
	 ) as fda ON frd.[AssetId]=fda.[AssetId]INNER JOIN 
	 [dbo].[MntFolderPath] fp ON fda.LocationId=fp.[FolderID] 
WHERE frd.[FDCExportLogID] IS NULL AND frd.[CreationDate]=(SELECT MAX([CreationDate]) FROM [web].[FDCRelayData] WHERE AssetId=frd.[AssetId] AND frd.[FDCExportLogID] IS NULL )
AND fda.[CreationDate]=(SELECT MAX([CreationDate])FROM  [web].[FDCAssetData] WHERE [AssetId]=fda.[AssetId] )
AND fda.[LocationId] IN (SELECT [FolderID] FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' )
)
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayNominalVerificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FDCRelayNominalVerificationList] (@language SMALLINT,@LocationId UNIQUEIDENTIFIER) RETURNS TABLE AS

RETURN
(
SELECT  fdn.[RecordId]
        ,fdn.[RelayNominalId]
        ,fdn.[AssetId]
		,fp.[LocationPathENU]
		,fad.[AssetName]
        ,fdn.[Quantity]
        ,fdn.[Prefix]
        ,fdn.[ShortName]
        ,fdn.[Value]
        ,fdn.[PrimValue]
        ,fdn.[Tag]
        ,fdn.[TransformerValue]
        ,fdn.[CreationDate]
        ,fdn.[CreatedByLogin]
        ,fdn.[CreatedOnMachine]
        ,fdn.[IpsUserNameCreated]
        ,fdn.[Deleted]
        ,fdn.[SyncStatus]
        ,fdn.[FDCSyncLogID]
        ,fdn.[ExportStatus]
        ,fdn.[FDCExportLogID]
        ,fdn.[FDCVerificationID]
		,fad.[LocationId]
		,fdn.[FDCVerificationState]
FROM [web].[FDCRelayNominal] fdn INNER JOIN 
	 (
	 SELECT ad.AssetId, ad.LocationId, ad.AssetName,ad.CreationDate
	 FROM [web].[FDCAssetData] ad
	 WHERE  ad.CreationDate = (SELECT MAX([CreationDate]) FROM [web].[FDCAssetData] WHERE [AssetId]=ad.[AssetId] AND ad.[Deleted] IS NULL)
	 )  fad ON fdn.[AssetId]=fad.[AssetId] INNER JOIN 
	 [dbo].[MntFolderPath] fp ON fad.LocationId=fp.[FolderID] 
WHERE fdn.[FDCExportLogID] IS NULL AND fdn.[CreationDate]=(SELECT MAX([CreationDate]) FROM [web].[FDCRelayNominal] WHERE [AssetID]=fdn.[AssetId] AND [FDCExportLogID] IS NULL)
AND fad.[CreationDate]=(SELECT MAX([CreationDate])FROM  [web].[FDCAssetData] WHERE [AssetId]=fad.[AssetId] )
AND fad.[LocationId] IN (SELECT [FolderID] FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' )
)
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayParameterVerificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FDCRelayParameterVerificationList] (@language SMALLINT,@LocationId UNIQUEIDENTIFIER) RETURNS TABLE AS

RETURN
(
SELECT frp.[RelayParameterID]
        ,frp.[RelayTypeID]
		,fp.[LocationPathENU]
		,frt.[RelayName]
        ,frp.[Name]
        ,frp.[Unit]
        ,frp.[Description]
        ,frp.[CreationDate]
        ,frp.[CreatedByLogin]
        ,frp.[CreatedOnMachine]
        ,frp.[IpsUserNameCreated]
        ,frp.[RelayParameterDescription]
        ,frp.[SyncStatus]
        ,frp.[FDCSyncLogID]
        ,frp.[ExportStatus]
        ,frp.[FDCExportLogID]
        ,frp.[FDCVerificationID]
        ,frp.[FDCVerificationState]
		,fad.[LocationId]
		,fad.[AssetName]
		,frp.[RelParModelID]
FROM [web].[FDCRelayParameter] frp INNER JOIN 
	 [web].[FDCRelayType] frt ON frp.[RelayTypeID]=frt.[RelayTypeID] INNER JOIN
	 (
	 SELECT ad.AssetId, ad.LocationId, ad.AssetName,ad.CreationDate
	 FROM [web].[FDCAssetData] ad
	 WHERE  ad.CreationDate = (SELECT MAX([CreationDate]) FROM [web].[FDCAssetData] WHERE [AssetId]=ad.[AssetId] AND ad.[Deleted] IS NULL)
	 )  fad ON frt.[AssetId]=fad.[AssetId] INNER JOIN 
	 [dbo].[MntFolderPath] fp ON fad.LocationId=fp.[FolderID]
WHERE frp.[FDCExportLogID] IS NULL AND frp.[CreationDate]=(SELECT MAX([CreationDate]) FROM [web].[FDCRelayParameter] WHERE [RelayTypeID]=frp.[RelayTypeID] AND [FDCExportLogID] IS NULL)
AND fad.[CreationDate]=(SELECT MAX([CreationDate])FROM  [web].[FDCAssetData] WHERE [AssetId]=fad.[AssetId] )
AND fad.[LocationId] IN (SELECT [FolderID] FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' )
UNION
SELECT
		frp.[RelayParameterID],
		frp.[RelayTypeID],
		fp.[LocationPathENU],
		rt.[RelayName],
		frp.[Name],
		frp.[Unit],
		frp.[Description],
		frp.[CreationDate],
		frp.[CreatedByLogin],
		frp.[CreatedOnMachine],
		frp.[IpsUserNameCreated],
		frp.[RelayParameterDescription],
		frp.[SyncStatus],
		frp.[FDCSyncLogID],
		frp.[ExportStatus],
		frp.[FDCExportLogID],
		frp.[FDCVerificationID],
		frp.[FDCVerificationState],
		ad.[LocationId],
		ad.[AssetName],
		frp.[RelParModelID]
FROM 
[web].[FDCRelayParameter] frp  INNER JOIN 
dbo.RelayType rt ON frp.RelayTypeID=rt.RelayTypeID INNER JOIN 
(SELECT DISTINCT AssetID,RelayParameterID FROM web.FDCRelayParameterValue GROUP BY AssetID,RelayParameterID ) at  ON frp.RelayParameterID=at.RelayParameterID INNER JOIN
web.FDCAssetData ad on at.AssetID=ad.AssetId AND ad.[CreationDate]=(SELECT MAX([CreationDate])FROM  [web].[FDCAssetData] WHERE [AssetId]=at.[AssetId] AND ad.[Deleted] IS NULL ) INNER JOIN 
[dbo].[MntFolderPath] fp ON ad.LocationId=fp.[FolderID]
WHERE frp.[FDCExportLogID] IS NULL  AND ad.[LocationId] IN (SELECT [FolderID] FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' )

)
GO
/****** Object:  UserDefinedFunction [web].[FDCRelayTypeVerificationList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[FDCRelayTypeVerificationList] (@language SMALLINT,@LocationId UNIQUEIDENTIFIER) RETURNS TABLE AS

RETURN
(
SELECT  frt.[RelayTypeID]
		,frt.[RecordID]
		,frt.[AssetID]
		,fad.[AssetName]
		,frt.[AssetTypeID]
		,fp.[LocationPathENU]
		,fat.AssetTypeName
		,frt.[RelayName]
		,frt.[RelayVersion]
		,frt.[Comment]
		,frt.[UserFlag]
		,frt.[IsDefault]
		,frt.[IsObsolete]
		,frt.[Deleted]
		,frt.[DateLastUpdate]
		,frt.[CreationDate]
		,frt.[CreatedByLogin]
		,frt.[CreatedOnMachine]
		,frt.[IpsUserNameCreated]
		,frt.[SyncStatus]
		,frt.[FDCSyncLogID]
		,frt.[ExportStatus]
		,frt.[FDCExportLogID]
		,frt.[FDCVerificationID]
		,frt.[FDCVerificationState]
		,fad.[LocationId]
FROM [web].[FDCRelayType] frt INNER JOIN 
	 (
	 SELECT ad.AssetId, ad.LocationId, ad.AssetName
	 FROM [web].[FDCAssetData] ad
	 WHERE  ad.CreationDate = (SELECT MAX([CreationDate]) FROM [web].[FDCAssetData] WHERE [AssetId]=ad.[AssetId] AND ad.[Deleted] IS NULL)
	 )  fad ON frt.[AssetID]=fad.[AssetId] INNER JOIN 
	 [dbo].[MntFolderPath] fp ON fad.LocationId=fp.[FolderID] LEFT JOIN 
	 (SELECT [AssetTypeID],[AssetTypeName] FROM 
	 [web].[FDCAssetType] UNION  SELECT [AssetTypeID] ,[NameENU] FROM dbo.MntAssetType )fat ON frt.[AssetTypeID]=fat.[AssetTypeId]
WHERE frt.[FDCExportLogID] IS NULL
AND fad.[LocationId] IN (SELECT [FolderID] FROM  [dbo].[MntFolderPath] WHERE [FolderPath] LIKE '%'+CAST(@LocationId AS NVARCHAR (250))+'%' )
)
GO
/****** Object:  UserDefinedFunction [web].[FormulaDefList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[FormulaDefList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[FormulaDefID]
      ,[FormulaShortName]
      ,[FormulaResult]
      ,[FormulaResultString]
      ,[FormulaResultType]
      ,[FormulaSource]
      ,[UserDefined]
      ,[Unit]
      ,[MinValue]
      ,[MaxValue]
      ,[MachineName]
      ,[LastUpdate]
      ,[Deleted]
      ,[FormulaInCsharp]
      ,[FormulaDefTreeID]
      ,[FormulaTypeID]
      ,[FormulaResultMask]
      ,[LoginName]
      ,[FormulaContext]
      ,[UpdatedIpsUserName]
      ,[DateCreated]
      ,[LoginNameCreated]
      ,[MachineNameCreated]
      ,[IpsUserNameCreated]
      ,[ContextData]
      ,[TestObjectID]
      ,[TestObjectParentTable]
      ,[ContextDataID]
      ,[ContextDataParentTable]
      ,[ContextSubData]
      ,[Disabled]
      ,[Version]

		,CASE WHEN @lang = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
			 WHEN @lang = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
			 WHEN @lang = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS Display
		,CASE WHEN @lang = 0 THEN COALESCE(DescriptionENU, DescriptionA, DescriptionB) 
			 WHEN @lang = 1 THEN COALESCE(DescriptionA, DescriptionENU, DescriptionB) 
			 WHEN @lang = 2 THEN COALESCE(DescriptionB, DescriptionENU, DescriptionA) END AS Description

	  FROM 
		[dbo].[FormulaDef]
)

GO
/****** Object:  UserDefinedFunction [web].[GPSLocations]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[GPSLocations](@language SMALLINT) 
RETURNS TABLE
AS

RETURN
(

SELECT DISTINCT 
	wo.MntWorkOrderId,
	wo.FolderID,
	wo.AssetID,
	COALESCE(at.GPS_Latitude,fd.GPS_Latitude,sf.GPS_Latitude,asf.GPS_Latitude,t.GPS_Latitude) AS GPS_Latitude,
	COALESCE (at.GPS_Longitude,fd.GPS_Longitude,sf.GPS_Longitude,asf.GPS_Longitude,t.GPS_Longitude) AS GPS_Longitude
 FROM MntWorkOrder wo LEFT JOIN 
	MntAsset at ON wo.AssetID=at.AssetID LEFT JOIN 
	MntFolder fd ON wo.FolderID=fd.FolderID LEFT JOIN 
	MntFolder sf ON fd.StationID=sf.FolderID LEFT JOIN 
	MntFolder af ON at.FolderID=af.FolderId LEFT JOIN 
	MntFolder asf ON af.StationId=asf.FolderID OUTER APPLY
	(SELECT TOP 1 
		GPS_Latitude ,
		GPS_Longitude 
	FROM MntAsset 
	WHERE FolderID IN 
		(SELECT 
			FolderId 
		FROM MntFolderPath 
		WHERE FolderPath LIKE '%'+CAST(ISNULL(asf.Folderid ,sf.FolderID ) AS NVARCHAR(36))+'%') AND Deleted IS NULL 
		AND (GPS_Longitude IS NOT NULL AND GPS_Latitude IS NOT NULL)) t
	


)


GO
/****** Object:  UserDefinedFunction [web].[MntNameList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntNameList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [MntNameID]
		,[ShortName]
		,[CollectionType]
		,[CollectionName]
		,[ControlType]
		,CASE WHEN @lang = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
				WHEN @lang = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
				WHEN @lang = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS Display

		,CASE WHEN @lang = 0 THEN COALESCE(DescriptionENU, DescriptionA, DescriptionB) 
				WHEN @lang = 1 THEN COALESCE(DescriptionA, DescriptionENU, DescriptionB) 
				WHEN @lang = 2 THEN COALESCE(DescriptionB, DescriptionENU, DescriptionA) END AS Description
	
		,[ResFileID]
		,[Owner]
		,[ContainerName]
		,[ResType]
		,[ResName]
	FROM 
		[dbo].[MntName]
)

GO
/****** Object:  UserDefinedFunction [web].[MntPropEnumItemList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntPropEnumItemList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [MntPropEnumItemID]
		,[MntPropEnumListID]
		,[ItemIndex]
		,[Name]
		,[UserDefined]
		,[Deleted]
		,[Display]
		,CASE WHEN @lang = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
			 WHEN @lang = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
			 WHEN @lang = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS DisplayLocalised
	FROM 
		[dbo].[MntPropEnumItem]
)
GO
/****** Object:  UserDefinedFunction [web].[MntPropEnumList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntPropEnumList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [MntPropEnumListID]
		,[Name]
		,[UserDefined]
		,[Deleted]
		,[Display]
		,CASE WHEN @lang = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
			 WHEN @lang = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
			 WHEN @lang = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS DisplayLocalised
	FROM 
		[dbo].[MntPropEnumList]
)
GO
/****** Object:  UserDefinedFunction [web].[MntPropEnumListList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[MntPropEnumListList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [MntPropEnumListID]
		,[Name]
		,[UserDefined]
		,[Deleted]
		,[Display]
		,CASE WHEN @lang = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
			 WHEN @lang = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
			 WHEN @lang = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS DisplayLocalised
	FROM 
		[dbo].[MntPropEnumList]
)

GO
/****** Object:  UserDefinedFunction [web].[MntPropGroupList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntPropGroupList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [MntPropGroupID]
		,[Name]
		,[TypeID]
		,[ItemIndex]
		,[Deleted]
		,[UserDefined]
		,[Display]
		,CASE WHEN @lang = 0 THEN COALESCE(DisplayENU, DisplayA, DisplayB) 
			 WHEN @lang = 1 THEN COALESCE(DisplayA, DisplayENU, DisplayB) 
			 WHEN @lang = 2 THEN COALESCE(DisplayB, DisplayENU, DisplayA) END AS DisplayLocalised
		,[TypeDescriptorID]
		,[Enabled]
	FROM 
		[dbo].[MntPropGroup]
)
GO
/****** Object:  UserDefinedFunction [web].[MntTemplActRespList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntTemplActRespList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[MntTemplActRespId]
      ,[MntTemplTaskId]
      ,[Condition]
      ,[ScheduleType]
      ,[MntTemplActionId]
      ,[Deleted]
      ,[NotifImportance]
      ,[NotifDescription]
      ,[NotifTypeID]
      ,[NotifClass]
      ,[AutoCreateAction]
      ,[NotifUser]
      ,[WorkCenterID]
      ,[EMailType]
      ,[EMailRecipients]
      ,[MailTemplateID]
      ,[CreateCondition]
      ,[DestinationType]
      ,[DestinationFormula]
      ,[DateCreated]
      ,[LoginCreated]
      ,[MachineCreated]
      ,[IpsUserNameCreated]
      ,[DateLastUpdate]
      ,[LoginUpdated]
      ,[MachineUpdated]
      ,[IpsUserNameUpdated]
      ,[MntATTreeID]
		,CASE WHEN @lang = 0 THEN COALESCE(DescriptionENU, DescriptionA, DescriptionB) 
			 WHEN @lang = 1 THEN COALESCE(DescriptionA, DescriptionENU, DescriptionB) 
			 WHEN @lang = 2 THEN COALESCE(DescriptionB, DescriptionENU, DescriptionA) END AS Description

	  FROM 
		[dbo].[MntTemplActResp]
)

GO
/****** Object:  UserDefinedFunction [web].[MntTemplTaskList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[MntTemplTaskList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		[MntTemplTaskId]
      ,[MntTemplActionId]
      ,[ItemIdx]
      ,[Created]
      ,[Type]
      ,[NominalValue]
      ,[EnterMask]
      ,[EnterUnit]
      ,[SizeDataBLOB]
      ,[DataBLOB]
      ,[ExecMode]
      ,[DataBLOBDesc]
      ,[Deleted]
      ,[ShortName]
      ,[TolRel]
      ,[TolAbs]
      ,[TolRelNeg]
      ,[TolAbsNeg]
      ,[IsReqAssessStatus]
      ,[IsReqAssessValue]
      ,[LoginCreated]
      ,[MachineCreated]
      ,[IpsUserNameCreated]
      ,[DateLastUpdate]
      ,[LoginUpdated]
      ,[MachineUpdated]
      ,[IpsUserNameUpdated]
      ,[CreateCondition]
      ,[NominalValueFormula]
      ,[DefaultValueFormula]
      ,[AssessmentFormula]
      ,[EnterValueType]
      ,[EnterValueMask]
      ,[EnterValueRefID]
      ,[MntATTreeID]
      ,[ExecutionAllowedFormula]

		,CASE WHEN @lang = 0 THEN COALESCE(NameENU, NameA, NameB) 
			 WHEN @lang = 1 THEN COALESCE(NameA, NameENU, NameB) 
			 WHEN @lang = 2 THEN COALESCE(NameB, NameENU, NameA) END AS Name
		,CASE WHEN @lang = 0 THEN COALESCE(CommentENU, CommentA, CommentB) 
			 WHEN @lang = 1 THEN COALESCE(CommentA, CommentENU, CommentB) 
			 WHEN @lang = 2 THEN COALESCE(CommentB, CommentENU, CommentA) END AS Comment

	  FROM 
		[dbo].[MntTemplTask]
)

GO
/****** Object:  UserDefinedFunction [web].[OhlLists2]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[OhlLists2](@language SMALLINT)
RETURNS TABLE
AS
		--DECLARE @FolderID UNIQUEIDENTIFIER = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
RETURN
(

		----Level 1 - Regions
		SELECT 	
			f.ParentFolderId AS 'FolderId',
			'Northern Region' AS 'FolderName', 
			NULL AS 'ParentFolderId',
			NULL AS 'OhlId',
			NULL AS 'FolderFromId',
			NULL AS 'FolderFromName',
			NULL AS 'FolderToId',
			NULL AS 'FolderToName',
			1 AS 'Level'
		FROM 
			MntFolder AS f
			JOIN MntLocationType AS lt ON lt.LocationTypeID = f.LocationTypeID
		WHERE
			FolderID = '4adaf311-a645-497a-92cc-5f2ada2a31d0'


		UNION

		----Level 2 - OHL feeders
		SELECT 	
			f.FolderId,
			f.NameENU AS 'FolderName', 
			f.ParentFolderId AS 'ParentFolderId',
			ohl.AssetId AS 'OhlId',
			NULL AS 'FolderFromId',
			NULL AS 'FolderFromName',
			NULL AS 'FolderToId',
			NULL AS 'FolderToName',
			2 AS 'Level'
		FROM 
			MntFolder AS f
			JOIN MntLocationType AS lt ON lt.LocationTypeID = f.LocationTypeID
			JOIN MntAsset AS ohl ON ohl.FolderId = f.FolderId
			JOIN MntAssetType AS ohlat ON ohlat.AssetTypeID = ohl.AssetTypeId
		WHERE
			f.Deleted IS NULL
			AND lt.Deleted IS NULL
			AND ohl.Deleted IS NULL
			AND ohlat.Deleted IS NULL
			AND ohlat.NameENU = 'Overheadline Feeder'
			AND f.FolderID = '4adaf311-a645-497a-92cc-5f2ada2a31d0'


		UNION

		----Level 3 - Ohl feeder segments
		SELECT 	DISTINCT
			fe.FolderId,
			fe.NameENU AS 'FolderName', 
			f.FolderId AS 'ParentFolderId',
			ohls.AssetId AS 'OhlId',
			ls.ObjectFromId AS 'FolderFromId',
			NULL AS 'FolderFromName',
			ls.ObjectToId AS 'FolderToId',
			NULL AS 'FolderToName',
			3 AS 'Level'
		FROM 
			MntFolder AS f
			JOIN MntFolder AS fe ON fe.ParentFolderId = f.FolderId
			JOIN MntLocationType AS lt ON lt.LocationTypeID = f.LocationTypeID
			JOIN MntAsset AS ohls ON ohls.FolderId = fe.FolderId
			JOIN AmLineLinks AS ll ON ll.AssetId = ohls.AssetId
			JOIN MntAssetType AS ohlsat ON ohlsat.AssetTypeID = ohls.AssetTypeId
			JOIN AmObLineSpan AS ls ON ls.AssetId = ohls.AssetId
			--JOIN AmLineLinks AS ll2 ON ll2.AssetID = ohls.AssetId
			--join MntAsset p1 on ll.linkObjectId = p1.AssetId
			--JOIN MntAsset p2 on ll2.linkObjectId = p2.AssetId
		WHERE
			f.Deleted IS NULL
			AND fe.Deleted IS NULL
			AND ohls.Deleted IS NULL
			AND ohlsat.Deleted IS NULL
			AND ls.Deleted IS NULL
			--AND ll.Deleted IS NULL
			--AND ll2.Deleted IS NULL
			--AND ll.LinkType = 1
			--AND ll2.LinkType = 1
			--AND ll.ItemIndex = 1
			--AND ll2.ItemIndex = (SELECT Max(itemIndex) FROM AmlineLinks where AssetId = ohls.AssetID and LinkType = 1 and deleted is null)
			--AND ll2.Deleted IS NULL
			--AND ll2.LinkType = 3
			AND ohlsat.NameENU = 'Overheadline Feeder Segment'
			AND f.FolderID = '4adaf311-a645-497a-92cc-5f2ada2a31d0'


		UNION

		----Level 4 - OHL feeder bays
		SELECT DISTINCT
			fes.FolderId,
			fes.NameENU AS 'FolderName', 
			fe.FolderId AS 'ParentFolderId',
			NULL AS 'OhlId',
			ls.ObjectFromID AS 'FolderFromId',
			NULL AS 'FolderFromName',
			ls.ObjectToID AS 'FolderToId',
			NULL AS 'FolderToName',
			4 AS 'Level'
		FROM 
			MntFolder AS f
			JOIN MntFolder AS fe ON fe.ParentFolderId = f.FolderId
			JOIN MntFolder AS fes ON fes.ParentFolderId = fe.FolderID
			JOIN MntLocationType AS lt ON lt.LocationTypeID = f.LocationTypeID
			JOIN MntAsset AS a ON a.FolderId = fes.FolderId AND a.Deleted IS NULL
			JOIN MntAssetType AS at ON at.AssetTypeID = a.AssetTypeId AND at.Deleted IS NULL AND at.NameENU = 'Bay'
			LEFT JOIN AmObLineSpan AS ls ON ls.AssetID = a.AssetId AND ls.Deleted IS NULL
		WHERE
			f.Deleted IS NULL
			AND fe.Deleted IS NULL
			AND fes.Deleted IS NULL
			AND f.FolderID = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
)

GO
/****** Object:  UserDefinedFunction [web].[OhlLists2EE]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [web].[OhlLists2EE](@language SMALLINT)
RETURNS TABLE
AS
		--DECLARE @FolderID UNIQUEIDENTIFIER = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
RETURN
(

		----Level 1 - Regions
		SELECT 	
			f.ParentFolderId AS 'FolderId',
			'Northern Region' AS 'FolderName', 
			NULL AS 'ParentFolderId',
			NULL AS 'OhlId',
			NULL AS 'FolderFromId',
			NULL AS 'FolderFromName',
			NULL AS 'FolderToId',
			NULL AS 'FolderToName',
			1 AS 'Level'
		FROM 
			MntFolder AS f
			JOIN MntLocationType AS lt ON lt.LocationTypeID = f.LocationTypeID
		WHERE
			FolderID = '4adaf311-a645-497a-92cc-5f2ada2a31d0'


		UNION

		----Level 2 - OHL feeders
		SELECT 	
			f.FolderId,
			f.NameENU AS 'FolderName', 
			f.ParentFolderId AS 'ParentFolderId',
			ohl.AssetId AS 'OhlId',
			NULL AS 'FolderFromId',
			NULL AS 'FolderFromName',
			NULL AS 'FolderToId',
			NULL AS 'FolderToName',
			2 AS 'Level'
		FROM 
			MntFolder AS f
			JOIN MntLocationType AS lt ON lt.LocationTypeID = f.LocationTypeID
			JOIN MntAsset AS ohl ON ohl.FolderId = f.FolderId
			JOIN MntAssetType AS ohlat ON ohlat.AssetTypeID = ohl.AssetTypeId
		WHERE
			f.Deleted IS NULL
			AND lt.Deleted IS NULL
			AND ohl.Deleted IS NULL
			AND ohlat.Deleted IS NULL
			AND ohlat.NameENU = 'Overheadline Feeder'
			AND f.FolderID = '4adaf311-a645-497a-92cc-5f2ada2a31d0'


		UNION

		----Level 3 - Ohl feeder segments
		SELECT 	DISTINCT
			fe.FolderId,
			fe.NameENU AS 'FolderName', 
			f.FolderId AS 'ParentFolderId',
			ohls.AssetId AS 'OhlId',
			ls.ObjectFromId AS 'FolderFromId',
			NULL AS 'FolderFromName',
			ls.ObjectToId AS 'FolderToId',
			NULL AS 'FolderToName',
			3 AS 'Level'
		FROM 
			MntFolder AS f
			JOIN MntFolder AS fe ON fe.ParentFolderId = f.FolderId
			JOIN MntLocationType AS lt ON lt.LocationTypeID = f.LocationTypeID
			JOIN MntAsset AS ohls ON ohls.FolderId = fe.FolderId
			JOIN AmLineLinks AS ll ON ll.AssetId = ohls.AssetId
			JOIN MntAssetType AS ohlsat ON ohlsat.AssetTypeID = ohls.AssetTypeId
			JOIN AmObLineSpan AS ls ON ls.AssetId = ohls.AssetId
			--JOIN AmLineLinks AS ll2 ON ll2.AssetID = ohls.AssetId
			--join MntAsset p1 on ll.linkObjectId = p1.AssetId
			--JOIN MntAsset p2 on ll2.linkObjectId = p2.AssetId
		WHERE
			f.Deleted IS NULL
			AND fe.Deleted IS NULL
			AND ohls.Deleted IS NULL
			AND ohlsat.Deleted IS NULL
			AND ls.Deleted IS NULL
			--AND ll.Deleted IS NULL
			--AND ll2.Deleted IS NULL
			--AND ll.LinkType = 1
			--AND ll2.LinkType = 1
			--AND ll.ItemIndex = 1
			--AND ll2.ItemIndex = (SELECT Max(itemIndex) FROM AmlineLinks where AssetId = ohls.AssetID and LinkType = 1 and deleted is null)
			--AND ll2.Deleted IS NULL
			--AND ll2.LinkType = 3
			AND ohlsat.NameENU = 'Overheadline Feeder Segment'
			AND f.FolderID = '4adaf311-a645-497a-92cc-5f2ada2a31d0'


		UNION

		----Level 4 - OHL feeder bays
		SELECT DISTINCT
			fes.FolderId,
			fes.NameENU AS 'FolderName', 
			fe.FolderId AS 'ParentFolderId',
			NULL AS 'OhlId',
			ls.ObjectFromID AS 'FolderFromId',
			NULL AS 'FolderFromName',
			ls.ObjectToID AS 'FolderToId',
			NULL AS 'FolderToName',
			4 AS 'Level'
		FROM 
			MntFolder AS f
			JOIN MntFolder AS fe ON fe.ParentFolderId = f.FolderId
			JOIN MntFolder AS fes ON fes.ParentFolderId = fe.FolderID
			JOIN MntLocationType AS lt ON lt.LocationTypeID = f.LocationTypeID
			JOIN MntAsset AS a ON a.FolderId = fes.FolderId AND a.Deleted IS NULL
			JOIN MntAssetType AS at ON at.AssetTypeID = a.AssetTypeId AND at.Deleted IS NULL AND at.NameENU = 'Bay'
			LEFT JOIN AmObLineSpan AS ls ON ls.AssetID = a.AssetId AND ls.Deleted IS NULL
		WHERE
			f.Deleted IS NULL
			AND fe.Deleted IS NULL
			AND fes.Deleted IS NULL
			AND f.FolderID = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
)

GO
/****** Object:  UserDefinedFunction [web].[OhlLists2TVA]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





CREATE FUNCTION [web].[OhlLists2TVA](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
		----Level 1 - Regions
		SELECT 
			rf.FolderId,
			rf.NameENU AS 'FolderName', 
			NULL AS 'ParentFolderId',
			NULL AS 'OhlId',
			NULL AS 'FolderFromId',
			NULL AS 'FolderFromName',
			NULL AS 'FolderToId',
			NULL AS 'FolderToName',
			1 AS 'Level'
		FROM 
			MntFolder AS tvaf 
			JOIN MntFolder AS ohlf ON ohlf.ParentFolderId = tvaf.FolderId
			JOIN MntFolder AS rf ON rf.ParentFolderId = ohlf.FolderId
			--JOIN MntLocationType AS lt ON lt.LocationTypeID = rf.LocationTypeID
		WHERE
			tvaf.Deleted IS NULL
			AND ohlf.Deleted IS NULL
			AND rf.Deleted IS NULL
			--AND lt.Deleted IS NULL
			AND tvaf.NameENU = '_TVA_Demonstrations'
			AND ohlf.NameENU = '_OverheadLine'


		UNION

		----Level 2 - Voltage Level
		SELECT 
			vlf.FolderId,
			vlf.NameENU AS 'FolderName', 
			vlf.ParentFolderId AS 'ParentFolderId',
			NULL AS 'OhlId',
			NULL AS 'FolderFromId',
			NULL AS 'FolderFromName',
			NULL AS 'FolderToId',
			NULL AS 'FolderToName',
			2 AS 'Level'
		FROM 
			MntFolder AS tvaf 
			JOIN MntFolder AS ohlf ON ohlf.ParentFolderId = tvaf.FolderId
			JOIN MntFolder AS rf ON rf.ParentFolderId = ohlf.FolderId
			JOIN MntLocationType AS lt ON lt.LocationTypeID = rf.LocationTypeID
			JOIN MntFolder AS vlf ON vlf.ParentFolderID = rf.FolderID
		WHERE
			tvaf.Deleted IS NULL
			AND ohlf.Deleted IS NULL
			AND rf.Deleted IS NULL
			AND lt.Deleted IS NULL
			AND vlf.Deleted IS NULL
			AND tvaf.NameENU = '_TVA_Demonstrations'
			AND ohlf.NameENU = '_OverheadLine'


		UNION

		----Level 3 - OHLs
		SELECT 
			ohlf.FolderId,
			ohlf.NameENU AS 'FolderName',
			ohlf.ParentFolderId,
			ohl.AssetId AS 'OhlId',
			s1.FolderId AS 'FolderFromId',
			s1.NameENU AS 'FolderFromName',
			s2.FolderId AS 'FolderToId',
			s2.NameENU AS 'FolderToName',
			3 AS 'Level'
		FROM 
			MntFolder AS tvaf 
			JOIN MntFolder AS ohlrf ON ohlrf.ParentFolderId = tvaf.FolderId
			JOIN MntFolder AS rf ON rf.ParentFolderId = ohlrf.FolderId
			JOIN MntLocationType AS lt ON lt.LocationTypeID = rf.LocationTypeID
			JOIN MntFolder AS vlf ON vlf.ParentFolderID = rf.FolderID
			JOIN MntFolder AS ohlf ON ohlf.ParentFolderId = vlf.FolderId
			JOIN MntAsset AS ohl ON ohl.FolderId = ohlf.FolderId
			JOIN MntAssetType AS ohlat ON ohlat.AssetTypeID = ohl.AssetTypeId
			LEFT JOIN AmObLineSpan AS ls ON ohl.AssetId = ls.AssetID AND ls.Deleted IS NULL
			LEFT JOIN MntFolder AS s1 ON ls.ObjectFromID = s1.FolderId AND s1.Deleted IS NULL
			LEFT JOIN MntFolder AS s2 ON ls.ObjectToID = s2.FolderId AND s2.Deleted IS NULL
		WHERE
			tvaf.Deleted IS NULL
			AND ohlrf.Deleted IS NULL
			AND rf.Deleted IS NULL
			AND lt.Deleted IS NULL
			AND ohlf.Deleted IS NULL
			AND ohl.Deleted IS NULL
			AND tvaf.NameENU = '_TVA_Demonstrations'
			AND ohlrf.NameENU = '_OverheadLine'
			AND ohlat.NameENU = 'Overhead Line'


		UNION


		----Level 4 - OHL segments
		SELECT 
			ohls.FolderId,
			ohls.NameENU AS 'FolderName',
			ohls.ParentFolderId,
			NULL AS 'OhlId',
			NULL AS 'FolderFromId',
			NULL AS 'FolderFromName',
			NULL AS 'FolderToId',
			NULL AS 'FolderToName',
			4 AS 'Level'
		FROM 
			 MntFolder AS tvaf 
			JOIN MntFolder AS ohlrf ON ohlrf.ParentFolderId = tvaf.FolderId
			JOIN MntFolder AS rf ON rf.ParentFolderId = ohlrf.FolderId
			JOIN MntLocationType AS lt ON lt.LocationTypeID = rf.LocationTypeID
			JOIN MntFolder AS vlf ON vlf.ParentFolderID = rf.FolderID
			JOIN MntFolder AS ohlf ON ohlf.ParentFolderId = vlf.FolderId
			JOIN MntFolder AS ohls ON ohls.ParentFolderId = ohlf.FolderId

		WHERE
			tvaf.Deleted IS NULL
			AND ohlrf.Deleted IS NULL
			AND rf.Deleted IS NULL
			AND lt.Deleted IS NULL
			AND ohlf.Deleted IS NULL
			AND ohls.Deleted IS NULL
			AND tvaf.NameENU = '_TVA_Demonstrations'
			AND ohlrf.NameENU = '_OverheadLine'



)



--GO



GO
/****** Object:  UserDefinedFunction [web].[OhlPhasesList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE FUNCTION [web].[OhlPhasesList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	

	SELECT 
		ohl.AssetId AS 'OhlId',
		ohl.Name AS 'OhlName',
		ll.ItemIndex,
		s.AssetId,
		s.Name,
		s.InternalRefNumber,
		vl.DisplayENU AS 'VoltageLevel',
		SUBSTRING(pdpogl.name, 7, 1) AS 'Phase',
		CASE 
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L33'

			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L31'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D31'

			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Srednja' THEN 'S'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-leva' THEN 'D21'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-srednja' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-desna' THEN 'D23'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Levo-desna' THEN 'L21'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Levo-srednja' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Leva-leva' THEN 'L23'

			WHEN eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN eipoh.DisplayB = 'Srednja' THEN 'S'
		END AS 'PositionBegin',
			CASE 
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Gornja' AND eikrh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Srednja' AND eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Donja' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Gornja' AND eikrh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Srednja' AND eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Donja' AND eikrh.DisplayB = 'Leva' THEN 'L33'

			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L31'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D31'

			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Srednja' THEN 'S'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-leva' THEN 'D21'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-srednja' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-desna' THEN 'D23'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Levo-desna' THEN 'L21'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Levo-srednja' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Leva-leva' THEN 'L23'

			WHEN eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN eikrh.DisplayB = 'Srednja' THEN 'S'

		END AS 'PositionEnd',
		p1.GPS_Latitude 'Pole1Latitude',
		p1.GPS_Longitude AS 'Pole1Longitude',
		p2.GPS_Latitude AS 'Pole2Latitude',
		p2.GPS_Longitude AS 'Pole2Longitude'

	FROM 
		MntAsset AS s
		JOIN AmObLineSpan AS ls ON ls.AssetID = s.AssetID
		JOIN MntAssetType AS sat ON sat.AssetTypeID = s.AssetTypeId
		JOIN MntTechnology AS st ON st.MntTechnologyID = sat.MntTechnologyID
		LEFT JOIN MntDevice AS d ON d.AssetID = s.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem AS vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		JOIN MntAsset AS p1 ON p1.AssetId = ls.ObjectFromID
		JOIN MntAsset AS p2 ON p2.AssetId = ls.ObjectToID
		LEFT JOIN AmObPole AS pp1 ON pp1.AssetID = p1.AssetId AND pp1.Deleted IS NULl
		LEFT JOIN AmObPole AS pp2 ON pp2.AssetID = p2.AssetId AND pp2.Deleted IS NULL

		JOIN MntAsset AS ohl ON ohl.AssetId = s.ParentAssetId
		JOIN AmLineLinks AS ll on ll.LinkObjectID = s.AssetId 
		
		LEFT JOIN MntRefItem AS pt1 ON pt1.RefItemID = pp1.PoleFormID AND pt1.Deleted IS NULL
		LEFT JOIN MntRefItem AS pt2 ON pt2.RefItemID = pp2.PoleFormID AND pt2.Deleted IS NULL

		JOIN MntPropDef AS pdpogl ON pdpogl.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpogl ON pdpogl.MntPropDefID = pvpogl.MntPropDefID AND pvpogl.ObjectID = s.AssetID AND pvpogl.deleted IS NULL
		JOIN MntPropEnumItem AS eigl ON CAST(eigl.MntPropEnumItemID AS NVARCHAR(36)) = pvpogl.PropValue AND eigl.Deleted IS NULL
		JOIN MntPropDef AS pdpov ON pdpov.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpov ON pdpov.MntPropDefID = pvpov.MntPropDefID AND pvpov.ObjectID = s.AssetID AND pvpov.deleted IS NULL
		JOIN MntPropEnumItem AS eipov ON CAST(eipov.MntPropEnumItemID AS NVARCHAR(36)) = pvpov.PropValue AND eipov.Deleted IS NULL
		JOIN MntPropDef AS pdpoh ON pdpoh.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpoh on pdpoh.MntPropDefID = pvpoh.MntPropDefID AND pvpoh.ObjectID = s.AssetID AND pvpoh.deleted IS NULL
		JOIN MntPropEnumItem AS eipoh ON CAST(eipoh.MntPropEnumItemID AS NVARCHAR(36)) = pvpoh.PropValue AND eipoh.Deleted IS NULL

		JOIN MntPropDef AS pdkrgl ON pdkrgl.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrgl ON pdkrgl.MntPropDefID = pvkrgl.MntPropDefID AND pvkrgl.ObjectID = s.AssetID AND pvkrgl.deleted IS NULL
		JOIN MntPropEnumItem AS eikrgl ON CAST(eikrgl.MntPropEnumItemID AS NVARCHAR(36)) = pvkrgl.PropValue AND eikrgl.Deleted IS NULL
		JOIN MntPropDef AS pdkrv ON pdkrv.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrv ON pdkrv.MntPropDefID = pvkrv.MntPropDefID AND pvkrv.ObjectID = s.AssetID AND pvkrv.deleted IS NULL
		JOIN MntPropEnumItem AS eikrv ON CAST(eikrv.MntPropEnumItemID AS NVARCHAR(36)) = pvkrv.PropValue AND eikrv.Deleted IS NULL
		JOIN MntPropDef AS pdkrh ON pdkrh.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrh ON pdkrh.MntPropDefID = pvkrh.MntPropDefID AND pvkrh.ObjectID = s.AssetID AND pvkrh.deleted IS NULL
		JOIN MntPropEnumItem AS eikrh ON CAST(eikrh.MntPropEnumItemID AS NVARCHAR(36)) = pvkrh.PropValue AND eikrh.Deleted IS NULL
	WHERE
		s.Deleted IS NULL
		AND p1.Deleted IS NULL
		AND ls.Deleted IS NULL
		AND s.Deleted IS NULL
		AND sat.Deleted IS NULL
		AND st.Deleted IS NULL
		AND ll.Deleted IS NULL
		AND ll.LinkType = 3
		AND ll.AssetID = ohl.AssetId
		AND st.ShortName = 'SPAN'
		AND Pdpogl.Name  = 'EMS_PO0_S_LOK_GL'
		AND pdpov.Name = 'EMS_PO0_S_LOK_V'
		AND pdpoh.Name = 'EMS_PO0_S_LOK_H'
		AND pdkrgl.Name  = 'EMS_KR0_S_LOK_GL'
		AND pdkrv.Name = 'EMS_KR0_S_LOK_V'
		AND pdkrh.Name = 'EMS_KR0_S_LOK_H'


	UNION

	SELECT 
		ohl.AssetId AS 'OhlId',
		ohl.Name AS 'OhlName',
		ll.ItemIndex,
		s.AssetId,
		s.Name,
		s.InternalRefNumber,
		vl.DisplayENU AS 'VoltageLevel',
		SUBSTRING(pdpogl.name, 7, 1) AS 'Phase',
		CASE 
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L33'

			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L31'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D31'

			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Srednja' THEN 'S'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-leva' THEN 'D21'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-srednja' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-desna' THEN 'D23'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Levo-desna' THEN 'L21'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Levo-srednja' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Leva-leva' THEN 'L23'

			WHEN eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN eipoh.DisplayB = 'Srednja' THEN 'S'
		END AS 'PositionBegin',
			CASE 
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Gornja' AND eikrh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Srednja' AND eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Donja' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Gornja' AND eikrh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Srednja' AND eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Donja' AND eikrh.DisplayB = 'Leva' THEN 'L33'

			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L31'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D31'

			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Srednja' THEN 'S'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-leva' THEN 'D21'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-srednja' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-desna' THEN 'D23'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Levo-desna' THEN 'L21'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Levo-srednja' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Leva-leva' THEN 'L23'

			WHEN eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN eikrh.DisplayB = 'Srednja' THEN 'S'

		END AS 'PositionEnd',
		p1.GPS_Latitude 'Pole1Latitude',
		p1.GPS_Longitude AS 'Pole1Longitude',
		p2.GPS_Latitude AS 'Pole2Latitude',
		p2.GPS_Longitude AS 'Pole2Longitude'

	FROM 
		MntAsset AS s
		JOIN AmObLineSpan AS ls ON ls.AssetID = s.AssetID
		JOIN MntAssetType AS sat ON sat.AssetTypeID = s.AssetTypeId
		JOIN MntTechnology AS st ON st.MntTechnologyID = sat.MntTechnologyID
		LEFT JOIN MntDevice AS d ON d.AssetID = s.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem AS vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		JOIN MntAsset AS p1 ON p1.AssetId = ls.ObjectFromID
		JOIN MntAsset AS p2 ON p2.AssetId = ls.ObjectToID
		LEFT JOIN AmObPole AS pp1 ON pp1.AssetID = p1.AssetId AND pp1.Deleted IS NULl
		LEFT JOIN AmObPole AS pp2 ON pp2.AssetID = p2.AssetId AND pp2.Deleted IS NULL

		JOIN MntAsset AS ohl ON ohl.AssetId = s.ParentAssetId
		JOIN AmLineLinks AS ll on ll.LinkObjectID = s.AssetId 
		
		LEFT JOIN MntRefItem AS pt1 ON pt1.RefItemID = pp1.PoleFormID AND pt1.Deleted IS NULL
		LEFT JOIN MntRefItem AS pt2 ON pt2.RefItemID = pp2.PoleFormID AND pt2.Deleted IS NULL

		JOIN MntPropDef AS pdpogl ON pdpogl.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpogl ON pdpogl.MntPropDefID = pvpogl.MntPropDefID AND pvpogl.ObjectID = s.AssetID AND pvpogl.deleted IS NULL
		JOIN MntPropEnumItem AS eigl ON CAST(eigl.MntPropEnumItemID AS NVARCHAR(36)) = pvpogl.PropValue AND eigl.Deleted IS NULL
		JOIN MntPropDef AS pdpov ON pdpov.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpov ON pdpov.MntPropDefID = pvpov.MntPropDefID AND pvpov.ObjectID = s.AssetID AND pvpov.deleted IS NULL
		JOIN MntPropEnumItem AS eipov ON CAST(eipov.MntPropEnumItemID AS NVARCHAR(36)) = pvpov.PropValue AND eipov.Deleted IS NULL
		JOIN MntPropDef AS pdpoh ON pdpoh.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpoh on pdpoh.MntPropDefID = pvpoh.MntPropDefID AND pvpoh.ObjectID = s.AssetID AND pvpoh.deleted IS NULL
		JOIN MntPropEnumItem AS eipoh ON CAST(eipoh.MntPropEnumItemID AS NVARCHAR(36)) = pvpoh.PropValue AND eipoh.Deleted IS NULL

		JOIN MntPropDef AS pdkrgl ON pdkrgl.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrgl ON pdkrgl.MntPropDefID = pvkrgl.MntPropDefID AND pvkrgl.ObjectID = s.AssetID AND pvkrgl.deleted IS NULL
		JOIN MntPropEnumItem AS eikrgl ON CAST(eikrgl.MntPropEnumItemID AS NVARCHAR(36)) = pvkrgl.PropValue AND eikrgl.Deleted IS NULL
		JOIN MntPropDef AS pdkrv ON pdkrv.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrv ON pdkrv.MntPropDefID = pvkrv.MntPropDefID AND pvkrv.ObjectID = s.AssetID AND pvkrv.deleted IS NULL
		JOIN MntPropEnumItem AS eikrv ON CAST(eikrv.MntPropEnumItemID AS NVARCHAR(36)) = pvkrv.PropValue AND eikrv.Deleted IS NULL
		JOIN MntPropDef AS pdkrh ON pdkrh.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrh ON pdkrh.MntPropDefID = pvkrh.MntPropDefID AND pvkrh.ObjectID = s.AssetID AND pvkrh.deleted IS NULL
		JOIN MntPropEnumItem AS eikrh ON CAST(eikrh.MntPropEnumItemID AS NVARCHAR(36)) = pvkrh.PropValue AND eikrh.Deleted IS NULL
	WHERE
		s.Deleted IS NULL
		AND p1.Deleted IS NULL
		AND ls.Deleted IS NULL
		AND s.Deleted IS NULL
		AND sat.Deleted IS NULL
		AND st.Deleted IS NULL
		AND d.Deleted IS NULL
		AND ll.Deleted IS NULL
		AND ll.LinkType = 3
		AND ll.AssetID = ohl.AssetId
		AND st.ShortName = 'SPAN'
		AND Pdpogl.Name  = 'EMS_PO4_S_LOK_GL'
		AND pdpov.Name = 'EMS_PO4_S_LOK_V'
		AND pdpoh.Name = 'EMS_PO4_S_LOK_H'
		AND pdkrgl.Name  = 'EMS_KR4_S_LOK_GL'
		AND pdkrv.Name = 'EMS_KR4_S_LOK_V'
		AND pdkrh.Name = 'EMS_KR4_S_LOK_H'


	UNION


	SELECT 
		ohl.AssetId AS 'OhlId',
		ohl.Name AS 'OhlName',
		ll.ItemIndex,
		s.AssetId,
		s.Name,
		s.InternalRefNumber,
		vl.DisplayENU AS 'VoltageLevel',
		SUBSTRING(pdpogl.name, 7, 1) AS 'Phase',
		CASE 
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'JELA%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L33'

			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L31'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D31'

			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'PORTALNI%' AND eipoh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt1.DisplayB LIKE 'IPSILON%' AND eipoh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Srednja' THEN 'S'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-leva' THEN 'D21'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-srednja' THEN 'D22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Desno-desna' THEN 'D23'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Levo-desna' THEN 'L21'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Levo-srednja' THEN 'L22'
			WHEN pt1.DisplayB LIKE 'Donau%' AND eipov.DisplayB = 'U ravni' AND eipoh.DisplayB = 'Leva-leva' THEN 'L23'

			WHEN eipoh.DisplayB = 'Leva' THEN 'L22'
			WHEN eipoh.DisplayB = 'Desna' THEN 'D22'
			WHEN eipoh.DisplayB = 'Srednja' THEN 'S'
		END AS 'PositionBegin',
			CASE 
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Gornja' AND eikrh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Srednja' AND eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Donja' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Gornja' AND eikrh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Srednja' AND eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'JELA%' AND eikrv.DisplayB = 'Donja' AND eikrh.DisplayB = 'Leva' THEN 'L33'

			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Leva' THEN 'L11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Gornja' AND eipoh.DisplayB = 'Desna' THEN 'D11'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Leva' THEN 'L13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Srednja' AND eipoh.DisplayB = 'Desna' THEN 'D13'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Leva' THEN 'L31'
			WHEN pt1.DisplayB LIKE 'BURE%' AND eipov.DisplayB = 'Donja' AND eipoh.DisplayB = 'Desna' THEN 'D31'

			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'PORTALNI%' AND eikrh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Leva' THEN 'L33'
			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Desna' THEN 'D33'
			WHEN pt2.DisplayB LIKE 'IPSILON%' AND eikrh.DisplayB = 'Srednja' THEN 'S'

			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Srednja' THEN 'S'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-leva' THEN 'D21'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-srednja' THEN 'D22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Desno-desna' THEN 'D23'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Levo-desna' THEN 'L21'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Levo-srednja' THEN 'L22'
			WHEN pt2.DisplayB LIKE 'Donau%' AND eikrv.DisplayB = 'U ravni' AND eikrh.DisplayB = 'Leva-leva' THEN 'L23'

			WHEN eikrh.DisplayB = 'Leva' THEN 'L22'
			WHEN eikrh.DisplayB = 'Desna' THEN 'D22'
			WHEN eikrh.DisplayB = 'Srednja' THEN 'S'

		END AS 'PositionEnd',
		p1.GPS_Latitude 'Pole1Latitude',
		p1.GPS_Longitude AS 'Pole1Longitude',
		p2.GPS_Latitude AS 'Pole2Latitude',
		p2.GPS_Longitude AS 'Pole2Longitude'

	FROM 
		MntAsset AS s
		JOIN AmObLineSpan AS ls ON ls.AssetID = s.AssetID
		JOIN MntAssetType AS sat ON sat.AssetTypeID = s.AssetTypeId
		JOIN MntTechnology AS st ON st.MntTechnologyID = sat.MntTechnologyID
		LEFT JOIN MntDevice AS d ON d.AssetID = s.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem AS vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		JOIN MntAsset AS p1 ON p1.AssetId = ls.ObjectFromID
		JOIN MntAsset AS p2 ON p2.AssetId = ls.ObjectToID
		LEFT JOIN AmObPole AS pp1 ON pp1.AssetID = p1.AssetId AND pp1.Deleted IS NULl
		LEFT JOIN AmObPole AS pp2 ON pp2.AssetID = p2.AssetId AND pp2.Deleted IS NULL

		JOIN MntAsset AS ohl ON ohl.AssetId = s.ParentAssetId
		JOIN AmLineLinks AS ll on ll.LinkObjectID = s.AssetId 
		
		LEFT JOIN MntRefItem AS pt1 ON pt1.RefItemID = pp1.PoleFormID AND pt1.Deleted IS NULL
		LEFT JOIN MntRefItem AS pt2 ON pt2.RefItemID = pp2.PoleFormID AND pt2.Deleted IS NULL

		JOIN MntPropDef AS pdpogl ON pdpogl.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpogl ON pdpogl.MntPropDefID = pvpogl.MntPropDefID AND pvpogl.ObjectID = s.AssetID AND pvpogl.deleted IS NULL
		JOIN MntPropEnumItem AS eigl ON CAST(eigl.MntPropEnumItemID AS NVARCHAR(36)) = pvpogl.PropValue AND eigl.Deleted IS NULL
		JOIN MntPropDef AS pdpov ON pdpov.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpov ON pdpov.MntPropDefID = pvpov.MntPropDefID AND pvpov.ObjectID = s.AssetID AND pvpov.deleted IS NULL
		JOIN MntPropEnumItem AS eipov ON CAST(eipov.MntPropEnumItemID AS NVARCHAR(36)) = pvpov.PropValue AND eipov.Deleted IS NULL
		JOIN MntPropDef AS pdpoh ON pdpoh.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvpoh on pdpoh.MntPropDefID = pvpoh.MntPropDefID AND pvpoh.ObjectID = s.AssetID AND pvpoh.deleted IS NULL
		JOIN MntPropEnumItem AS eipoh ON CAST(eipoh.MntPropEnumItemID AS NVARCHAR(36)) = pvpoh.PropValue AND eipoh.Deleted IS NULL

		JOIN MntPropDef AS pdkrgl ON pdkrgl.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrgl ON pdkrgl.MntPropDefID = pvkrgl.MntPropDefID AND pvkrgl.ObjectID = s.AssetID AND pvkrgl.deleted IS NULL
		JOIN MntPropEnumItem AS eikrgl ON CAST(eikrgl.MntPropEnumItemID AS NVARCHAR(36)) = pvkrgl.PropValue AND eikrgl.Deleted IS NULL
		JOIN MntPropDef AS pdkrv ON pdkrv.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrv ON pdkrv.MntPropDefID = pvkrv.MntPropDefID AND pvkrv.ObjectID = s.AssetID AND pvkrv.deleted IS NULL
		JOIN MntPropEnumItem AS eikrv ON CAST(eikrv.MntPropEnumItemID AS NVARCHAR(36)) = pvkrv.PropValue AND eikrv.Deleted IS NULL
		JOIN MntPropDef AS pdkrh ON pdkrh.TypeID = sat.MntGroupTypeID
		JOIN MntPropValue AS pvkrh ON pdkrh.MntPropDefID = pvkrh.MntPropDefID AND pvkrh.ObjectID = s.AssetID AND pvkrh.deleted IS NULL
		JOIN MntPropEnumItem AS eikrh ON CAST(eikrh.MntPropEnumItemID AS NVARCHAR(36)) = pvkrh.PropValue AND eikrh.Deleted IS NULL
	WHERE
		s.Deleted IS NULL
		AND p1.Deleted IS NULL
		AND ls.Deleted IS NULL
		AND s.Deleted IS NULL
		AND sat.Deleted IS NULL
		AND st.Deleted IS NULL
		AND d.Deleted IS NULL
		AND ll.Deleted IS NULL
		AND ll.LinkType = 3
		AND ll.AssetID = ohl.AssetId
		AND st.ShortName = 'SPAN'
		AND Pdpogl.Name  = 'EMS_PO8_S_LOK_GL'
		AND pdpov.Name = 'EMS_PO8_S_LOK_V'
		AND pdpoh.Name = 'EMS_PO8_S_LOK_H'
		AND pdkrgl.Name  = 'EMS_KR8_S_LOK_GL'
		AND pdkrv.Name = 'EMS_KR8_S_LOK_V'
		AND pdkrh.Name = 'EMS_KR8_S_LOK_H'


)







GO
/****** Object:  UserDefinedFunction [web].[OhlPolesList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE FUNCTION [web].[OhlPolesList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		ca.AssetId AS 'OhlId', 
		ca.Name AS 'OhlName', 
		NULL AS 'ShortName', 
		pf.NameENU AS 'Region',
		vl.ShortName AS 'VoltageLevel', 
		p.AssetID AS 'PoleId',
		ll.ItemIndex,
		p.Name AS 'PoleName',
		--(SELECT COUNT(*) FROM MntLink AS l WHERE l.Deleted IS NULL AND l.LinkTypeID = '97B11A03-06B6-4165-AC9C-3FC82DC64493' AND l.ObjectSrcID = p.assetID)
		(select count(*) From MntAsset WHERE ParentAssetID = p.assetID and deleted is NULL) AS 'Sys',
		1 AS 'MaxSys',
		0 'IsPortal',
		cmhi.AlertClassIndex,
		ISNULL(p.GPS_Latitude, 0) AS 'Latitude',
		ISNULL(p.GPS_Longitude, 0) AS 'Longitude',
		f1.FolderId AS 'ObjectFromFolderId',
		f1.NameENU + ' (' + ISNULL(f1.SapTplNr, '/') +  ')' AS 'ObjectFromName',
		f1.GPS_Latitude AS 'ObjectFromLatitude',
		f1.GPS_Longitude AS 'ObjectFromLongitude',
		f2.FolderId AS 'ObjectToFolderId',
		f2.NameENU + ' (' + ISNULL(f2.SapTplNr, '/') + ')' AS 'ObjectToNameB',
		f2.GPS_Latitude AS 'ObjectToLatitude',
		f2.GPS_Longitude AS 'ObjectToLongitude'
	FROM
		MntAsset AS ca 
		JOIN MntAssetType AS cat ON cat.AssetTypeID = ca.AssetTypeID
		LEFT JOIN MntDevice AS d ON d.AssetID = ca.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		LEFT JOIN AmObLineSpan AS ls ON ls.AssetID = ca.AssetID AND ls.Deleted IS NULL
		LEFT JOIN MntFolder AS f1 ON ls.ObjectFromID = f1.FolderId AND f1.Deleted IS NULL
		LEFT JOIN MntFolder AS f2 ON ls.ObjectToID = f2.FolderId AND f2.Deleted IS NULL
		JOIN AmLineLinks AS ll ON ll.AssetID = ca.AssetId
		JOIN MntAsset AS p ON ll.LinkObjectID = p.AssetId
		JOIN MntAssetType AS pat ON pat.AssetTypeID = p.AssetTypeId
		JOIN MntFolder AS pf ON pf.FolderID = p.FolderID
		LEFT JOIN CmHealthIndex AS cmhi ON cmhi.HealthIndexID = p.AssetId AND cmhi.Deleted IS NULL

		JOIN MntFolderPath AS fp ON ca.FolderID = fp.FolderID
		--JOIN AmObPole AS po ON po.AssetID = p.AssetId
	WHERE
		ca.Deleted IS NULL
		AND cat.Deleted IS NULL
		
		AND ll.Deleted IS NULL
		AND p.Deleted IS NULL
		AND pat.Deleted IS NULL
		AND fp.Deleted IS NULL
		AND pf.Deleted IS NULL
		--AND cat.NameENU = 'Overhead Line'
		AND ll.LinkType = 1
		AND cat.NameENU = 'Overheadline Feeder'
		AND ca.FolderId = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
)






GO
/****** Object:  UserDefinedFunction [web].[OhlPolesListEE]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE FUNCTION [web].[OhlPolesListEE](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		ca.AssetId AS 'OhlId', 
		ca.Name AS 'OhlName', 
		NULL AS 'ShortName', 
		pf.NameENU AS 'Region',
		vl.ShortName AS 'VoltageLevel', 
		p.AssetID AS 'PoleId',
		ll.ItemIndex,
		p.Name AS 'PoleName',
		--(SELECT COUNT(*) FROM MntLink AS l WHERE l.Deleted IS NULL AND l.LinkTypeID = '97B11A03-06B6-4165-AC9C-3FC82DC64493' AND l.ObjectSrcID = p.assetID)
		(select count(*) From MntAsset WHERE ParentAssetID = p.assetID and deleted is NULL) AS 'Sys',
		1 AS 'MaxSys',
		0 'IsPortal',
		cmhi.AlertClassIndex,
		ISNULL(p.GPS_Latitude, 0) AS 'Latitude',
		ISNULL(p.GPS_Longitude, 0) AS 'Longitude',
		f1.FolderId AS 'ObjectFromFolderId',
		f1.NameENU + ' (' + ISNULL(f1.SapTplNr, '/') +  ')' AS 'ObjectFromName',
		f1.GPS_Latitude AS 'ObjectFromLatitude',
		f1.GPS_Longitude AS 'ObjectFromLongitude',
		f2.FolderId AS 'ObjectToFolderId',
		f2.NameENU + ' (' + ISNULL(f2.SapTplNr, '/') + ')' AS 'ObjectToNameB',
		f2.GPS_Latitude AS 'ObjectToLatitude',
		f2.GPS_Longitude AS 'ObjectToLongitude'
	FROM
		MntAsset AS ca 
		JOIN MntAssetType AS cat ON cat.AssetTypeID = ca.AssetTypeID
		LEFT JOIN MntDevice AS d ON d.AssetID = ca.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		LEFT JOIN AmObLineSpan AS ls ON ls.AssetID = ca.AssetID AND ls.Deleted IS NULL
		LEFT JOIN MntFolder AS f1 ON ls.ObjectFromID = f1.FolderId AND f1.Deleted IS NULL
		LEFT JOIN MntFolder AS f2 ON ls.ObjectToID = f2.FolderId AND f2.Deleted IS NULL
		JOIN AmLineLinks AS ll ON ll.AssetID = ca.AssetId
		JOIN MntAsset AS p ON ll.LinkObjectID = p.AssetId
		JOIN MntAssetType AS pat ON pat.AssetTypeID = p.AssetTypeId
		JOIN MntFolder AS pf ON pf.FolderID = p.FolderID
		LEFT JOIN CmHealthIndex AS cmhi ON cmhi.HealthIndexID = p.AssetId AND cmhi.Deleted IS NULL

		JOIN MntFolderPath AS fp ON ca.FolderID = fp.FolderID
		--JOIN AmObPole AS po ON po.AssetID = p.AssetId
	WHERE
		ca.Deleted IS NULL
		AND cat.Deleted IS NULL
		
		AND ll.Deleted IS NULL
		AND p.Deleted IS NULL
		AND pat.Deleted IS NULL
		AND fp.Deleted IS NULL
		AND pf.Deleted IS NULL
		--AND cat.NameENU = 'Overhead Line'
		AND ll.LinkType = 1
		AND cat.NameENU = 'Overheadline Feeder'
		AND ca.FolderId = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
)






GO
/****** Object:  UserDefinedFunction [web].[OhlPolesListTVA]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




CREATE FUNCTION [web].[OhlPolesListTVA](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		ca.AssetId AS 'OhlId', 
		ca.Name AS 'OhlName', 
		NULL AS 'ShortName', 
		pf.NameENU AS 'Region',
		vl.ShortName AS 'VoltageLevel', 
		p.AssetID AS 'PoleId',
		ll.ItemIndex,
		p.Name AS 'PoleName',
		--(SELECT COUNT(*) FROM MntLink AS l WHERE l.Deleted IS NULL AND l.LinkTypeID = '97B11A03-06B6-4165-AC9C-3FC82DC64493' AND l.ObjectSrcID = p.assetID)
		ll.nmbElements AS 'Sys',
		1 AS 'MaxSys',
		0 'IsPortal',
		cmhi.AlertClassIndex,
		ISNULL(p.GPS_Latitude, 0) AS 'Latitude',
		ISNULL(p.GPS_Longitude, 0) AS 'Longitude',
		f1.FolderId AS 'ObjectFromFolderId',
		f1.NameENU + ' (' + ISNULL(f1.SapTplNr, '/') +  ')' AS 'ObjectFromName',
		f1.GPS_Latitude AS 'ObjectFromLatitude',
		f1.GPS_Longitude AS 'ObjectFromLongitude',
		f2.FolderId AS 'ObjectToFolderId',
		f2.NameENU + ' (' + ISNULL(f2.SapTplNr, '/') + ')' AS 'ObjectToNameB',
		f2.GPS_Latitude AS 'ObjectToLatitude',
		f2.GPS_Longitude AS 'ObjectToLongitude'
	FROM
		MntAsset AS ca 
		JOIN MntAssetType AS cat ON cat.AssetTypeID = ca.AssetTypeID
		LEFT JOIN MntDevice AS d ON d.AssetID = ca.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		LEFT JOIN AmObLineSpan AS ls ON ls.AssetID = ca.AssetID AND ls.Deleted IS NULL
		LEFT JOIN MntFolder AS f1 ON ls.ObjectFromID = f1.FolderId AND f1.Deleted IS NULL
		LEFT JOIN MntFolder AS f2 ON ls.ObjectToID = f2.FolderId AND f2.Deleted IS NULL
		JOIN AmLineLinks AS ll ON ll.AssetID = ca.AssetId
		JOIN MntAsset AS p ON ll.LinkObjectID = p.AssetId
		JOIN MntAssetType AS pat ON pat.AssetTypeID = p.AssetTypeId
		JOIN MntFolder AS pf ON pf.FolderID = p.FolderID
		LEFT JOIN CmHealthIndex AS cmhi ON cmhi.HealthIndexID = p.AssetId AND cmhi.Deleted IS NULL

		JOIN MntFolderPath AS fp ON ca.FolderID = fp.FolderID
		--JOIN AmObPole AS po ON po.AssetID = p.AssetId
	WHERE
		ca.Deleted IS NULL
		AND cat.Deleted IS NULL
		
		AND ll.Deleted IS NULL
		AND p.Deleted IS NULL
		AND pat.Deleted IS NULL
		AND fp.Deleted IS NULL
		AND pf.Deleted IS NULL
		AND cat.NameENU = 'Overhead Line'
		AND ll.LinkType = 1

)







GO
/****** Object:  UserDefinedFunction [web].[OhlProtectionWiresList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

--USE [IpsEnergy192_EMS_2018]
--GO
--/****** Object:  UserDefinedFunction [web].[OhlProtectionWiresList]    Script Date: 24-Oct-19 10:13:30 AM ******/
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO



CREATE FUNCTION [web].[OhlProtectionWiresList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 	DISTINCT
		ohl.AssetId AS 'OhlId',
		ohl.Name AS 'OhlName',
		pw.AssetId,
		pw.Name,
		pw.InternalRefNumber,
		pwat.NameB AS 'AssetTypeName',
		CASE
			WHEN pt1.DisplayB LIKE 'Bure%' AND eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Leva' THEN 'L1'
			WHEN pt1.DisplayB LIKE 'Bure%' AND eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Desna' THEN 'D1'
			WHEN pt1.DisplayB LIKE 'Bure%' AND eiv.DisplayB = 'Gornja' AND eih.DisplayB = 'Leva' THEN 'L1'
			WHEN pt1.DisplayB LIKE 'Bure%' AND eiv.DisplayB = 'Gornja' AND eih.DisplayB = 'Desna' THEN 'D1'

			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Leva' THEN 'L1'
			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Desna' THEN 'D1'
			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Srednja' THEN 'S1'
			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Desno-leva' THEN 'D1'
			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Desno-srednja' THEN 'D2'
			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Desno-desna' THEN 'D3'
			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Levo-desna' THEN 'L1'
			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Levo-srednja' THEN 'L2'
			WHEN eiv.DisplayB = 'U ravni' AND eih.DisplayB = 'Desno-desna' THEN 'L3'

			WHEN eiv.DisplayB = 'Gornja' AND eih.DisplayB = 'Desna' THEN 'D2'
			WHEN eiv.DisplayB = 'Gornja' AND eih.DisplayB = 'Leva' THEN 'L2'
			WHEN eiv.DisplayB = 'Gornja' AND eih.DisplayB = 'Srednja' THEN 'S2'

			WHEN eiv.DisplayB = 'Srednja' AND eih.DisplayB = 'Desna' THEN 'D2'
			WHEN eiv.DisplayB = 'Srednja' AND eih.DisplayB = 'Leva' THEN 'L2'
			WHEN eiv.DisplayB = 'Srednja' AND eih.DisplayB = 'Srednja' THEN 'S2'
		END AS 'Position',
		eipwt.DisplayB AS 'Type',
		p1.name AS 'Pole1Name',
		p2.Name AS 'Pole2Name',
		p1.AssetId AS 'Pole1Id', 
		p2.AssetId AS 'Pole2Id',
		p1.GPS_Latitude 'Pole1Latitude',
		p1.GPS_Longitude AS 'Pole1Longitude',
		p2.GPS_Latitude AS 'Pole2Latitude',
		p2.GPS_Longitude AS 'Pole2Longitude'
	FROM 
		MntAsset AS pw
		JOIN AmObLineSpan AS ls ON ls.AssetID = pw.AssetID
		JOIN MntAssetType pwat ON pwat.AssetTypeID = pw.AssetTypeId
		JOIN MntTechnology pwt ON pwt.MntTechnologyID = pwat.MntTechnologyID
		LEFT JOIN MntDevice AS d ON d.AssetID = pw.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem AS vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		JOIN MntAsset AS p1 ON p1.AssetId = ls.ObjectFromID
		JOIN MntAsset AS p2 ON p2.AssetId = ls.ObjectToID

		LEFT JOIN AmObPole AS pp1 ON pp1.AssetID = p1.AssetId AND pp1.Deleted IS NULl
		LEFT JOIN MntRefItem AS pt1 ON pt1.RefItemID = pp1.PoleFormID AND pt1.Deleted IS NULL

		JOIN MntPropDef AS pdpwt ON pdpwt.TypeID = pwat.MntGroupTypeID
		JOIN MntPropValue AS pvpwt ON pvpwt.MntPropDefID = pdpwt.MntPropDefID AND pvpwt.ObjectID = pw.AssetId
		JOIN MntPropEnumItem AS eipwt ON CAST(eipwt.MntPropEnumItemID AS NVARCHAR(36)) = pvpwt.PropValue

		JOIN MntPropDef AS pdgl ON pdgl.TypeID = pwat.MntGroupTypeID
		JOIN MntPropValue AS pvgl ON pdgl.MntPropDefID = pvgl.MntPropDefID AND pvgl.ObjectID = pw.AssetID AND pvgl.deleted IS NULL
		JOIN MntPropEnumItem AS eigl ON CAST(eigl.MntPropEnumItemID AS NVARCHAR(36)) = pvgl.PropValue AND eigl.Deleted IS NULL
		JOIN MntPropDef AS pdv ON pdv.TypeID = pwat.MntGroupTypeID
		JOIN MntPropValue AS pvv ON pdv.MntPropDefID = pvv.MntPropDefID AND pvv.ObjectID = pw.AssetID AND pvv.deleted IS NULL
		JOIN MntPropEnumItem AS eiv ON CAST(eiv.MntPropEnumItemID AS NVARCHAR(36)) = pvv.PropValue AND eiv.Deleted IS NULL
		JOIN MntPropDef AS pdh ON pdh.TypeID = pwat.MntGroupTypeID
		JOIN MntPropValue AS pvh ON pdh.MntPropDefID = pvh.MntPropDefID AND pvh.ObjectID = pw.AssetID AND pvh.deleted IS NULL
		JOIN MntPropEnumItem AS eih ON CAST(eih.MntPropEnumItemID AS NVARCHAR(36)) = pvh.PropValue AND eih.Deleted IS NULL
		JOIN MntLink AS dkp ON dkp.ObjectSrcID = pw.AssetId 
		JOIN MntAsset AS ohl ON ohl.AssetID = dkp.ObjectDstID
	WHERE
		pw.Deleted IS NULL
		AND ls.Deleted IS NULL
		AND pwat.Deleted IS NULL
		AND pwt.Deleted IS NULL
		AND p1.Deleted IS NULL
		AND p2.Deleted IS NULL
		AND pdpwt.Deleted IS NULL
		AND pvpwt.Deleted IS NULL
		AND eipwt.Deleted IS NULL
		AND dkp.Deleted IS NULL
		AND ohl.Deleted IS NULL
		AND dkp.LinkTypeID = '5D9B15B2-F9E7-451B-9C38-6C0FE60A1310'
		AND pdgl.Name = 'EMS_S_LOK_GL'
		AND pdv.Name = 'EMS_S_LOK_V'
		AND pdh.Name = 'EMS_S_LOK_H'
		AND pdpwt.Name = 'EMS_VRSTA'
		and pwt.ShortName = 'WIRE'

)





GO
/****** Object:  UserDefinedFunction [web].[OhlSpansList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE FUNCTION [web].[OhlSpansList](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		ohl.AssetId AS 'OhlId',
		psf.NameENU 'OhlName',
		--ohl.Name AS 'OhlName', 
		CASE when s.Comment LIKE 'Customer Premise%' THEN 'CP' ELSE  vl.DisplayENU END AS 'OhlVoltageLevel', 

		sat.NameENU AS 'Region',
		s.AssetID AS 'AssetId',
		ll.ItemIndex,
		s.Name AS 'AssetName',
		ls.ObjectFromID, 
		ls.ObjectToID,
		--CASE 
		--	WHEN fp.LocationPathENU LIKE '%EXM3B3-1/%' THEN 1
		--	WHEN fp.LocationPathENU LIKE '%EXM3B3-2/%' THEN 2
		--	WHEN fp.LocationPathENU LIKE '%EXM3B3-3/%' THEN 3
		--	END AS Lenght,
		ls.Lenght,
		CASE satd.DescriptionENU WHEN 'U/G Cable' THEN 'Underground' ELSE 'Overground' END AS 'NumberOfSystems', 
		CASE vl.DisplayENU WHEN '11 kV' THEN NULL WHEN 'LV' THEN 'Right' ELSE 'Left' END AS 'Position',
		ISNULL(p1.GPS_Latitude, 0) AS 'Pole1Latitude',
		ISNULL(p1.GPS_Longitude, 0) AS 'Pole1Longitude',
		ISNULL(p2.GPS_Latitude, 0) AS 'Pole2Latitude',
		ISNULL(p2.GPS_Longitude, 0) AS 'Pole2Longitude'
	FROM
	    MntAsset  AS ohl 
		JOIN MntAssetType AS ohlat ON ohlat.AssetTypeID = ohl.AssetTypeID 
		JOIN MntFolder AS f ON f.FolderID = ohl.FolderID
		JOIN AmLineLinks AS ll ON ll.AssetID = ohl.AssetId
		JOIN MntAsset AS b ON ll.LinkObjectID = b.AssetId AND b.Deleted IS NULL
		JOIN MntAsset AS s ON b.AssetId = s.ParentAssetId
		JOIN MntFolder AS sf ON sf.FolderId = s.FolderId
		JOIN MntFolder AS psf ON psf.FolderId = sf.ParentFolderId
		JOIN MntAssetType AS sat on sat.AssetTypeID = s.AssetTypeId
		JOIN MntFolderPath AS fp ON s.FolderId = fp.FolderId
		LEFT JOIN MntAssetTypeDescription AS satd ON sat.MntAssetTypeDescriptionID = satd.MntAssetTypeDescriptionID AND satd.Deleted IS NULL
		LEFT JOIN MntDevice AS d ON d.AssetID = s.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		JOIN AmObLineSpan AS ls ON ls.AssetID = s.AssetID
		JOIN MntAsset AS p1 ON p1.AssetId = ls.ObjectFromID AND p1.Deleted IS NULL
		JOIN MntAsset AS p2 ON p2.AssetId = ls.ObjectToID AND p2.Deleted IS NULL
	WHERE
		ohl.Deleted IS NULL
		AND ohlat.Deleted IS NULL
		AND f.Deleted IS NULL
		AND ll.Deleted IS NULL
		AND ls.Deleted IS NULL
		AND s.Deleted IS NULL
		and sat.Deleted is null
		AND sf.Deleted IS NULL
		AND psf.Deleted IS NULL
		AND ll.LinkType = 3
		AND ohlat.NameENU = 'Overheadline Feeder'

		AND ohl.FolderId = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
)






GO
/****** Object:  UserDefinedFunction [web].[OhlSpansListEE]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREaTE FUNCTION [web].[OhlSpansListEE](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		ohl.AssetId AS 'OhlId',
		psf.NameENU 'OhlName',
		--ohl.Name AS 'OhlName', 
		CASE when s.Comment LIKE 'Customer Premise%' THEN 'CP' ELSE  vl.DisplayENU END AS 'OhlVoltageLevel', 

		sat.NameENU AS 'Region',
		s.AssetID AS 'AssetId',
		ll.ItemIndex,
		s.Name AS 'AssetName',
		ls.ObjectFromID, 
		ls.ObjectToID,
		--CASE 
		--	WHEN fp.LocationPathENU LIKE '%EXM3B3-1/%' THEN 1
		--	WHEN fp.LocationPathENU LIKE '%EXM3B3-2/%' THEN 2
		--	WHEN fp.LocationPathENU LIKE '%EXM3B3-3/%' THEN 3
		--	END AS Lenght,
		ls.Lenght,
		CASE satd.DescriptionENU WHEN 'U/G Cable' THEN 'Underground' ELSE 'Overground' END AS 'NumberOfSystems', 
		CASE vl.DisplayENU WHEN '11 kV' THEN NULL WHEN 'LV' THEN 'Right' ELSE 'Left' END AS 'Position',
		ISNULL(p1.GPS_Latitude, 0) AS 'Pole1Latitude',
		ISNULL(p1.GPS_Longitude, 0) AS 'Pole1Longitude',
		ISNULL(p2.GPS_Latitude, 0) AS 'Pole2Latitude',
		ISNULL(p2.GPS_Longitude, 0) AS 'Pole2Longitude'
	FROM
	    MntAsset  AS ohl 
		JOIN MntAssetType AS ohlat ON ohlat.AssetTypeID = ohl.AssetTypeID 
		JOIN MntFolder AS f ON f.FolderID = ohl.FolderID
		JOIN AmLineLinks AS ll ON ll.AssetID = ohl.AssetId
		JOIN MntAsset AS b ON ll.LinkObjectID = b.AssetId AND b.Deleted IS NULL
		JOIN MntAsset AS s ON b.AssetId = s.ParentAssetId
		JOIN MntFolder AS sf ON sf.FolderId = s.FolderId
		JOIN MntFolder AS psf ON psf.FolderId = sf.ParentFolderId
		JOIN MntAssetType AS sat on sat.AssetTypeID = s.AssetTypeId
		JOIN MntFolderPath AS fp ON s.FolderId = fp.FolderId
		LEFT JOIN MntAssetTypeDescription AS satd ON sat.MntAssetTypeDescriptionID = satd.MntAssetTypeDescriptionID AND satd.Deleted IS NULL
		LEFT JOIN MntDevice AS d ON d.AssetID = s.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		JOIN AmObLineSpan AS ls ON ls.AssetID = s.AssetID
		JOIN MntAsset AS p1 ON p1.AssetId = ls.ObjectFromID AND p1.Deleted IS NULL
		JOIN MntAsset AS p2 ON p2.AssetId = ls.ObjectToID AND p2.Deleted IS NULL
	WHERE
		ohl.Deleted IS NULL
		AND ohlat.Deleted IS NULL
		AND f.Deleted IS NULL
		AND ll.Deleted IS NULL
		AND ls.Deleted IS NULL
		AND s.Deleted IS NULL
		and sat.Deleted is null
		AND sf.Deleted IS NULL
		AND psf.Deleted IS NULL
		AND ll.LinkType = 3
		AND ohlat.NameENU = 'Overheadline Feeder'

		AND ohl.FolderId = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
)






GO
/****** Object:  UserDefinedFunction [web].[OhlSpansListTVA]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

--USE [IpsEnergy193Demo]
--GO
--/****** Object:  UserDefinedFunction [web].[OhlSpansList]    Script Date: 20-Feb-20 2:14:17 PM ******/
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO



CREATE FUNCTION [web].[OhlSpansListTVA](@language SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		ohl.AssetId AS 'OhlId',
		ohl.Name 'OhlName',
		vl.ShortName AS 'OhlVoltageLevel',

		ohlf.NameENU AS 'Region',
		s.AssetID AS 'AssetId',
		ll.ItemIndex,
		s.Name AS 'AssetName',
		ls.ObjectFromID, 
		ls.ObjectToID,
		ls.Lenght AS 'Lenght',
		'1' AS 'NumberOfSystems', 
		NULL AS 'Position',
		ISNULL(p1.GPS_Latitude, 0) AS 'Pole1Latitude',
		ISNULL(p1.GPS_Longitude, 0) AS 'Pole1Longitude',
		ISNULL(p2.GPS_Latitude, 0) AS 'Pole2Latitude',
		ISNULL(p2.GPS_Longitude, 0) AS 'Pole2Longitude'
	FROM
	    MntAsset AS ohl 
		JOIN MntAssetType AS ohlat ON ohlat.AssetTypeID = ohl.AssetTypeID 
		JOIN MntFolder AS f ON f.FolderID = ohl.FolderID
		JOIN AmLineLinks AS ll ON ll.AssetID = ohl.AssetId
		JOIN MntAsset AS s ON ll.LinkObjectID = s.AssetId
		LEFT JOIN MntDevice AS d ON d.AssetID = ohl.AssetId AND d.Deleted IS NULL
		LEFT JOIN MntRefItem vl ON vl.RefItemID = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		JOIN AmObLineSpan AS ls ON ls.AssetID = s.AssetID
		JOIN MntAsset AS p1 ON p1.AssetId = ls.ObjectFromID AND p1.Deleted IS NULL
		JOIN MntAsset AS p2 ON p2.AssetId = ls.ObjectToID AND p2.Deleted IS NULL
		JOIN MntFolder vlf on vlf.folderid = f.parentFolderID
		join MntFolder ohlf on ohlf.folderID = vlf.parentFolderID
	WHERE
		ohl.Deleted IS NULL
		AND ohlat.Deleted IS NULL
		AND f.Deleted IS NULL
		AND ll.Deleted IS NULL
		AND ls.Deleted IS NULL
		AND vlf.Deleted IS NULL
		AND ohlf.Deleted IS NULL
		AND ll.LinkType = 3
		AND ohlat.NameENU = 'Overhead line'

		--AND ohl.FolderId = '4adaf311-a645-497a-92cc-5f2ada2a31d0'
)







GO
/****** Object:  UserDefinedFunction [web].[RelParBlockList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[RelParBlockList](@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [RelParBlockID],
		 [ParentRowID],
		 [RelParPatternID],
		 [Sort],
		 CASE WHEN @lang = 0 THEN COALESCE(BlockNameENU, BlockNameA, BlockNameB) 
				WHEN @lang = 1 THEN COALESCE(BlockNameA, BlockNameENU, BlockNameB) 
				WHEN @lang = 2 THEN COALESCE(BlockNameB, BlockNameENU, BlockNameA) END AS BlocName,

		 CASE WHEN @lang = 0 THEN COALESCE(BlockDescENU, BlockDescA, BlockDescB) 
				WHEN @lang = 1 THEN COALESCE(BlockDescA, BlockDescENU, BlockDescB) 
				WHEN @lang = 2 THEN COALESCE(BlockDescB, BlockDescENU, BlockDescA) END AS BlockDescription,
	
		[UserFlag]
	FROM 
		[dbo].[RelParBlock]
	WHERE
		[Deleted] is null
)

GO
/****** Object:  UserDefinedFunction [web].[RelParEnumList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RelParEnumList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(

	SELECT 
		[RelParEnumID]
		,[Deleted]
		,[RelParManufID]
		,[UserFlag]
		,[Version]
		,[EnumTag]
		,CASE WHEN @lang = 0 THEN COALESCE([DescENU], [DescA], [DescB]) 
			 WHEN @lang = 1 THEN COALESCE([DescA], [DescENU], [DescB]) 
			 WHEN @lang = 2 THEN COALESCE([DescB], [DescENU], [DescA]) END AS [Desc]
		,[LoginName]
		,[MachineName]
		,[DateCreated]
		,[DateLastUpdate]
		,[Comment]
		,[IpsUserName]

	FROM	
		[dbo].[RelParEnum]

)
GO
/****** Object:  UserDefinedFunction [web].[ReportObjectList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE FUNCTION [web].[ReportObjectList] (@lang SMALLINT)
RETURNS TABLE
AS

RETURN
(
	SELECT 
		 [ReportObjectID]
		,[ReportContext]
		,[Deleted]
		,CASE WHEN @lang = 0 THEN COALESCE(NameENU, NameA, NameB) 
			 WHEN @lang = 1 THEN COALESCE(NameA, NameENU, NameB) 
			 WHEN @lang = 2 THEN COALESCE(NameB, NameENU, NameA) END AS Name
	FROM 
		[dbo].[ReportObject]
	WHERE [Deleted] IS  NULL 
		AND ISNULL([Disabled] ,0) = 0
)

GO
/****** Object:  UserDefinedFunction [web].[ResChangeList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [web].[ResChangeList](@actionId uniqueidentifier,@resChangeId uniqueidentifier)
RETURNS TABLE
AS

RETURN
(
	select 
	a.ResChangeID,
	a.Nominal,
	b.Name as ResItemName,
	c.Description as ResTypeName,
	d.Description as ResGroupName,
  --  IIF(a.ParentObjectTable = 'WorkOrder', a.ParentObjectID, NULL) as WorkOrderID,
  --  IIF(a.ParentObjectTable = 'AssetType', a.ParentObjectID, NULL) as AssetTypeID,
  --  IIF(a.ParentObjectTable = 'PlanAction', a.ParentObjectID, NULL) as PlanActionID,
  --  IIF(a.ParentObjectTable = 'TemplAction', a.ParentObjectID, NULL) as TemplActionID,
  --  IIF(a.ParentObjectTable = 'Plan', a.ParentObjectID, NULL) as PlanID,
    IIF(a.ParentObjectTable = 'Action', a.ParentObjectID, NULL) as ActionID

from 
	MRIResChange a 
	inner join MRIResItem b on a.ResItemID = b.ResItemID 
	inner join MRIResType c on b.ResTypeID = c.ResTypeID
	inner join MRIResGroup d on c.ResGroupID = d.ResGroupID	
	 
where
   (@actionId is null or  a.ParentObjectID = @actionId) AND
   (@resChangeId is null or a.ResChangeID = @resChangeId)
)
GO
/****** Object:  UserDefinedFunction [web].[RmiRviList]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [web].[RmiRviList](@lang SMALLINT)
RETURNS TABLE
AS


RETURN
(
	SELECT
		rt.RelayTypeID,
		rp.RelParPatternID AS PatternID,
		rmi.RelParPatRmiRviID,  
		ri.ModelText AS RMI,
		rv.VersionText AS RVI,
		rmi.UserFlag,
		rt.RelayName,
		rt.RelayVersion,
		rp.PatternName,
		rm.Manufacturer,
		rd.RelSoftwareName
	FROM    
		dbo.RelParPatRmiRvi AS rmi LEFT OUTER JOIN
		dbo.RelParPattern AS rp ON rp.RelParPatternID = rmi.RelParPatternID  LEFT OUTER JOIN
		dbo.RelayType AS rt ON rt.RelParPatternID = rp.RelParPatternID LEFT OUTER JOIN  
		dbo.RelVersionInfo AS rv ON rmi.RelVersionInfoID = rv.RelVersionInfoID LEFT OUTER JOIN
		dbo.RelModelInfo AS ri ON rmi.RelModelInfoID = ri.RelModelInfoID LEFT OUTER JOIN
		dbo.RelParManuf AS rm ON rt.RelParManufID = rm.RelParManufID LEFT OUTER JOIN
		dbo.RelRmiRviDef AS rd ON ri.RelRmiRviDefID = rd.RelRmiRviDefID 
	WHERE   
		(rt.Deleted is null) AND (rp.Deleted IS NULL) AND (rv.Deleted is null) AND (rm.Deleted is null) AND (ri.Deleted is null)
)


GO
/****** Object:  View [web].[ActionResourceView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [web].[ActionResourceView]
AS

SELECT	
	rch.ResChangeID, 
	rch.ResItemID, 
	rch.Nominal, 
	rch.Actual,
	rescost.Amount AS UnitCost,
	rch.UserActual,
	rch.ParentObjectID,
	rch.ParentObjectTable,
	rch.Origin,
	resitem.Name as ResItemName,
	resitem.Description as ResItemDescription,
	resitem.ItemIndex AS ResItemItemIndex,
	restype.ItemIndex AS ResTypeItemIndex,
	COALESCE(resitem.Unit,restype.Unit) AS Unit,
	restype.DecimalPlaces as ResTypeDecimalPlaces,
	restype.ResGroupID AS ResGroupID,
    resitem.ItemNO as ResItemItemNO, 
    resgroup.ShortName as ResGroupShortName,
    resgroup.Description as ResGroupDescription
 FROM 
	MRIResChange rch LEFT JOIN 
	(SELECT * FROM MntAction WHERE Deleted IS NULL) ma ON rch.ParentObjectID = ma.MntActionID LEFT JOIN 
	(SELECT * FROM MRIResItem WHERE Deleted IS NULL ) resitem ON resitem.ResItemID = rch.ResItemID LEFT JOIN 
	(SELECT * FROM MRIResCost WHERE Deleted IS NULL ) rescost ON resitem.ResItemID = rescost.ResID LEFT JOIN 
	(SELECT * FROM MRIResType WHERE Deleted IS NULL ) restype ON restype.ResTypeID = resitem.ResTypeID LEFT JOIN 
	(SELECT * FROM MRIResGroup WHERE Deleted IS NULL ) resgroup ON resgroup.ResGroupID = restype.ResGroupID
 WHERE 
	rch.Deleted IS NULL
GO
/****** Object:  View [web].[MailView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [web].[MailView]
AS

SELECT 
	 m.[MailID]
	,m.[From]
	,m.[To]
	,m.[Subject]
	,m.[Body]
	,m.[ObjectID]
	,m.[DateCreated]
	,m.[DateSent]
	,m.[Deleted]
	,m.[IsMail]
	,m.[SrcUsername]
	,m.[DstUserID]
	,m.[DstGroupID]
	,m.[SrcObjectType]
	,m.[SrcObjectName]
	,u.UserName AS ToUser, g.NameENU AS ToGroup
	--,CAST((CASE WHEN r.MailReadID IS NOT NULL THEN 1 ELSE 0 END) AS BIT) AS IsMailRead
	, CAST(0 AS BIT) AS IsMailRead -- this must be determined further in the code based on MailId and logged UserID
FROM 
	MntMail m LEFT JOIN 
	UsrUsers u ON m.DstUserID = u.UserID LEFT JOIN 
	UsrGroups g ON m.DstGroupID = g.GroupID	LEFT JOIN 
	MntMailRead r ON m.MailID = r.MailID AND u.UserID = r.UserID
WHERE 
	m.Deleted IS NULL
GO
/****** Object:  View [web].[NominalRelaySettingView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [web].[NominalRelaySettingView] 
AS

SELECT     
	n.RelaySetNomID, 
	n.Selected, 
	n.Sealed,
	n.DateSealed,
	n.UseFormulaPrim2Sec,
	n.UseFormulaSec2Prim,
	n.UsePhysicalValueType,
	n.DateSetting, 
	n.SetNomName, 
	n.ResponsiblePerson, 
	n.Comment, 
	rpbt.TempName, 
	p.PatternName, 
	n.IpsUserName, 
	n.LoginName, 
	n.MachineName, 
	n.DateCreated, 
	n.DateLastUpdate, 
	n.AssetID,
	n.IssuedBy,
	n.DateIssued,
	n.ApprovedBy,
	n.DateApproved,
	n.Deleted
FROM
	dbo.RelaySetNom AS n LEFT OUTER JOIN
	dbo.RelParPattern AS p ON n.RelParPatternID = p.RelParPatternID LEFT OUTER JOIN
	dbo.RelParBaseTemp AS rpbt ON n.RelParBaseTempID = rpbt.RelParBaseTempID
WHERE
	n.Deleted is null
GO
/****** Object:  View [web].[RelaySetNomParamView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [web].[RelaySetNomParamView]
AS
SELECT     
	n.RelaySetNomParamID, 
	n.Deleted, 
	n.AssetID, 
	n.RelaySetNomID, 
	n.RelParModelID, 
	n.RelParValOrgID, 
	n.PrimNom, 
	CAST(n.SecNom AS VARCHAR(50)) AS SecNom, 
	n.Comment, 
	n.LoginName, 
	n.IpsUserName, 
	n.MachineName, 
	n.DateCreated, 
	n.DateLastUpdate, 
	dbo.uf_BlockPath(m.RelParBlockID, '', null, 0) AS BlockPath, 
	m.ParamNameENU, 
	m.ParamDescENU, 
	m.UnitENU, 
	p.Unit,
	p.NameENU
FROM
	dbo.RelaySetNomParam AS n LEFT JOIN
	dbo.RelParModel m ON n.RelParModelID = m.RelParModelID LEFT JOIN
	dbo.MntPhysicalValueType p ON m.PhysicalValueTypeID = p.PhysicalValueTypeID


GO
/****** Object:  View [web].[ResourceChangesView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [web].[ResourceChangesView]
AS
SELECT 
	rc.ResChangeID AS ResourceChangeID,
	rt.ResGroupID AS ResourceGroupID,
	rc.ParentObjectID,
	ri.ResItemID AS ResourceItemID,
	rg.Description AS ResourceGroupName,
	rc.Deleted,
    dbo.uf_MRIGetCost(ri.ResItemID) AS Amount,
	rc.Nominal,
	rc.Actual,
	rc.UserActual,
	rc.Origin,
	o.Description AS OriginText,
	rc.ParentObjectTable
FROM      
	dbo.MRIResChange AS rc LEFT OUTER JOIN
	dbo.MRIResItem AS ri ON rc.ResItemID = ri.ResItemID LEFT OUTER JOIN
	dbo.MRIResType AS rt ON ri.ResTypeID = rt.ResTypeID LEFT OUTER JOIN
	dbo.MRIResGroup AS rg ON rt.ResGroupID = rg.ResGroupID LEFT OUTER JOIN
	dbo.MntText o ON rc.Origin = o.ItemIdx AND o.ObjectName = 'ResOrigin'

WHERE   
    (ri.Deleted IS NULL AND rc.Deleted is null)

GO
/****** Object:  View [web].[ResourceItemsView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [web].[ResourceItemsView]
AS
SELECT 
	ri.ResItemID AS ResourceID,
	ri.ResTypeID AS ResourceTypeID,
	rt.ResGroupID AS ResourceGroupID,
    rch.ParentObjectID,
	rch.ParentObjectTable,
	ri.ItemIndex,
	ri.ItemNO,
	ri.Name,
	ri.Description,
	ri.TechChar AS TechnicalCharacteristics,
	ri.UserNote,
	ri.ExternalID,
	ri.SupplierRefs,
	ri.BuyerNote,
	dbo.uf_MRIGetCost(ri.ResItemID) AS Amount,
	rch.Nominal AS NominalCost,
	rch.Actual AS ActualCost,
	ri.Deleted,
	ri.Unit,
	rt.Unit AS UnitType,
	rch.Origin,
	o.Description AS OriginText,
	rg.Description AS ResourceGroupName
FROM      
	dbo.MRIResItem AS ri LEFT OUTER JOIN
	dbo.MRIResChange AS rch ON ri.ResItemID = rch.ResItemID LEFT OUTER JOIN
	dbo.MRIResType AS rt ON ri.ResTypeID = rt.ResTypeID LEFT OUTER JOIN
	dbo.MRIResGroup AS rg ON rt.ResGroupID = rg.ResGroupID LEFT OUTER JOIN
	dbo.MntText o ON rch.Origin = o.ItemIdx AND o.ObjectName = 'ResOrigin'
WHERE   
    (ri.Deleted IS NULL)
	
GO
/****** Object:  View [web].[ScnProjectsView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [web].[ScnProjectsView] AS
SELECT     
		o.ObjectToProjectID, 
		o.NotificationID, 
		o.GlobSetReqID, 
		o.RelSetReqID, 
		o.ProjectID, 
		o.ProjStageID, 
		p.Name, 
		o.CreatedBy, 
		p.ProjectNr, 
		s.StageName, 
		s.StageNr, 
		o.Deleted
FROM    
		dbo.ScnObjectToProject AS o LEFT OUTER JOIN
        dbo.ScnProject AS p ON o.ProjectID = p.ProjectID LEFT OUTER JOIN
        dbo.ScnProjStage AS s ON o.ProjStageID = s.ProjStageID
GO
/****** Object:  View [web].[WorkFlowHistoryView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [web].[WorkFlowHistoryView]
AS

SELECT        wfState.WfStateID, wfState.GlobSetReqID, wfState.CreateTime, wfState.WfDefID, wfState.Description, wfState.Deleted, wfState.CreatedByUser, wfState.CreatedByTransitionID, wfState.NextTransitionID, wfState.ConditionValid, 
                         wfState.DecisionResult, wfState.SubWfEnterStateID, wfState.SubWfExitStateID, wfState.ItemIndex, wfState.ParentStateID, wfState.DecisionResultType, wfState.Responsible, 
                         wfState.UserComment, wfTranDef.Description AS CreatedByTransitionIDDescription
FROM            dbo.ScnWfState AS wfState LEFT OUTER JOIN
                         dbo.ScnWfTransitionDef AS wfTranDef ON wfState.CreatedByTransitionID = wfTranDef.WfTransitionDefID
WHERE        (wfState.Deleted IS NULL)



GO
/****** Object:  View [web].[WorkOrderResourceView]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [web].[WorkOrderResourceView]
AS
SELECT	w.MntWorkOrderId,
		rch.ResChangeID, 
		rch.ResItemID, 
		rch.Nominal, 
		rch.Actual,
		--rescost.Amount AS UnitCost,
		(SELECT TOP 1 Amount FROM MRIResCost WHERE Deleted IS NULL and ResID = rch.ResItemID ORDER BY Time DESC) AS UnitCost,
		rch.UserActual,
		rch.ParentObjectID,
		rch.ParentObjectTable,
		rch.Origin,
		resitem.Name as ResItemName,
		resitem.Description as ResItemDescription,
		resitem.ItemIndex AS ResItemItemIndex,
		restype.ItemIndex AS ResTypeItemIndex,
		coalesce(resitem.Unit,restype.Unit) AS Unit,
		restype.DecimalPlaces as ResTypeDecimalPlaces,
		restype.ResGroupID AS ResGroupID,
        resitem.ItemNO as ResItemItemNO, 
        resgroup.ShortName as ResGroupShortName,
        resgroup.Description as ResGroupDescription
 FROM MRIResChange rch
 LEFT JOIN (SELECT * FROM MntAction WHERE Deleted IS NULL) ma ON rch.ParentObjectID = ma.MntActionID 
 LEFT JOIN (SELECT * FROM MntWorkOrder WHERE Deleted IS NULL) w ON ma.MntWorkOrderId = w.MntWorkOrderId
 LEFT JOIN (SELECT * FROM MRIResItem WHERE Deleted IS NULL) resitem ON resitem.ResItemID = rch.ResItemID
 --LEFT JOIN (SELECT * FROM MRIResCost WHERE Deleted IS NULL) rescost ON resitem.ResItemID = rescost.ResID     
 LEFT JOIN (SELECT * FROM MRIResType WHERE Deleted IS NULL) restype ON restype.ResTypeID = resitem.ResTypeID			 
 LEFT JOIN (SELECT * FROM MRIResGroup WHERE Deleted IS NULL) resgroup ON resgroup.ResGroupID = restype.ResGroupID

GO
/****** Object:  StoredProcedure [web].[AdmAssetTypeMapAttachment]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [web].[AdmAssetTypeMapAttachment] (@assetTypeID UNIQUEIDENTIFIER = NULL)
AS

BEGIN

	SET NOCOUNT ON;

	---- TO DO (MAYBE):     LOG LAST SYNC DATE AND COMPARE WITH MAX LAST UPDATED ON ASSET TYPE ???

	DECLARE @hasAssetTypeAttachment BIT

	IF @assetTypeID IS NULL
	BEGIN

		DECLARE att_cursor CURSOR FOR SELECT AssetTypeId FROM web.AssetTypeMap;

		OPEN att_cursor
		FETCH NEXT FROM att_cursor INTO @assetTypeId
		WHILE @@FETCH_STATUS = 0
		BEGIN

			SET @hasAssetTypeAttachment = [web].[uf_GetAssetTypeAttachmentFlag](@assetTypeId, 0);
			UPDATE web.AssetTypeMap SET HasAssetTypeAttachment = @hasAssetTypeAttachment WHERE AssetTypeID = @assetTypeId;

			FETCH NEXT FROM att_cursor INTO @assetTypeId
		END 
		CLOSE att_cursor;
		DEALLOCATE att_cursor;

	END
	ELSE
	BEGIN

		IF NOT EXISTS(SELECT * FROM dbo.MntAssetType WHERE AssetTypeID = @assetTypeId AND DELETED IS NULL)
		BEGIN

			DELETE FROM web.AssetTypeMap WHERE AssetTypeID = @assetTypeId;


		END
		BEGIN

			IF NOT EXISTS(SELECT * FROM AssetTypeMap WHERE AssetTypeID = @assetTypeId)
			BEGIN

				INSERT INTO 
					[web].[AssetTypeMap]([AssetTypeID], [AssetTypeIDsPath], [AssetTypePath], [ATNodeIDsPath]) 
				SELECT 
					at.[AssetTypeID], 
					web.uf_AssetTypeIDsPathWeb(at.[AssetTypeID], '', 0), 
					web.uf_AssetTypePathWeb(at.[AssetTypeID], '', 0), 
					web.uf_ATNodeIDsPathWeb(at.AssetTypeID, NULL, @assetTypeID, '', 0) 
				FROM 
					[dbo].[MntAssetType] at LEFT JOIN 
					[web].[AssetTypeMap] atm ON at.[AssetTypeID] = atm.[AssetTypeID] 
				WHERE 
					atm.[AssetTypeID] IS NULL; 

			END

			SET @hasAssetTypeAttachment = [web].[uf_GetAssetTypeAttachmentFlag](@assetTypeId, 0);
			UPDATE web.AssetTypeMap SET HasAssetTypeAttachment = @hasAssetTypeAttachment WHERE AssetTypeID = @assetTypeId;

		END

	END

END
GO
/****** Object:  StoredProcedure [web].[AdmAssetTypeMapReload]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [web].[AdmAssetTypeMapReload] (@assetTypeID UNIQUEIDENTIFIER = NULL)
AS

BEGIN

       SET NOCOUNT ON;

       ---- TO DO (MAYBE):     LOG LAST SYNC DATE AND COMPARE WITH MAX LAST UPDATED ON ASSET TYPE ???
       DECLARE @Cmd NVARCHAR(MAX)
       IF @assetTypeID IS NOT NULL AND NOT EXISTS(SELECT * FROM dbo.MntAssetType WHERE AssetTypeID = @assetTypeId AND DELETED IS NULL)
       BEGIN

              DELETE FROM web.AssetTypeMap WHERE AssetTypeID = @assetTypeId;
            
       END
       ELSE
       BEGIN

              INSERT INTO 
                     [web].[AssetTypeMap]([AssetTypeID], [AssetTypeIDsPath], [AssetTypePath], [ATNodeIDsPath], [HasAssetTypeAttachment]) 
              SELECT 
                     at.[AssetTypeID], 
                     web.uf_AssetTypeIDsPathWeb(at.[AssetTypeID], '', 0), 
                     web.uf_AssetTypePathWeb(at.[AssetTypeID], '', 0), 
                     NULL,--Delete this column later from db
                     web.uf_GetAssetTypeAttachmentFlag(at.AssetTypeID, 0)
              FROM 
                     [MntAssetType] at LEFT JOIN 
                     [web].[AssetTypeMap] atm ON at.[AssetTypeID] = atm.[AssetTypeID] 
              WHERE 
                     at.AssetTypeID = ISNULL(@assetTypeID, at.AssetTypeID) AND
                     atm.[AssetTypeID] IS NULL;

              --UPDATE 
              --     [web].[AssetTypeMap] 
              --SET 
              --     [AssetTypeIDsPath] = SUBSTRING(web.uf_AssetTypeIDsPathWeb([AssetTypeID], '', 0), 0, 449), 
              --     [AssetTypePath] = SUBSTRING(web.uf_AssetTypePathWeb([AssetTypeID], '', 0), 0, 449), 
              --     [ATNodeIDsPath] = SUBSTRING(web.uf_ATNodeIDsPathWeb([AssetTypeID], NULL, @customerTreeID, '', 0), 0, 449),
              --     [HasAssetTypeAttachment] = web.uf_GetAssetTypeAttachmentFlag(AssetTypeID, 0)
              --FROM 
              --     [web].[AssetTypeMap]
              --WHERE
              --     AssetTypeID = ISNULL(@assetTypeID, AssetTypeID);


              SET @Cmd = 
              'UPDATE 
                     [web].[AssetTypeMap] 
              SET 
                     [AssetTypeIDsPath] = SUBSTRING(web.uf_AssetTypeIDsPathWeb([AssetTypeID], '''', 0), 0, 449), 
                     [AssetTypePath] = SUBSTRING(web.uf_AssetTypePathWeb([AssetTypeID], '''', 0), 0, 449), 
                     [ATNodeIDsPath] = NULL,
                     [HasAssetTypeAttachment] = web.uf_GetAssetTypeAttachmentFlag(AssetTypeID, 0)
              FROM 
                     [web].[AssetTypeMap]
              WHERE
                     AssetTypeID = ISNULL('''+CAST(@assetTypeID AS NVARCHAR(250))+''', AssetTypeID) OR AssetTypeID IN (SELECT AssetTypeID FROM [web].[AssetTypeMap] WHERE AssetTypeIDsPath LIKE ''%'+CAST(@assetTypeID AS NVARCHAR(250))+'%'' )'
       
              EXEC (@Cmd)

       END

END



GO
/****** Object:  StoredProcedure [web].[AdmATNodeMapReload]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [web].[AdmATNodeMapReload] (@customerTreeID UNIQUEIDENTIFIER)
AS

BEGIN

	SET NOCOUNT ON;
			DELETE FROM [web].[ATNodeMap]
			
		INSERT INTO 
			[web].[ATNodeMap]([ATNodeID], [ATNodeIDsPath],[ATNodePath], [HasATNodeAttachment]) 
		SELECT 
		    atn.MntATNodeID, 
			web.uf_ATNodeIDsPathWebByNodeId( atn.MntATNodeID, @customerTreeID, '', 0),
			web.uf_ATNodePathWeb(atn.MntATNodeID, '', 0),
			web.uf_GetAssetTypeAttachmentFlag(atn.AssetTypeID, 0)
		FROM 
		    [MntATNode] atn 
			left outer JOIN MntAssetType at on atn.[AssetTypeID] = at.[AssetTypeID] 
			where 
			 atn.Deleted is null and atn.TreeID= @customerTreeID and at.Deleted is null

			-- TODO		
		--UPDATE 
		--	[web].[AssetTypeAtNodeMap_Temp] 
		--SET 
		--	[AssetTypeIDsPath] = SUBSTRING(web.uf_AssetTypeIDsPathWeb([AssetTypeID], '', 0), 0, 449), 
		--	[AssetTypePath] = SUBSTRING(web.uf_AssetTypePathWeb([AssetTypeID], '', 0), 0, 449), 
		--	[ATNodeIDsPath] = SUBSTRING(web.uf_ATNodeIDsPathWeb_Temp([MntATNodeID], @customerTreeID, '', 0), 0, 449),
		--	[HasAssetTypeAttachment] = web.uf_GetAssetTypeAttachmentFlag(AssetTypeID, 0)
		--FROM 
		--	[web].[AssetTypeMap]
		--WHERE
		--	AssetTypeID = ISNULL(@assetTypeID, AssetTypeID);


END

GO
/****** Object:  StoredProcedure [web].[AssetGroupVisibilityInsert]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE  [web].[AssetGroupVisibilityInsert] (@UserGroupID UNIQUEIDENTIFIER)
AS
DECLARE @TypeID UNIQUEIDENTIFIER 
SET @TypeID = 'AD9D74FE-C91C-45C0-AF47-213CCF87BAF2'

IF EXISTS 
	(SELECT TOP 1 * FROM web.[AssetGroupVisibilityWorking] WHERE UserGroupID = @UserGroupID) 
DELETE FROM web.[AssetGroupVisibilityWorking] WHERE UserGroupID = @UserGroupID

INSERT INTO  web.AssetGroupVisibilityWorking
	(
	ID,
	UserGroupID,
	AssetGroupID
	)

SELECT 
	NEWID(),
  	@UserGroupID,
	ObjectID
FROM 
   UsrInvisibleObjects   
   WHERE GroupID=@UserGroupID AND TypeID=@TypeID
GO
/****** Object:  StoredProcedure [web].[CreateTempTables]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [web].[CreateTempTables] (@userId UNIQUEIDENTIFIER)
AS
DECLARE @FolderMapTableName nvarchar(100)
set @FolderMapTableName  =  'FolderMapWorking_'+convert(nvarchar(50), @userId);
DECLARE @FolderScript NVARCHAR(MAX);
SET @FolderScript = N'USE [tempdb]
				IF OBJECT_ID(''[ipsweb].['+@FolderMapTableName +']'') IS NOT NULL
					DROP TABLE [ipsweb].['+@FolderMapTableName +']; 
				CREATE TABLE [ipsweb].['+@FolderMapTableName +'](
                    [FolderID] [uniqueidentifier] NOT NULL,
					[FolderPath] nvarchar (740) NULL,
                    [UserID] [uniqueidentifier] NOT NULL,
                    [TreeViewID] [uniqueidentifier] NOT NULL,
                    [DateCreated] [datetime] NULL,
					[Selected] [bit] NOT NULL,
					CONSTRAINT [PK_'+@FolderMapTableName +'] PRIMARY KEY CLUSTERED 
					(
						[FolderID] ASC,
						[TreeViewID] ASC
					)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

					)'
					

EXEC sp_executesql @FolderScript 

DECLARE @AssetTypeTableName nvarchar(100)
set @AssetTypeTableName  =  'ATNodeMapWorking_'+convert(nvarchar(50), @userId);
DECLARE @ATScript NVARCHAR(MAX);
SET @ATScript = N'USE [tempdb]
				IF OBJECT_ID(''[ipsweb].['+@AssetTypeTableName +']'') IS NOT NULL
					DROP TABLE [ipsweb].['+@AssetTypeTableName +']; 
				CREATE TABLE [ipsweb].['+@AssetTypeTableName +'](
                    [ATNodeID] [uniqueidentifier] NULL,
                    [UserID] [uniqueidentifier] NOT NULL,
                    [TreeViewID] [uniqueidentifier] NOT NULL,
                    [DateCreated] [datetime] NULL,
					[Selected] [bit] NOT NULL)'

EXEC sp_executesql @ATScript


DECLARE @UserLocationVisibilityTableName nvarchar(100)
set @UserLocationVisibilityTableName  =  'UserLocationVisibility_'+convert(nvarchar(50), @userId);

DECLARE @UserLocationVisibilityScript NVARCHAR(MAX);
SET @UserLocationVisibilityScript = N'
					IF OBJECT_ID(''[tempdb].[ipsweb].['+@UserLocationVisibilityTableName +']'') IS NOT NULL
					DROP TABLE [tempdb].[ipsweb].['+@UserLocationVisibilityTableName +']; 
					select *
					 into tempdb.ipsweb.['+@UserLocationVisibilityTableName+']
					 from web.GetUserLocationsList('''+convert(nvarchar(36),@userId) +''')'

EXEC sp_executesql @UserLocationVisibilityScript





GO
/****** Object:  StoredProcedure [web].[DeleteAssetTypeFromAssetExplorerTree]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE procedure [web].[DeleteAssetTypeFromAssetExplorerTree] (@ATNodeID UNIQUEIDENTIFIER)
AS
BEGIN 

DECLARE @RowCount INT

UPDATE atn 
	SET [Deleted] = GETDATE() 
FROM [dbo].[MntATNode] atn INNER JOIN 
	[web].[AtNodeMap] atm ON atn.MntATNodeID = atm.ATNodeID 
WHERE atm.ATNodeIDsPath LIKE '%'+CAST(@atNodeId AS NVARCHAR(250))+'%'

SET @RowCount =@@ROWCOUNT

DELETE atm 
FROM [MntATNode] atn INNER JOIN 
	[web].[AtNodeMap] atm ON atn.MntATNodeID = atm.ATNodeID 
WHERE atm.ATNodeIDsPath LIKE '%'+CAST(@atNodeId AS NVARCHAR(250))+'%'

SET @RowCount = @RowCount + @@ROWCOUNT

SELECT @RowCount
END
GO
/****** Object:  StoredProcedure [web].[DeleteAssetTypeFromAssetLibraryTree]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE procedure [web].[DeleteAssetTypeFromAssetLibraryTree] (@AssetTypeID UNIQUEIDENTIFIER)
AS
BEGIN

DECLARE @ATNodeID UNIQUEIDENTIFIER,@Nr INT, @Tot INT ,@RowCount INT
DECLARE @NodeID TABLE (RN INT IDENTITY(1,1), MntATNodeID UNIQUEIDENTIFIER)

INSERT INTO @NodeID
SELECT 
	MntATNodeID 
FROM [dbo].[MntATNode] 
WHERE AssetTypeID= @AssetTypeID AND Deleted IS NULL

SET @Tot =@@ROWCOUNT

UPDATE atn 
SET [Deleted] = GETDATE() 
FROM [dbo].[MntAssetType] atn INNER JOIN 
	[web].[AssetTypeMap] atm ON atn.AssetTypeID = atm.AssetTypeID 
WHERE atm.AssetTypeIDsPath LIKE '%'+CAST(@AssetTypeID AS NVARCHAR(250))+'%'

SET @RowCount =@@ROWCOUNT

DELETE atm
FROM [MntAssetType] atn INNER JOIN 
	[web].[AssetTypeMap] atm ON atn.AssetTypeID = atm.AssetTypeID 
WHERE atm.AssetTypeIDsPath LIKE '%'+CAST(@AssetTypeID AS NVARCHAR(250))+'%'

SET @RowCount = @RowCount + @@ROWCOUNT

SET @Nr=0
WHILE @Nr<@Tot
	BEGIN
		SET @Nr=@Nr+1
		SET @ATNodeID = NULL

		SELECT 
			@ATNodeID = MntATNodeID 
		FROM @NodeID 
		WHERE RN =@Nr
		
		UPDATE atn 
		SET [Deleted] = GETDATE()
		FROM [MntATNode] atn INNER JOIN 
			[web].[AtNodeMap] atm ON atn.MntATNodeID = atm.ATNodeID 
		WHERE atm.ATNodeIDsPath LIKE '%'+CAST(@ATNodeID AS NVARCHAR(250))+'%'

		SET @RowCount = @RowCount + @@ROWCOUNT

		DELETE FROM atm
		FROM [MntATNode] atn INNER JOIN 
			[web].[AtNodeMap] atm ON atn.MntATNodeID = atm.ATNodeID 
		WHERE atm.ATNodeIDsPath LIKE '%'+CAST(@ATNodeID AS NVARCHAR(250))+'%'

		SET @RowCount = @RowCount + @@ROWCOUNT
	END
	SELECT @RowCount
END
GO
/****** Object:  StoredProcedure [web].[FDCExportIPS]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [web].[FDCExportIPS] (@createdByLogin NVARCHAR(50), @createdOnMachine NVARCHAR(50), @ipsUserNameCreated NVARCHAR(50))
AS

BEGIN

	SET NOCOUNT ON;

	DECLARE @rowsAffected INT 

	DECLARE @FDCExportLogID UNIQUEIDENTIFIER

	--SET @createdByLogin = 'ipshq\ivapet00';
	--SET @createdOnMachine = 'RS-PETKOSKII-N'
	--SET @ipsUserNameCreated = 'ips-import'

	DECLARE @tableID table(generatedID uniqueidentifier) 

	INSERT INTO [web].[FDCExportLog]
	(
		[LogDate],
		[CreatedByLogin],
		[CreatedOnMachine],
		[IpsUserNameCreated]
	)
	OUTPUT 
		inserted.FDCExportLogID INTO @tableID
	VALUES
	(
		GETDATE(),
		@createdByLogin, 
		@createdOnMachine, 
		@ipsUserNameCreated
	)


	SELECT @FDCExportLogID = generatedID FROM @tableID;


	IF OBJECT_ID('tempdb..#tmpAsset') IS NOT NULL
		DROP TABLE #tmpAsset

	CREATE TABLE #tmpAsset
	(
		[AssetId] [uniqueidentifier],
		[FolderId] [uniqueidentifier],
		[Name] [nvarchar](50),
		[Comment] [nvarchar](1000),
		[AssetTypeId] [uniqueidentifier],
		[InternalRefNumber] [nvarchar](256),
		[CreationDate] [datetime],
		[SapEQUNR] [nvarchar](18),
		[CreationOrigin] [int],
		[CreatedByLogin] [nvarchar](50),
		[CreatedOnMachine] [nvarchar](50),
		[IpsUserNameCreated] [nvarchar](50),
		[ManufacturingYear] int, 
		[ManufacturingMonth] int,
		[Serial] [nvarchar](50),
		[ModelNumber] [nvarchar](50),
		[Status] [nvarchar](50),
		[MntTechnologyID] [uniqueidentifier],
	 CONSTRAINT [PK_tmpAsset] PRIMARY KEY CLUSTERED 
	(
		[AssetId] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
	) ON [PRIMARY]


	INSERT INTO #tmpAsset
	(
		AssetID, 
		AssetTypeID, 
		FolderID, 
		Name, 
		InternalRefNumber, 
		Comment, 
		CreationDate, 
		CreatedByLogin, 
		CreatedOnMachine, 
		IpsUserNameCreated,
		SapEQUNR,
		CreationOrigin,
		ManufacturingYear, 
		ManufacturingMonth,
		Serial,
		ModelNumber,
		[Status],
		[MntTechnologyID]
	)
	SELECT	
		a.AssetID,
		a.AssetTypeId,
		a.LocationId,
		LEFT(a.AssetName, 50),
		a.InternalRefNumber,
		LEFT(a.Comment, 1000),
		a.CreationDate,
		a.CreatedByLogin,
		a.CreatedOnMachine,
		a.IpsUserNameCreated,
		'IP_150417_' + CAST(Row_Number() OVER (ORDER BY a.AssetID desc) AS varchar(5)), --  FIXED VALUE FOR TESTING (LATER WILL BE UPDATED TO NULL)
		2, --  FIXED VALUE TO IDENTIFY  FDC created assets
		a.ManufacturingYear, 
		a.ManufacturingMonth,
		a.Serial,
		a.ModelNumber,
		a.[Status],
		at.MntTechnologyID
	FROM	
		web.FDCAssetData a INNER JOIN
		dbo.MntAssetType at ON a.AssetTypeId = at.AssetTypeId
	WHERE	
		a.Deleted IS NULL AND
		at.Deleted IS NULL AND
		a.creationdate = (SELECT MAX(CreationDate) FROM web.FDCAssetData WHERE AssetId = a.AssetId) AND 
		--a.SyncStatus IS NOT NULL AND a.SyncStatus = 1 AND 
		a.ExportStatus IS NULL AND
		a.AssetId NOT IN (SELECT AssetID FROM MntAsset WHERE Deleted IS NULL) AND -- If asset already exist skip
		a.LocationId IN (SELECT FolderID FROM MntFolder WHERE Deleted IS NULL) AND 
		a.LocationId <> '21fae04d-630c-4d75-b3d1-7fe39d63906b' AND --Skip location IPS
		(a.InternalRefNumber IS NULL OR (a.InternalRefNumber IS NOT NULL AND a.InternalRefNumber IN ('DELETE', 'DELETED'))) --Skip assets that were marked with deleted



	SET @rowsAffected = @@ROWCOUNT;

	IF @rowsAffected = 0
	BEGIN

		EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'ExportCheck', 'Failed', 'FDC data check', 0, NULL, 'There are no new records for export'
		
		RETURN;

	END
	ELSE
	BEGIN

		declare @msg VARCHAR(500) = 'There are ' + CAST(@rowsAffected AS VARCHAR(10)) + ' new assets for export'

		EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'ExportCheck', 'OK', 'FDC data check', 0, NULL, @msg

	END

	 --===============================================================================================================================================================
	 --Insert into MntAsset from FDC to IPS-ENERGY
	 --===============================================================================================================================================================
	INSERT INTO MntAsset 
	(
		AssetID, 
		AssetTypeID, 
		FolderID, 
		Name, 
		InternalRefNumber, 
		Comment, 
		CreationDate, 
		CreatedByLogin, 
		CreatedOnMachine, 
		IpsUserNameCreated,
		SapEQUNR,
		CreationOrigin
	)
	 SELECT 
 		AssetID, 
		AssetTypeID, 
		FolderID, 
		Name, 
		InternalRefNumber, 
		Comment, 
		CreationDate, 
		CreatedByLogin, 
		CreatedOnMachine, 
		IpsUserNameCreated,
		SapEQUNR,
		CreationOrigin
	FROM 
		#tmpAsset

	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'OK', 'MntAsset', @@ROWCOUNT, NULL, 'Rows successfully inserted into MntAsset'

	-- ===============================================================================================================================================================
	-- Insert into MntDevice from FDC to IPS-ENERGY
	-- ===============================================================================================================================================================
	INSERT INTO MntDevice 
	(
		AssetID, 
		Serial, 
		ManufacturingYear, 
		ManufacturingMonth, 
		StatusID, 
		DateCreated, 
		CreatedLogin, 
		CreatedMachine, 
		IpsUserNameCreated, 
		ModelNumber
	)
	SELECT	
		a.AssetId,
		a.Serial,
		a.ManufacturingYear,
		a.ManufacturingMonth,
		CASE
			WHEN a.[Status] = 'In Service' THEN '1d016d39-9523-411d-9b2d-d81365807bc9'
			WHEN a.[Status] = 'Out of service' THEN '816d01b4-bc6c-4529-8f21-76498d30e8c3'
			WHEN a.[Status] = 'Spare' THEN 'c5fc1c30-ecc3-43b0-bd55-2ab6f270252e'
			WHEN a.[Status] = 'Reserve' THEN 'b7567b30-4572-434a-a947-036e6d15ac9b'
			ELSE NULL
			END,
		a.CreationDate,
		a.CreatedBylogin,
		a.CreatedOnMachine,
		a.IpsUserNameCreated,
		a.ModelNumber
	FROM	
		#tmpAsset a
	WHERE	
		a.AssetId NOT IN (SELECT AssetID FROM MntDevice) 


	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'OK', 'MntDevice', @@ROWCOUNT, NULL, 'Rows successfully inserted into MntDevice'


	UPDATE web.FDCAssetData	SET  ExportStatus = 1, FDCExportLogID = @FDCExportLogID 
	WHERE ExportStatus IS NULL AND AssetId IN (SELECT a.AssetID FROM MntAsset a, MntDevice d WHERE a.AssetId = d.AssetId) --AND SyncStatus IS NOT NULL AND SyncStatus = 1 

	UPDATE web.FDCAssetData	SET  ExportStatus = 0, FDCExportLogID = @FDCExportLogID 
	WHERE ExportStatus IS NULL AND AssetId NOT IN (SELECT a.AssetID FROM MntAsset a, MntDevice d WHERE a.AssetId = d.AssetId) AND FDCVerificationState IS NOT NULL--AND SyncStatus IS NOT NULL AND SyncStatus = 1 


	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'Failed', 'MntAsset/MntDevice', @@ROWCOUNT, NULL, 'Rows NOT inserted into MntAsset/MntDevice'

	-- ===============================================================================================================================================================
	-- Insert into RelayData from FDC to IPS-ENERGY
	-- ===============================================================================================================================================================
	INSERT INTO RelayData 
	(
		AssetID, 
		RelayTypeID, 
		AuxVoltage, 
		DateCreated, 
		LoginName, 
		MachineName, 
		AuxAC
	)
	SELECT	
		d.AssetId,
		d.RelayTypeID,
		d.AuxVoltage,
		d.CreationDate,
		d.CreatedByLogin,
		d.CreatedOnMachine,
		ISNULL(d.AuxAC, 0)  --- what with NULLS?
	FROM	
		web.FDCRelayData d
	WHERE
		d.creationdate = (SELECT MAX(CreationDate) FROM web.FDCRelayData WHERE AssetId = d.AssetId) AND 
		d.ExportStatus IS NULL AND
		--d.SyncStatus IS NOT NULL AND d.SyncStatus = 1 AND 
		d.AssetId NOT IN (SELECT AssetID FROM RelayData WHERE Deleted IS NULL) AND
		d.AssetId IN (SELECT AssetID FROM MntAsset WHERE Deleted IS NULL)


	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'OK', 'RelayData', @@ROWCOUNT, NULL, 'Rows inserted into RelayData'

	UPDATE web.FDCRelayData	SET  ExportStatus = 1, FDCExportLogID = @FDCExportLogID 
	WHERE ExportStatus IS NULL AND AssetId IN (SELECT a.AssetID FROM MntAsset a, RelayData d WHERE a.AssetId = d.AssetId) --AND SyncStatus IS NOT NULL AND SyncStatus = 1 

	UPDATE web.FDCRelayData	SET  ExportStatus = 0, FDCExportLogID = @FDCExportLogID 
	WHERE ExportStatus IS NULL AND AssetId NOT IN (SELECT a.AssetID FROM MntAsset a, RelayData d WHERE a.AssetId = d.AssetId) AND FDCVerificationState IS NOT NULL --AND SyncStatus IS NOT NULL AND SyncStatus = 1 

	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'Failed', 'RelayData', @@ROWCOUNT, NULL, 'Rows NOT inserted into RelayData'

	-- ===============================================================================================================================================================
	-- Update RelayData with RelayTypeID
	-- ===============================================================================================================================================================
	;WITH aaa AS
	(
		SELECT	web.FDCAssetData.AssetTypeID
				, web.FDCAssetData.LocationId
				, web.FDCAssetData.AssetID
				, web.FDCAssetData.CreationDate
				, AmTypeRelayModel.RelayTypeID
				, RelayType.RelayName
		FROM	web.FDCAssetData
				INNER JOIN AmTypeRelayModel ON web.FDCAssetData.AssetTypeID = AmTypeRelayModel.AssetTypeID
				INNER JOIN RelayType ON AmTypeRelayModel.RelayTypeID = RelayType.RelayTypeID
		WHERE AssetID NOT IN ('2E0405AC-BA23-40FC-95FA-13E8CB45B0FC'
							, '158C76EC-99AE-47B8-9CF5-A96D6540C485'
							, '42DCC234-C213-4246-A748-B60B9FDC190B'
							, '0E507E62-3288-4430-ACA9-BE301B6AA278'
							, '975D19E7-5B93-4DFC-B1B5-D4181EE7306F'
							, '7222AB6F-08D3-450C-8B2F-09CE6E902CFA'
							, '5868C321-F7E3-48EA-8248-7D38B5DF49E6'
							, '2A365827-4817-44AB-A114-98A39F0376EA'
							, '4E65EF99-9027-4F71-AAE3-ACADE96EA83C') --Exclude assets where parameter values are filled into two different pattern/RLMs
	),
	bbb AS
	(
	
		SELECT	web.FDCRelayParameterValue.AssetID
				, web.FDCRelayParameterValue.RelayParameterID
				, web.FDCRelayParameterValue.Value
				, web.FDCRelayParameterValue.CreationDate
				, RelayType.RelayName
				, RelayType.RelayTypeID
				, Row_Number() OVER (PARTITION BY web.FDCRelayParameterValue.AssetId ORDER BY web.FDCRelayParameterValue.CreationDate desc
																							--, web.FDCRelayParameterValue.RelayParameterID
																							--, RelayType.RelayTypeID
																							) rn
		FROM	web.FDCRelayParameterValue
				INNER JOIN RelParModel ON web.FDCRelayParameterValue.RelayParameterID = RelParModel.RelParModelID
				INNER JOIN RelayType ON RelayType.RelParPatternID = RelParModel.RelParPatternID
		WHERE AssetID NOT IN ('2E0405AC-BA23-40FC-95FA-13E8CB45B0FC'
							, '158C76EC-99AE-47B8-9CF5-A96D6540C485'
							, '42DCC234-C213-4246-A748-B60B9FDC190B'
							, '0E507E62-3288-4430-ACA9-BE301B6AA278'
							, '975D19E7-5B93-4DFC-B1B5-D4181EE7306F'
							, '7222AB6F-08D3-450C-8B2F-09CE6E902CFA'
							, '5868C321-F7E3-48EA-8248-7D38B5DF49E6'
							, '2A365827-4817-44AB-A114-98A39F0376EA'
							, '4E65EF99-9027-4F71-AAE3-ACADE96EA83C') --Exclude assets where parameter values are filled into two different pattern/RLMs

	)

	UPDATE	
		RelayData
	SET		
		RelayData.RelayTypeID = aaa.RelayTypeID
	FROM	aaa
			INNER JOIN bbb ON aaa.AssetID = bbb.AssetID AND aaa.RelayTypeID = bbb.RelayTypeID
			INNER JOIN RelayData ON RelayData.AssetID = aaa.AssetID
	WHERE	bbb.rn = 1
			AND aaa.LocationId <> '21fae04d-630c-4d75-b3d1-7fe39d63906b'
			AND RelayData.RelayTypeID IS NULL AND RelayData.Deleted IS NULL


	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Update', 'OK', 'RelayData', @@ROWCOUNT, NULL, 'RelayTypeID updated'

	 ----===============================================================================================================================================================
	 ----Insert into MntAttachment pictures from FDC to IPS-ENERGY
	 ----===============================================================================================================================================================
	INSERT INTO MntAttachment 
	(
		AttachmentID,
		RowID, 
		Name, 
		[Language], 
		[FileName], 
		FileType, 
		FileLastWriteTime, 
		LoginName, 
		MachineName, 
		SizeBLOB, 
		--BLOB, 
		AttachmentType
	)
	SELECT	
		a.RecordId AS 'AttachmentID',
		a.AssetID AS 'RowID',
		CASE	
			WHEN a.Type = 0 THEN 'Name plate picture'
			WHEN a.Type = 1 THEN 'Front panel picture'
			WHEN a.Type = 2 THEN 'Other'
			END AS 'Name',
		'ENU' AS 'Language',
		a.Name AS 'FileName',
		SUBSTRING(a.Extension, 2, LEN(a.Extension) - 1) AS 'FileType',
		a.CreationDate AS 'FileLastWriteTime',
		a.CreatedByLogin AS 'LoginName',
		a.CreatedOnMachine AS 'MachineName',
		DATALENGTH(a.Picture) AS 'SizeBLOB',
		--a.Picture AS 'BLOB',
		0 AS 'AttachmentType'
	FROM	
		web.FDCAttachment a
	WHERE	
		a.Creationdate = (SELECT MAX(CreationDate) FROM web.FDCAttachment WHERE AssetId = a.AssetId) AND 
		--a.SyncStatus IS NOT NULL AND a.SyncStatus = 1 AND 
		a.ExportStatus IS NULL AND
		a.RecordId NOT IN (SELECT AttachmentID FROM MntAttachment WHERE Deleted IS NULL) AND
		a.AssetId IN (SELECT AssetID FROM MntAsset WHERE Deleted IS NULL)


	UPDATE web.FDCAttachment	SET  ExportStatus = 1, FDCExportLogID = @FDCExportLogID 
	WHERE ExportStatus IS NULL AND AssetId IN (SELECT a.AssetID FROM MntAsset a, MntDevice d, MntAttachment m WHERE a.AssetId = d.AssetId AND a.AssetId = m.RowID) --SyncStatus IS NOT NULL AND SyncStatus = 1 

	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'OK', 'MntAttachment', @@ROWCOUNT, NULL, 'Rows successfully inserted into MntAttachment'

	UPDATE web.FDCAttachment	SET  ExportStatus = 0, FDCExportLogID = @FDCExportLogID 
	WHERE ExportStatus IS NULL AND AssetId NOT IN (SELECT a.AssetID FROM MntAsset a, MntDevice d, MntAttachment m WHERE a.AssetId = d.AssetId AND a.AssetId = m.RowID)  AND FDCVerificationState IS NOT NULL--SyncStatus IS NOT NULL AND SyncStatus = 1 

	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'Failed', 'MntAttachment', @@ROWCOUNT, NULL, 'Rows NOT inserted into MntAttachment'

	INSERT INTO dbo.RelaySetting
	(
		Deleted,
		AssetID,
		RelParPatternID,
		XRIO_ID,
		RelayModNumID,
		RelResPatternID,
		RelZoneDiagramID,
		RelaySettingTypeID,
		RelaySettingStatusID,
		Active,
		ActiveGroup,
		DateSetting,
		DateInService,
		InServiceBy,
		DateSiteControl,
		SiteControlBy,
		DateSiteSettingCreated,
		SiteSettingCreatedBy,
		DateNomSettingApproved,
		NomSettingApprovedBy,
		DateNomSettingCalculated,
		NomSettingCalculatedBy,
		Comment,
		SRI,
		DateCreated,
		LoginName,
		MachineName,
		DateLastUpdate,
		AppliedBy,
		DateApplied,
		IssuedBy,
		DateIssued,
		CalculatedBy,
		DateCalculated,
		ApprovedBy,
		DateApproved,
		DateOutService,
		OutServiceBy,
		RelayFirmwareID,
		IpsUserName,
		FromRelaySettingID,
		DateSettingValidUntil,
		SettingNotes,
		Sealed,
		DateSealed,
		VerifiedBy,
		DateVerified
	)
	SELECT
		NULL AS Deleted,
		fa.AssetID,
		rt.RelParPatternID,
		NULL AS XRIO_ID,
		NULL AS RelayModNumID,
		rt.RelResPatternID AS RelResPatternID,
		NULL AS RelZoneDiagramID,
		'5d0984ad-5fde-de11-b692-000e0c4d9304' AS RelaySettingTypeID,
		'D4D53F86-60DE-DE11-B692-000E0C4D9304' AS RelaySettingStatusID,
		1 AS Active,
		'Parameter Set' AS ActiveGroup,
		NULL AS DateSetting,
		NULL AS DateInService,   
		NULL AS InServiceBy,
		NULL AS DateSiteControl,
		NULL AS SiteControlBy,
		NULL AS DateSiteSettingCreated,
		NULL AS SiteSettingCreatedBy,
		NULL AS DateNomSettingApproved,
		NULL AS NomSettingApprovedBy,
		NULL AS DateNomSettingCalculated,
		NULL AS NomSettingCalculatedBy,
		NULL AS Comment,
		'IPS_TEST_20150417' AS SRI,
		fa.CreationDate AS DateCreated,
		fa.CreatedByLogin AS LoginName,
		fa.CreatedOnMachine AS MachineName,
		NULL AS DateLastUpdate,
		NULL AS AppliedBy,
		NULL AS DateApplied,
		NULL AS IssuedBy,
		NULL AS DateIssued,
		NULL AS CalculatedBy,
		NULL AS DateCalculated,
		NULL AS ApprovedBy,
		NULL AS DateApproved,
		NULL AS DateOutService,
		NULL AS OutServiceBy,
		NULL AS RelayFirmwareID,
		fa.IpsUserNameCreated AS IpsUserName,
		NULL AS FromRelaySettingID,
		NULL AS DateSettingValidUntil,
		NULL AS SettingNotes,
		0 AS Sealed,
		NULL AS DateSealed,
		NULL AS VerifiedBy,
		NULL AS DateVerified
	FROM 
		#tmpAsset fa INNER JOIN 
		web.FDCRelayParameterValue pv ON pv.AssetID = fa.AssetId INNER JOIN
		dbo.RelayData rd ON rd.AssetID = fa.AssetID INNER JOIN
		dbo.RelParModel pm ON pv.RelayParameterID = pm.RelParModelID  INNER JOIN
		dbo.RelayType rt ON pm.RelParPatternID = rt.RelParPatternID  INNER JOIN
		dbo.RelParPattern pp ON rt.RelParPatternID = pp.RelParPatternID INNER JOIN
		dbo.AmTypeRelayModel trm ON rt.RelayTypeID = trm.RelayTypeID AND fa.AssetTypeId = trm.AssetTypeID LEFT JOIN
		web.FDCAssetRelayType art ON fa.AssetId = art.AssetId AND trm.RelayTypeID = art.RelayTypeId 
	WHERE
		(art.RecordId IS NULL OR (art.RecordId IS NOT NULL and art.CreationDate = (SELECT MAX(CreationDate) FROM web.FDCAssetRelayType where AssetId = art.AssetId))) AND
		fa.AssetID NOT IN (SELECT AssetID FROM RelaySetting WHERE Deleted IS NULL) AND
		fa.FolderId IN (SELECT FolderID FROM MntFolder) AND
		fa.FolderId <> '21fae04d-630c-4d75-b3d1-7fe39d63906b' AND
		(fa.MntTechnologyID IS NULL OR (fa.MntTechnologyID IS NOT NULL AND fa.MntTechnologyID <> 'd7b0e3f6-0d0f-4639-b107-295cdafd51ac')) AND -- Exclude digital relays
		rd.RelayTypeID IS NOT NULL   ----ubaceno da bi bilo isto kao dole u RelayParamSet . videti sa Aljosom!
		--fa.AssetId in (SELECT AssetId FROM web.FDCAssetRelayType)
	GROUP BY
		fa.AssetId,
		rt.RelParPatternID,
		rt.RelResPatternID,
		fa.CreationDate,
		fa.CreatedByLogin,
		fa.CreatedOnMachine,
		fa.IpsUserNameCreated,
		art.AssetId;


	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Generate', 'OK', 'RelaySettings', @@ROWCOUNT, NULL, 'Rows successfully inserted into RelaySettings'

	-- ===============================================================================================================================================================
	-- Insert into RelayParamSet from FDC to IPS-ENERGY
	-- ===============================================================================================================================================================
	INSERT INTO RelayParamSet (RelaySettingID, SetName, DateCreated, DateLastUpdate, AssetID, LoginName, MachineName)
	SELECT	
		rs.RelaySettingID, --RelaySettingID
		'Parameter Set', --SetName
		a.CreationDate, --DateCreated
		a.CreationDate, --DateLastUpdate
		a.AssetID, --AssetID
		a.CreatedByLogin, --LoginName
		a.CreatedOnMachine --MachineName
	FROM
		#tmpAsset a INNER JOIN
		RelaySetting rs ON rs.AssetID = a.AssetID INNER JOIN 
		RelayData rd ON rd.AssetID = a.AssetID
	WHERE	
		a.AssetId IN (SELECT AssetID FROM MntAsset WHERE Deleted IS NULL) AND 
		a.AssetId NOT IN (SELECT AssetID FROM RelayParamSet WHERE Deleted IS NULL) AND -- If asset already has settings
		a.FolderId IN (SELECT FolderID FROM MntFolder WHERE Deleted IS NULL) AND
		a.FolderId <> '21fae04d-630c-4d75-b3d1-7fe39d63906b' AND --Skip location IPS
		rd.RelayTypeID IS NOT NULL AND
		(a.MntTechnologyID IS NULL OR (a.MntTechnologyID IS NOT NULL AND a.MntTechnologyID <> 'd7b0e3f6-0d0f-4639-b107-295cdafd51ac')) -- Exclude digital relays

	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Generate', 'OK', 'RelayParamSet', @@ROWCOUNT, NULL, 'Rows successfully inserted into RelayParamSet'


	IF OBJECT_ID('tempdb..#tmpRelayParamValue') IS NOT NULL
		DROP TABLE #tmpRelayParamValue

	DECLARE @paramNumber BIGINT  = 0

	-- ===============================================================================================================================================================
	-- Insert into #tmpRelayParamValue from FDC to IPS-ENERGY
	-- ===============================================================================================================================================================

	CREATE TABLE #tmpRelayParamValue
	(
		RelaySettingID UNIQUEIDENTIFIER,
		RelParModelID UNIQUEIDENTIFIER,
		DataType NVARCHAR(50),
		Value NVARCHAR(50),
		CreationDate DATETIME,
		CreatedBylogin NVARCHAR(50),
		RelayParamSetID UNIQUEIDENTIFIER,
		AssetID UNIQUEIDENTIFIER,
		VisibleFlag BIT,
		CreatedOnMachine NVARCHAR(100),
		IpsUserNameCreated NVARCHAR(50),
		Comment NVARCHAR(2000)
	)

	INSERT INTO #tmpRelayParamValue
	(
		RelaySettingID,
		RelParModelID,
		DataType,
		Value,
		CreationDate,
		CreatedBylogin,
		RelayParamSetID,
		AssetID,
		VisibleFlag,
		CreatedOnMachine,
		IpsUserNameCreated,
		Comment
	)
	SELECT	
		rs.RelaySettingID, 
		m.RelParModelID, 
		m.DataType,
		pv.Value, --Actual
		pv.CreationDate, --DateLastUpdate
		pv.CreatedBylogin, --LoginName
		rps.RelayParamSetID, 
		pv.AssetID, 
		CASE WHEN pv.Value IS NULL THEN 0 ELSE NULL END, --VisibleFlag
		pv.CreatedOnMachine, 
		pv.IpsUserNameCreated, 
		pv.Comment 
	FROM
		#tmpAsset a INNER JOIN
		web.FDCRelayParameterValue pv ON a.AssetID = pv.AssetID INNER JOIN
		web.RelParModelList(0) ml ON ml.RelParModelID=pv.RelayParameterID INNER JOIN 
		RelayData rd ON rd.AssetID = pv.AssetID INNER JOIN 
		RelaySetting rs ON rs.AssetID = pv.AssetID  AND ml.RelParPatternID=rs.RelParPatternID INNER JOIN 
		RelayParamSet rps ON rps.AssetID = pv.AssetID AND rps.RelaySettingID=rs.RelaySettingID INNER JOIN 
		RelParModel m ON m.RelParModelID = pv.RelayParameterID INNER JOIN 
		RelParPattern p ON p.RelParPatternID = m.RelParPatternID
	WHERE
		rd.RelayTypeID IS NOT NULL AND 
		pv.CreationDate = (SELECT MAX(CreationDate) FROM web.FDCRelayParameterValue WHERE AssetId = pv.AssetId AND RelayParameterID = pv.RelayParameterID) AND
		rs.RelaySettingID NOT IN (SELECT RelaySettingID FROM RelayParam)

	-- ===============================================================================================================================================================
	-- Insert Enum into RelayParam from FDC to IPS-ENERGY
	-- ===============================================================================================================================================================

	INSERT INTO RelayParam (RelaySettingID, RelParModelID, Actual, DateLastUpdate, RelParValOrgID, LoginName, RelayParamSetID, AssetID, VisibleFlag, MachineName, SheetFlag, IpsUserName, Comment)
	SELECT	
		RelaySettingID, 
		RelParModelID, 
		CONVERT(UNIQUEIDENTIFIER, Value), 
		CreationDate, 
		'4ab7c2a4-d2a1-4fed-bb5b-cff552c7cd85', 
		CreatedBylogin, 
		RelayParamSetID, 
		AssetID, 
		VisibleFlag, 
		CreatedOnMachine, 
		0, --SheetFlag
		IpsUserNameCreated, 
		Value 
	FROM
		#tmpRelayParamValue
	WHERE
		DataType = 'Enum'

	SET @paramNumber = @@ROWCOUNT;

	-- ===============================================================================================================================================================
	-- Insert String into RelayParam from FDC to IPS-ENERGY
	-- ===============================================================================================================================================================

	INSERT INTO RelayParam (RelaySettingID, RelParModelID, Actual, DateLastUpdate, RelParValOrgID, LoginName, RelayParamSetID, AssetID, VisibleFlag, MachineName, SheetFlag, IpsUserName, Comment)
	SELECT	
		RelaySettingID,
		RelParModelID, 
		CONVERT(NVARCHAR, Value), 
		CreationDate, 
		'4ab7c2a4-d2a1-4fed-bb5b-cff552c7cd85', 
		CreatedBylogin,
		RelayParamSetID, 
		AssetID,
		VisibleFlag,
		CreatedOnMachine,
		0, --SheetFlag
		IpsUserNameCreated,
		Value
	FROM
		#tmpRelayParamValue
	WHERE
		DataType = 'String'

	SET @paramNumber = @paramNumber + @@ROWCOUNT;

	-- ===============================================================================================================================================================
	-- Insert Double into RelayParam from FDC to IPS-ENERGY
	-- ===============================================================================================================================================================

	INSERT INTO RelayParam (RelaySettingID, RelParModelID, Actual, DateLastUpdate, RelParValOrgID, LoginName, RelayParamSetID, AssetID, VisibleFlag, MachineName, SheetFlag, IpsUserName, Comment)
	SELECT	
		RelaySettingID,
		RelParModelID,
		CASE WHEN ISNUMERIC(Value) = 1 THEN REPLACE(Value,',','.')
			WHEN ISNUMERIC(Value) = 0 AND Value NOT IN ('oo', 'OO')THEN REPLACE(SUBSTRING(Value, 0 , PATINDEX('%[a-z ]%', Value)),',','.')
			WHEN Value IN ('oo', 'OO') THEN CONVERT(NVARCHAR,'INF') ELSE NULL END, 
		CreationDate, 
		'4ab7c2a4-d2a1-4fed-bb5b-cff552c7cd85', 
		CreatedBylogin, 
		RelayParamSetID, 
		AssetID, 
		VisibleFlag, 
		CreatedOnMachine, 
		0,  --SheetFlag
		IpsUserNameCreated, 
		Value 
	FROM
		#tmpRelayParamValue
	WHERE
		DataType = 'Double' 

	SET @paramNumber = @paramNumber + @@ROWCOUNT;


	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'OK', 'RelayParam', @paramNumber, NULL, 'Rows successfully inserted into RelayParam'


	UPDATE 
		v 	
	SET  
		v.ExportStatus = 1, v.FDCExportLogID = @FDCExportLogID 
	FROM 
		web.FDCRelayParameterValue v INNER JOIN
		#tmpAsset tmp ON v.AssetID = tmp.AssetID INNER JOIN
		dbo.RelayParam rp ON rp.AssetID = v.AssetID AND v.RelayParameterID = rp.RelParModelID
	WHERE 
		v.ExportStatus IS NULL AND --AND SyncStatus IS NOT NULL AND SyncStatus = 1 
		tmp.AssetID IN (SELECT AssetID FROM MntAsset WHERE Deleted IS NULL) 

	UPDATE 	web.FDCRelayParameterValue SET  ExportStatus = 0, FDCExportLogID = @FDCExportLogID WHERE ExportStatus IS NULL AND FDCVerificationState IS NOT NULL--AND SyncStatus IS NOT NULL AND SyncStatus = 1 

	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'Failed', 'RelayParam', @@ROWCOUNT, NULL, 'Rows NOT inserted into RelayParam'

	-- ===============================================================================================================================================================
	-- Insert into MntPhysicalValue from FDC to IPS-ENERGY
	-- ===============================================================================================================================================================

	INSERT INTO MntPhysicalValue (ObjectID, ObjectTable, ActualValue, LastUpdate, ItemIndex, PhysicalValueTypeID, MachineName, UserLogIn, IpsUserName)
	SELECT	
		n.AssetID, --ObjectID
		'MntAsset', --ObjectTable
		n.Value, --ActualValue
		n.CreationDate, --LastUpdate
		CASE WHEN n.ShortName = 'I0 (1)' THEN 8
					WHEN n.ShortName = 'Inom(1)' THEN 9
					WHEN n.ShortName = 'Inom(2)' THEN 10
					WHEN n.ShortName = 'Inom(3)' THEN 11
					WHEN n.ShortName = 'V L-L (1)' THEN 12
					WHEN n.ShortName = 'V L-L (2)' THEN 13
					WHEN n.ShortName = 'V L-N (1)' THEN 14
					ELSE NULL END, --ItemIndex
					CASE WHEN n.ShortName = 'I0 (1)' THEN '6f96150c-6782-4867-8bba-618a9eda2096'
					WHEN n.ShortName = 'Inom(1)' THEN '85d3f567-bb70-46f1-8e5b-e73fcd71ee0a'
					WHEN n.ShortName = 'Inom(2)' THEN 'e487e9e5-5692-4d26-a8de-4de0bb57f3d7'
					WHEN n.ShortName = 'Inom(3)' THEN '2d1a2886-3d2b-4d39-8b37-dd101e0b6290'
					WHEN n.ShortName = 'V L-L (1)' THEN '5bf2bc39-e0a6-4f75-aca0-90890056922a'
					WHEN n.ShortName = 'V L-L (2)' THEN 'f6f7925e-ede4-4a1a-84bc-79e57ca4f19b'
					WHEN n.ShortName = 'V L-N (1)' THEN '5d5b256d-1a55-4dd1-a895-3167f388cd8e'
					ELSE NULL END, --PhysicalValueTypeID
		n.CreatedOnMachine, --MachineName
		n.CreatedByLogin, --UserLogIn
		n.CreatedByLogin --IpsUserName
	FROM
		web.FDCRelayNominal n INNER JOIN 
		MntAsset a ON a.AssetID = n.AssetID
	WHERE
		n.CreationDate = (SELECT MAX(CreationDate) FROM web.FDCRelayNominal WHERE AssetID = n.AssetID) AND
		n.AssetID NOT IN (SELECT AssetID FROM web.FDCRelayNominal WHERE Deleted IS NULL)

	UNION ALL

	SELECT	
		n.AssetID, --ObjectID
		'MntAsset', --ObjectTable
		n.PrimValue, --ActualValue
		n.CreationDate, --LastUpdate
		CASE WHEN n.ShortName = 'I0 (1)' THEN 1
					WHEN n.ShortName = 'Inom(1)' THEN 2
					WHEN n.ShortName = 'Inom(2)' THEN 3
					WHEN n.ShortName = 'Inom(3)' THEN 4
					WHEN n.ShortName = 'V L-L (1)' THEN 5
					WHEN n.ShortName = 'V L-L (2)' THEN 6
					WHEN n.ShortName = 'V L-N (1)' THEN 7
					ELSE NULL END, --ItemIndex
		CASE WHEN n.ShortName = 'I0 (1)' THEN 'fc12234d-3ef9-40bc-9943-cd962fbeb2d7'
					WHEN n.ShortName = 'Inom(1)' THEN 'e4853346-7600-49b3-a4ef-9a375d24ddff'
					WHEN n.ShortName = 'Inom(2)' THEN '3eca0384-6f58-4fb0-b11c-8c13707bb533'
					WHEN n.ShortName = 'Inom(3)' THEN '45004cb9-c0c3-4bab-9b36-0a24aa64b125'
					WHEN n.ShortName = 'V L-L (1)' THEN 'ff859c63-b88b-4ed6-b346-43f1390cb204'
					WHEN n.ShortName = 'V L-L (2)' THEN 'e6c637bf-9ef9-48b8-982d-102305b68de1'
					WHEN n.ShortName = 'V L-N (1)' THEN 'f0bf9dca-5319-4d23-ad0c-e91cd5fd48a2'
					ELSE NULL END, --PhysicalValueTypeID
		n.CreatedOnMachine, --MachineName
		n.CreatedByLogin, --UserLogIn
		n.CreatedByLogin --IpsUserName
	FROM	
		web.FDCRelayNominal n INNER JOIN 
		MntAsset a ON a.AssetID = n.AssetID
	WHERE	
		n.CreationDate = (SELECT MAX(CreationDate) FROM web.FDCRelayNominal WHERE AssetID = n.AssetID) AND
		n.AssetID NOT IN (SELECT ObjectID FROM dbo.MntPhysicalValue WHERE Deleted IS NULL)


	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'OK', 'MntPhysicalValue', @@ROWCOUNT, NULL, 'Rows successfully inserted into MntPhysicalValue. Duplicated from FDCRelayNominal'

	UPDATE 
		n
	SET  
		n.ExportStatus = 1, n.FDCExportLogID = @FDCExportLogID 
	FROM 
		web.FDCRelayNominal n
	WHERE 
		n.ExportStatus IS NULL AND n.AssetId IN (SELECT p.ObjectID FROM MntAsset a, MntPhysicalValue p WHERE a.AssetId = p.ObjectID AND ObjectTable = 'MntAsset') --SyncStatus IS NOT NULL AND SyncStatus = 1 
		--n.CreationDate = (SELECT MAX(CreationDate) FROM web.FDCRelayNominal WHERE AssetID = n.AssetID)

	UPDATE 
		n
	SET  
		n.ExportStatus = 0, n.FDCExportLogID = @FDCExportLogID 
	FROM 
		web.FDCRelayNominal n 	
	WHERE 
		n.ExportStatus IS NULL AND n.AssetId NOT IN (SELECT p.ObjectID FROM MntAsset a, MntPhysicalValue p WHERE a.AssetId = p.ObjectID AND ObjectTable = 'MntAsset') AND FDCVerificationState IS NOT NULL--SyncStatus IS NOT NULL AND SyncStatus = 1 
		--n.CreationDate = (SELECT MAX(CreationDate) FROM web.FDCRelayNominal WHERE AssetID = n.AssetID)

	EXEC web.[FDCExportLogDetailInsert] @FDCExportLogID, 'Insert', 'Failed', 'MntPhysicalValue', @@ROWCOUNT, NULL, 'Rows NOT inserted into MntPhysicalValue'


	DROP TABLE #tmpAsset
	DROP TABLE #tmpRelayParamValue


	SELECT
		[FDCExportLogDetailID],
		[FDCExportLogID],
		[LogDate],
		[ProcessType],
		[ProcessStatus],
		[TableName],
		[RowsAffected],
		[AssetID],
		[LogMessage]
	FROM 
		[web].[FDCExportLogDetail]
	WHERE 
		[FDCExportLogID] = @fdcExportLogID

END
GO
/****** Object:  StoredProcedure [web].[FDCExportLogDetailInsert]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


Create PROCEDURE [web].[FDCExportLogDetailInsert] 
(
	@exportLogID UNIQUEIDENTIFIER,
	@processType VARCHAR(50), 
	@processStatus VARCHAR(10), 
	@tableName NVARCHAR(100), 
	@rowsAffected INT,
	@assetID UNIQUEIDENTIFIER, 
	@logMessage NVARCHAR(2000)
)
AS
BEGIN

	SET NOCOUNT ON;

	INSERT INTO [web].[FDCExportLogDetail]
	(
        [FDCExportLogID],
		[LogDate],
		[ProcessType],
		[ProcessStatus],
		[TableName],
		[RowsAffected],
        [AssetID],
        [LogMessage]
	)
     VALUES
    (
		@exportLogID, 
		GETDATE(),
		@processType,
		@processStatus,
		@tableName,
		@rowsAffected,
		@assetID, 
		@logMessage
	)

END

GO
/****** Object:  StoredProcedure [web].[FDCExportLogInsert]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [web].[FDCExportLogInsert] (@createdByLogin NVARCHAR(50), @createdOnMachine NVARCHAR(50), @ipsUserNameCreated NVARCHAR(50))
AS
BEGIN

	SET NOCOUNT ON;


	INSERT INTO [web].[FDCExportLog]
    (
        [LogDate],
        [CreatedByLogin],
        [CreatedOnMachine],
        [IpsUserNameCreated]
	)
	SELECT 
		GETDATE(),
		@createdByLogin, 
		@createdOnMachine, 
		@ipsUserNameCreated


END
GO
/****** Object:  StoredProcedure [web].[GetActualCimModelSvgImage]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [web].[GetActualCimModelSvgImage] @UserName nvarchar(50), @SubstationLocationID UNIQUEIDENTIFIER
AS
BEGIN

--DECLARE @UserName AS nvarchar(50);
SET @UserName = 'IPS-ENERGY';

--DECLARE @SubstationLocationID AS uniqueidentifier;
SET @SubstationLocationID = '0FE93279-C394-4AC7-9BE4-72FE7E8F733B';

DECLARE @ActualModelVersionID AS uniqueidentifier;
DECLARE @HistoryVersion int;
DECLARE @ModelPartID as uniqueidentifier;
DECLARE @ModelPart int;

SELECT TOP 1 @ActualModelVersionID = ModelPartVersionID FROM CimNmmUserContext 
WHERE UserName = @UserName AND Deleted IS NULL;

SELECT 
       @ModelPart = ModelPart,
       @ModelPartID = ModelPartID,
       @HistoryVersion = HistoryVersion 
FROM CimNmmModelPartVersion WHERE ModelPartVersionID = @ActualModelVersionID;

SELECT TOP 1 SvgFile FROM CimGraphic WHERE 
       CimModelID = @ModelPartID AND 
       CimContainerID = @SubstationLocationID AND
       HistoryVersionCreated <= @HistoryVersion AND
       Deleted IS NULL
ORDER BY HistoryVersionCreated DESC

END
GO
/****** Object:  StoredProcedure [web].[GetOfflineData]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [web].[GetOfflineData] @userId UNIQUEIDENTIFIER 
AS
BEGIN



DECLARE @result TABLE
(
  Id UNIQUEIDENTIFIER,

  --resource to handle
  ResourceId NVARCHAR(50),
  
  -- comma separated values for given resource 
  Guids ntext 
)

DECLARE @WorkOrder TABLE 
(MntWorkOrderID UNIQUEIDENTIFIER,
AssetID UNIQUEIDENTIFIER, 
FolderID UNIQUEIDENTIFIER)

INSERT INTO @WorkOrder 
		(MntWorkOrderID,
		AssetID,
		FolderID)
SELECT DISTINCT 
		MntWorkOrderId ,
		AssetID,
		FolderID
FROM dbo.MntWorkOrder 
WHERE  Deleted IS NULL AND 
	   ProcStatus=2 AND
	   REPLACE(Responsibility,'@@','') IN (SELECT CAST (@userId  AS NVARCHAR(250)) UNION SELECT DISTINCT CAST(GroupID AS NVARCHAR(250)) FROM dbo.UsrUsersGroups WHERE UserID=@userId )

DELETE FROM @WorkOrder WHERE FolderID IS NULL  

INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
		'workOrders',
		ISNULL(STUFF (
				(SELECT DISTINCT ','+
					CAST(MntWorkOrderID AS NVARCHAR(36))
					FROM @WorkOrder
					FOR xml path('')
				),1
				,1
				,''),'')


INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
		'locations',
		ISNULL(STUFF ((SELECT DISTINCT ','+
					CAST(REPLACE(a.FolderPath,'/',',') AS  NVARCHAR(740))
				FROM (SELECT DISTINCT fp.FolderPath FROM  @WorkOrder  wo LEFT JOIN 
				dbo.MntAsset at ON at.AssetId=wo.AssetID AND at.Deleted IS NULL INNER JOIN
				MntFolderPath fp ON ISNULL(wo.FolderID,at.FolderID)=fp.FolderID AND fp.Deleted IS NULL
				UNION
				SELECT DISTINCT fp.FolderPath
				FROM dbo.MntAction  ac LEFT JOIN 
				dbo.MntAsset at ON at.AssetId=ac.AssetID  AND at.Deleted IS NULL INNER JOIN
				MntFolderPath fp ON ISNULL(ac.FolderID,at.FolderID)=fp.FolderID AND fp.Deleted IS NULL
				WHERE ac.MntWorkOrderId IN 
					(SELECT MntWorkOrderId FROM @WorkOrder) AND ac.Deleted IS NULL) a  
				FOR xml path(''))
				,1
				,1
				,''),'')

INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
		'assets',
		ISNULL(STUFF (
			(SELECT DISTINCT ','+
				CAST(AssetID AS NVARCHAR(36))
				FROM 
				(
				SELECT 
					DISTINCT AssetID
				FROM @WorkOrder
				UNION 
				SELECT DISTINCT AssetID
				FROM MntAction 
				WHERE MntWorkOrderID IN (
					SELECT MntWorkOrderID
					FROM @WorkOrder)
				AND Deleted IS NULL
				) a
				FOR xml path('')
			),1
			,1
			,''),'')

INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
	'actions',
	ISNULL(STUFF
		(
		 (SELECT DISTINCT ','+
			CAST(MntActionId AS NVARCHAR(36))
		  FROM dbo.MntAction 
		  WHERE Deleted IS NULL AND MntWorkOrderId IN 
			(SELECT MntWorkOrderId 
				FROM @WorkOrder )	
		FOR xml path ('')
		),1
		,1
		,''),'')
INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
	'notifications',
	ISNULL(STUFF (
			(SELECT DISTINCT ','+
			CAST (NotificationId AS NVARCHAR(36))
			FROM dbo.MntNotification 
			WHERE  Deleted IS NULL AND SourceEventID IN 
				(SELECT MntActionId 
				FROM dbo.MntAction 
				WHERE Deleted IS NULL AND MntWorkOrderId IN 
				(SELECT MntWorkOrderId 
					FROM @WorkOrder  )
				UNION 
				SELECT MntTaskID 
				FROM dbo.MntTask 
				WHERE Deleted IS NULL AND MntActionId IN 
				(SELECT MntActionId 
				FROM dbo.MntAction 
				WHERE Deleted IS NULL AND MntWorkOrderId IN 
				(SELECT MntWorkOrderId 
					FROM @WorkOrder)) ) 
			FOR xml path('')
			),1
			,1
			,''
		  ),'')
INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
	'tasks',
	ISNULL(STUFF(
			(SELECT DISTINCT ','+
					CAST(MntTaskID AS NVARCHAR(36))
				FROM dbo.MntTask 
				WHERE Deleted IS NULL AND MntActionId IN
				(
					SELECT MntActionId
					 FROM dbo.MntAction 
					WHERE Deleted IS NULL AND MntWorkOrderId IN 
						(SELECT MntWorkOrderId 
						FROM @WorkOrder  ))	
			FOR xml path ('')
			),1
			,1
			,''
		 ),'')


INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
	'attachments' AS Category,
	ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(AttachmentId AS NVARCHAR(36))
			 FROM dbo.MntAttachment 
			 WHERE Deleted IS NULL AND RowID IN 
			 (SELECT MntWorkOrderId 
						FROM @WorkOrder)
			 FOR xml path ('')
			 ),1
			 ,1
			 ,''
			 ),'') + 
			 ISNULL(STUFF(
				(SELECT DISTINCT ','+
					CAST(AttachmentId AS NVARCHAR(36))
				 FROM dbo.MntAttachment 
				 WHERE Deleted IS NULL AND RowID IN 
				(
						SELECT MntActionId
						 FROM dbo.MntAction 
						WHERE Deleted IS NULL AND MntWorkOrderId IN 
							(SELECT MntWorkOrderId 
							FROM @WorkOrder  )
				)	
				 FOR xml path ('')
				 ),1
				 ,0
				 ,''
				 ),'') +
			ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(AttachmentId AS NVARCHAR(36))
			 FROM dbo.MntAttachment 
			 WHERE Deleted IS NULL AND RowID IN 
			(
					SELECT MntTemplActionId
					 FROM dbo.MntAction 
					WHERE Deleted IS NULL AND MntWorkOrderId IN 
						(SELECT MntWorkOrderId 
						FROM @WorkOrder  )
			)	
			 FOR xml path ('')
			 ),1
			 ,0
			 ,''
			 ),'') + 
		ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(AttachmentId AS NVARCHAR(36))
			 FROM dbo.MntAttachment 
			 WHERE Deleted IS NULL AND RowID IN 
			(
				SELECT 
					DISTINCT AssetID
				FROM @WorkOrder
				UNION 
				SELECT DISTINCT AssetID
				FROM MntAction 
				WHERE MntWorkOrderID IN (
					SELECT MntWorkOrderID
					FROM @WorkOrder)
				AND Deleted IS NULL
			)	
			 FOR xml path ('')
			 ),1
			 ,0
			 ,''
			 ),'')+
		ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(AttachmentId AS NVARCHAR(36))
			 FROM dbo.MntAttachment 
			 WHERE Deleted IS NULL AND RowID IN 
			(SELECT 
				AssetTypeID 
			 FROM MntAsset 
			 WHERE AssetID IN 
			 (
				SELECT 
					DISTINCT AssetID
				FROM @WorkOrder
				UNION 
				SELECT DISTINCT AssetID
				FROM MntAction 
				WHERE MntWorkOrderID IN (
					SELECT MntWorkOrderID
					FROM @WorkOrder)
				AND Deleted IS NULL
				)
			)	
			 FOR xml path ('')
			 ),1
			 ,0
			 ,''
			 ),'') +

		ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(AttachmentId AS NVARCHAR(36))
			 FROM dbo.MntAttachment 
			 WHERE Deleted IS NULL AND RowID IN 
			(SELECT 
				atp.MntGroupTypeID 
			 FROM MntAsset ast INNER JOIN 
				MntAssetType atp ON ast.AssetTypeID =atp.AssetTypeID 
			 WHERE ast.AssetID IN 
			 (
				SELECT 
					DISTINCT AssetID
				FROM @WorkOrder
				UNION 
				SELECT DISTINCT AssetID
				FROM MntAction 
				WHERE MntWorkOrderID IN (
					SELECT MntWorkOrderID
					FROM @WorkOrder)
				AND Deleted IS NULL
				)
			)	
			 FOR xml path ('')
			 ),1
			 ,0
			 ,''
			 ),'') +

			ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(AttachmentId AS NVARCHAR(36))
			 FROM dbo.MntAttachment 
			 WHERE Deleted IS NULL AND RowID IN 
			(
				SELECT 
					DISTINCT FolderID
				FROM @WorkOrder
				UNION 
				SELECT DISTINCT ast.FolderId
				FROM @WorkOrder wo INNER JOIN  
					MntAsset ast ON wo.AssetID=ast.AssetId
				AND ast.Deleted IS NULL
				UNION 
				SELECT 
					DISTINCT FolderID
				FROM MntAction
				WHERE Deleted IS NULL
					AND MntWorkOrderId IN 
						(SELECT MntWorkOrderID FROM @WorkOrder)
				UNION 
				SELECT 
					DISTINCT ast.FolderID
				FROM MntAction act INNER JOIN 
					MntAsset ast ON act.AssetId =ast.AssetID
				WHERE act.Deleted IS NULL
					AND ast.Deleted IS NULL
					AND act.MntWorkOrderId IN 
						(SELECT MntWorkOrderID FROM @WorkOrder)
				
			)	
			 FOR xml path ('')
			 ),1
			 ,0
			 ,''
			 ),'')  +

			 	ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(AttachmentId AS NVARCHAR(36))
			 FROM dbo.MntAttachment 
			 WHERE Deleted IS NULL AND RowID IN 
			(
				SELECT DISTINCT 
					NotificationId 
				FROM dbo.MntNotification 
				WHERE  Deleted IS NULL AND SourceEventID IN 
					(SELECT MntActionId 
					FROM dbo.MntAction 
					WHERE Deleted IS NULL AND MntWorkOrderId IN 
					(SELECT MntWorkOrderId 
						FROM @WorkOrder  )
				UNION 
					SELECT MntTaskID 
					FROM dbo.MntTask 
					WHERE Deleted IS NULL AND MntActionId IN 
					(SELECT MntActionId 
					FROM dbo.MntAction 
					WHERE Deleted IS NULL AND MntWorkOrderId IN 
						(SELECT MntWorkOrderId 
							FROM @WorkOrder)
				
			)
			))	
			 FOR xml path ('')
			 ),1
			 ,0
			 ,''
			 ),'') 

			
INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
	'mails',
	ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(MailID AS NVARCHAR(36))
			 FROM dbo.MntMail
			 WHERE Deleted IS NULL AND [To]=(SELECT EMail FROM dbo.UsrUsers WHERE UserID=CAST (@userId  AS NVARCHAR(250))) AND ObjectID IN 
				(
					SELECT NotificationId
					FROM dbo.MntNotification 
					WHERE  Deleted IS NULL AND SourceObjectID IN 
						(SELECT ISNULL (FolderID,AssetID)
						FROM @WorkOrder
						UNION 
						SELECT  ISNULL(FolderID,AssetID)
						FROM dbo.MntAction 
						WHERE Deleted IS NULL AND MntWorkOrderId IN 
						(SELECT MntWorkOrderId 
						FROM @WorkOrder  ))
				) FOR xml path ('')
			),1
			,1
			,''
		 ),'')

INSERT INTO @result (Id, ResourceId ,Guids)
SELECT (SELECT NEWID()),
	'resources',
	ISNULL(STUFF(
			(SELECT DISTINCT ','+
				CAST(ResourceChangeID AS NVARCHAR(36))
					
					FROM web.ResourceChangesView
					WHERE  ParentObjectID IN 
						(SELECT MntWorkOrderId
						FROM @WorkOrder
						UNION 
						SELECT  MntActionId
						FROM dbo.MntAction 
						WHERE Deleted IS NULL AND MntWorkOrderId IN 
						(SELECT MntWorkOrderId 
						FROM @WorkOrder  )
				) FOR xml path ('')
			),1
			,1
			,''
		 ),'')

--INSERT INTO @result (ResourceId ,Guids)
--SELECT 
--	'mo',
--	ISNULL(STUFF
--		(
--		 (SELECT DISTINCT ','+
--			CAST(AssetID AS NVARCHAR(36))
--		  FROM web.ActionMO('Correct') 
--		  WHERE AssetID IN 
--		  (
--				SELECT 
--					DISTINCT AssetID
--				FROM @WorkOrder
--				UNION 
--				SELECT DISTINCT AssetID
--				FROM MntAction 
--				WHERE MntWorkOrderID IN (
--					SELECT MntWorkOrderID
--					FROM @WorkOrder)
--				AND Deleted IS NULL
--				)  
--		 -- WHERE  MntWorkOrderId IN 
--			--(SELECT MntWorkOrderId 
--			--	FROM @WorkOrder )	
--		FOR xml path ('')
--		),1
--		,1
--		,''),'')

		 SELECT * FROM  @result

END
GO
/****** Object:  StoredProcedure [web].[GetOfflineDataByLocation]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [web].[GetOfflineDataByLocation]
(
    @Locations VARCHAR(MAX),
    @userId UNIQUEIDENTIFIER,
	@locationViewId UNIQUEIDENTIFIER = NULL,
	@cacheDbName NVARCHAR(125) = NULL
)
AS
BEGIN
    DECLARE @result TABLE
    (
		Id UNIQUEIDENTIFIER,
		ResourceId NVARCHAR(50), --resource to handle
		Guids ntext --comma separated values for given resource 
    )

    DECLARE @InputLocations TABLE (LocationID NVARCHAR(50))

	IF @LocationViewId IS NULL OR @CacheDbName IS NULL
	BEGIN
		PRINT 'Use Locations from input.';

		DECLARE @SplitOn NVARCHAR(5)
    
		SET @SplitOn = ','

		IF @Locations IS NULL RETURN

		DECLARE @SplitOnLen INT = LEN(@SplitOn)
		DECLARE @StartAt INT = 1
		DECLARE @EndAt INT
		DECLARE @DataLen INT

		WHILE 1=1
		BEGIN

			SET @EndAt = CHARINDEX(@SplitOn,@Locations,@StartAt)
			SET @DataLen = CASE @EndAt WHEN 0 THEN LEN(@Locations) ELSE @EndAt-@StartAt END

			INSERT INTO @InputLocations (LocationID)
			SELECT  SUBSTRING(@Locations,@StartAt,@DataLen) 

				IF 
					@EndAt = 0 
				BREAK

			SET @StartAt = @EndAt + @SplitOnLen
		END

		INSERT INTO @InputLocations 
			(LocationID)
		SELECT 
			fp.FolderID 
		FROM @InputLocations il 
		INNER JOIN MntFolderPath fp ON  fp.FolderPath LIKE '%'+il.LocationID+'%' COLLATE Latin1_General_BIN
		WHERE 
			fp.Deleted IS NULL 
			AND il.LocationID<>fp.FolderID
	END
	ELSE
	BEGIN
		PRINT 'Use Locations from LocationView.';
		PRINT 'LocationViewId: ' + COALESCE(CAST(@LocationViewId AS NVARCHAR(50)), 'NULL');
		PRINT 'CacheDbName: ' + COALESCE(@CacheDbName, 'NULL');

		DECLARE 
			@CacheTableSynonym NVARCHAR(MAX),
			@DynamicQuery NVARCHAR(MAX);

		--SELECT TOP 1 @CacheDbName = [name] FROM sys.databases WHERE [name] like '%cache%';
		--IF @CacheDbName IS NULL RETURN

		SET @DynamicQuery = '
			SELECT @CacheTableSynonym = CacheTableSynonym
			FROM ' + QUOTENAME(@CacheDbName) + '.[dbo].[CacheInstance]
			WHERE Deleted IS NULL 
			AND IpsEnergyUserId = @userId 
			AND ClientCacheInstanceId = @locationViewId';

		EXEC sp_executesql @DynamicQuery,
			N'@userId UNIQUEIDENTIFIER, @locationViewId UNIQUEIDENTIFIER, @CacheTableSynonym NVARCHAR(MAX) OUTPUT',
			@userId = @userId, 
			@locationViewId = @locationViewId, 
			@CacheTableSynonym = @CacheTableSynonym OUTPUT;

		SET @DynamicQuery = '
			SELECT CAST(FolderID AS NVARCHAR(50)) AS LocationID
			FROM ' + QUOTENAME(@CacheDbName) + '.[dbo].' + QUOTENAME(@CacheTableSynonym) + '
			WHERE Selected = 1 OR CheckStatus = 1';

		INSERT INTO @InputLocations (LocationID) EXEC sp_executesql @DynamicQuery;
	END;

    -- main holder of information used for the rest of the logic
    DECLARE @WorkOrder TABLE 
    (
        MntWorkOrderID UNIQUEIDENTIFIER,
        AssetID UNIQUEIDENTIFIER, 
        FolderID UNIQUEIDENTIFIER
    )

    INSERT INTO @WorkOrder 
    (
        MntWorkOrderID,
        AssetID,
        FolderID
    )
    SELECT DISTINCT 
        MntWorkOrderId,
        AssetID,
        FolderID
    FROM 
        dbo.MntWorkOrder 
    WHERE 
        Deleted IS NULL 
        AND ProcStatus=2 
        AND	FolderID IN (SELECT LocationID FROM @InputLocations)
    UNION 
    SELECT DISTINCT 
        MntWorkOrderId,
        AssetID,
        FolderID
    FROM 
        dbo.MntWorkOrder 
    WHERE  
        Deleted IS NULL AND
        AssetID IN (SELECT AssetID FROM MntAsset WHERE FolderID IN (SELECT LocationID FROM @InputLocations) AND Deleted IS NULL)

    -- logic for the resources
    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'workOrders',
        ISNULL(STUFF (
                (SELECT DISTINCT ','+
                    CAST(MntWorkOrderID AS NVARCHAR(36))
                    FROM @WorkOrder
                    FOR xml path('')
                ),1
                ,1
                ,''),'')

    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'locations',
        ISNULL(STUFF ((SELECT DISTINCT ','+
                    CAST(REPLACE(a.FolderPath,'/',',') AS  NVARCHAR(740))
                FROM (
					SELECT DISTINCT fp.FolderPath 
					FROM  @WorkOrder  wo 
					LEFT JOIN dbo.MntAsset at ON at.AssetId=wo.AssetID AND at.Deleted IS NULL 
					INNER JOIN MntFolderPath fp ON ISNULL(wo.FolderID,at.FolderID)=fp.FolderID AND fp.Deleted IS NULL
                UNION
					SELECT DISTINCT fp.FolderPath
					FROM dbo.MntAction  ac 
					LEFT JOIN dbo.MntAsset at ON at.AssetId=ac.AssetID AND at.Deleted IS NULL 
					INNER JOIN MntFolderPath fp ON ISNULL(ac.FolderID,at.FolderID)=fp.FolderID AND fp.Deleted IS NULL
					WHERE 
						ac.MntWorkOrderId IN (
							SELECT MntWorkOrderId FROM @WorkOrder) AND ac.Deleted IS NULL
						) a 
                FOR xml path(''))
                ,1
                ,1
                ,''),'')

    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'assets',
        ISNULL(STUFF (
            (SELECT DISTINCT ','+
                CAST(AssetID AS NVARCHAR(36))
                FROM 
                (
                SELECT DISTINCT AssetID
                FROM @WorkOrder
                UNION 
                SELECT DISTINCT AssetID
                FROM MntAction 
                WHERE 
					MntWorkOrderID IN (
						SELECT MntWorkOrderID
						FROM @WorkOrder
					)
					AND Deleted IS NULL
                ) a
                FOR xml path('')
            ),1
            ,1
            ,''),'')

    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'actions',
        ISNULL(STUFF
            (
            (SELECT DISTINCT ','+
                CAST(MntActionId AS NVARCHAR(36))
            FROM dbo.MntAction 
            WHERE Deleted IS NULL AND MntWorkOrderId IN 
                (
					SELECT MntWorkOrderId 
                    FROM @WorkOrder 
				)	
            FOR xml path ('')
            ),1
            ,1
            ,''),'')

    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'notifications',
        ISNULL(STUFF (
                (SELECT DISTINCT ','+
                CAST (NotificationId AS NVARCHAR(36))
                FROM dbo.MntNotification 
                WHERE  Deleted IS NULL AND SourceEventID IN 
                    (SELECT MntActionId 
                    FROM dbo.MntAction 
                    WHERE Deleted IS NULL AND MntWorkOrderId IN 
                    (SELECT MntWorkOrderId 
                        FROM @WorkOrder  )
                    UNION 
                    SELECT MntTaskID 
                    FROM dbo.MntTask 
                    WHERE Deleted IS NULL AND MntActionId IN 
                    (SELECT MntActionId 
                    FROM dbo.MntAction 
                    WHERE Deleted IS NULL AND MntWorkOrderId IN 
                    (SELECT MntWorkOrderId 
                        FROM @WorkOrder)) ) 
                FOR xml path('')
                ),1
                ,1
                ,''
            ),'')

    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'tasks',
        ISNULL(STUFF(
                (SELECT DISTINCT ','+
                        CAST(MntTaskID AS NVARCHAR(36))
                    FROM dbo.MntTask 
                    WHERE Deleted IS NULL AND MntActionId IN
                    (
                        SELECT MntActionId
                        FROM dbo.MntAction 
                        WHERE Deleted IS NULL AND MntWorkOrderId IN 
                            (SELECT MntWorkOrderId 
                            FROM @WorkOrder  ))	
                FOR xml path ('')
                ),1
                ,1
                ,''
            ),'')
            
    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'attachments' AS Category,
        ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(AttachmentId AS NVARCHAR(36))
                FROM dbo.MntAttachment 
                WHERE Deleted IS NULL AND RowID IN 
                (SELECT MntWorkOrderId 
                            FROM @WorkOrder)
                FOR xml path ('')
                ),1
                ,1
                ,''
                ),'') + 
                ISNULL(STUFF(
                    (SELECT DISTINCT ','+
                        CAST(AttachmentId AS NVARCHAR(36))
                    FROM dbo.MntAttachment 
                    WHERE Deleted IS NULL AND RowID IN 
                    (
                            SELECT MntActionId
                            FROM dbo.MntAction 
                            WHERE Deleted IS NULL AND MntWorkOrderId IN 
                                (SELECT MntWorkOrderId 
                                FROM @WorkOrder  )
                    )	
                    FOR xml path ('')
                    ),1
                    ,0
                    ,''
                    ),'') +
                ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(AttachmentId AS NVARCHAR(36))
                FROM dbo.MntAttachment 
                WHERE Deleted IS NULL AND RowID IN 
                (
                        SELECT MntTemplActionId
                        FROM dbo.MntAction 
                        WHERE Deleted IS NULL AND MntWorkOrderId IN 
                            (SELECT MntWorkOrderId 
                            FROM @WorkOrder  )
                )	
                FOR xml path ('')
                ),1
                ,0
                ,''
                ),'') + 
            ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(AttachmentId AS NVARCHAR(36))
                FROM dbo.MntAttachment 
                WHERE Deleted IS NULL AND RowID IN 
                (
                    SELECT 
                        DISTINCT AssetID
                    FROM @WorkOrder
                    UNION 
                    SELECT DISTINCT AssetID
                    FROM MntAction 
                    WHERE MntWorkOrderID IN (
                        SELECT MntWorkOrderID
                        FROM @WorkOrder)
                    AND Deleted IS NULL
                )	
                FOR xml path ('')
                ),1
                ,0
                ,''
                ),'')+
            ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(AttachmentId AS NVARCHAR(36))
                FROM dbo.MntAttachment 
                WHERE Deleted IS NULL AND RowID IN 
                (SELECT 
                    AssetTypeID 
                FROM MntAsset 
                WHERE AssetID IN 
                (
                    SELECT 
                        DISTINCT AssetID
                    FROM @WorkOrder
                    UNION 
                    SELECT DISTINCT AssetID
                    FROM MntAction 
                    WHERE MntWorkOrderID IN (
                        SELECT MntWorkOrderID
                        FROM @WorkOrder)
                    AND Deleted IS NULL
                    )
                )	
                FOR xml path ('')
                ),1
                ,0
                ,''
                ),'') +

            ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(AttachmentId AS NVARCHAR(36))
                FROM dbo.MntAttachment 
                WHERE Deleted IS NULL AND RowID IN 
                (SELECT 
                    atp.MntGroupTypeID 
                FROM MntAsset ast INNER JOIN 
                    MntAssetType atp ON ast.AssetTypeID =atp.AssetTypeID 
                WHERE ast.AssetID IN 
                (
                    SELECT 
                        DISTINCT AssetID
                    FROM @WorkOrder
                    UNION 
                    SELECT DISTINCT AssetID
                    FROM MntAction 
                    WHERE MntWorkOrderID IN (
                        SELECT MntWorkOrderID
                        FROM @WorkOrder)
                    AND Deleted IS NULL
                    )
                )	
                FOR xml path ('')
                ),1
                ,0
                ,''
                ),'') +

                ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(AttachmentId AS NVARCHAR(36))
                FROM dbo.MntAttachment 
                WHERE Deleted IS NULL AND RowID IN 
                (
                    SELECT 
                        DISTINCT FolderID
                    FROM @WorkOrder
                    UNION 
                    SELECT DISTINCT ast.FolderId
                    FROM @WorkOrder wo INNER JOIN  
                        MntAsset ast ON wo.AssetID=ast.AssetId
                    AND ast.Deleted IS NULL
                    UNION 
                    SELECT 
                        DISTINCT FolderID
                    FROM MntAction
                    WHERE Deleted IS NULL
                        AND MntWorkOrderId IN 
                            (SELECT MntWorkOrderID FROM @WorkOrder)
                    UNION 
                    SELECT 
                        DISTINCT ast.FolderID
                    FROM MntAction act INNER JOIN 
                        MntAsset ast ON act.AssetId =ast.AssetID
                    WHERE act.Deleted IS NULL
                        AND ast.Deleted IS NULL
                        AND act.MntWorkOrderId IN 
                            (SELECT MntWorkOrderID FROM @WorkOrder)
                    
                )	
                FOR xml path ('')
                ),1
                ,0
                ,''
                ),'')  +

                    ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(AttachmentId AS NVARCHAR(36))
                FROM dbo.MntAttachment 
                WHERE Deleted IS NULL AND RowID IN 
                (
                    SELECT DISTINCT 
                        NotificationId 
                    FROM dbo.MntNotification 
                    WHERE  Deleted IS NULL AND SourceEventID IN 
                        (SELECT MntActionId 
                        FROM dbo.MntAction 
                        WHERE Deleted IS NULL AND MntWorkOrderId IN 
                        (SELECT MntWorkOrderId 
                            FROM @WorkOrder  )
                    UNION 
                        SELECT MntTaskID 
                        FROM dbo.MntTask 
                        WHERE Deleted IS NULL AND MntActionId IN 
                        (SELECT MntActionId 
                        FROM dbo.MntAction 
                        WHERE Deleted IS NULL AND MntWorkOrderId IN 
                            (SELECT MntWorkOrderId 
                                FROM @WorkOrder)
                    
                )
                ))	
                FOR xml path ('')
                ),1
                ,0
                ,''
                ),'') 

    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'mails',
        ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(MailID AS NVARCHAR(36))
                FROM dbo.MntMail
                WHERE Deleted IS NULL AND [To]=(SELECT EMail FROM dbo.UsrUsers WHERE UserID=CAST (@userId  AS NVARCHAR(250))) AND ObjectID IN 
                    (
                        SELECT NotificationId
                        FROM dbo.MntNotification 
                        WHERE  Deleted IS NULL AND SourceObjectID IN 
                            (SELECT ISNULL (FolderID,AssetID)
                            FROM @WorkOrder
                            UNION 
                            SELECT  ISNULL(FolderID,AssetID)
                            FROM dbo.MntAction 
                            WHERE Deleted IS NULL AND MntWorkOrderId IN 
                            (SELECT MntWorkOrderId 
                            FROM @WorkOrder  ))
                    ) FOR xml path ('')
                ),1
                ,1
                ,''
            ),'')

    INSERT INTO @result (Id, ResourceId ,Guids)
    SELECT (SELECT NEWID()),
        'resources',
        ISNULL(STUFF(
                (SELECT DISTINCT ','+
                    CAST(ResourceChangeID AS NVARCHAR(36))
                        
                        FROM web.ResourceChangesView
                        WHERE  ParentObjectID IN 
                            (SELECT MntWorkOrderId
                            FROM @WorkOrder
                            UNION 
                            SELECT  MntActionId
                            FROM dbo.MntAction 
                            WHERE Deleted IS NULL AND MntWorkOrderId IN 
                            (SELECT MntWorkOrderId 
                            FROM @WorkOrder  )
                    ) AND Deleted IS NULL FOR xml path ('')
                ),1
                ,1
                ,''
            ),'')

    --INSERT INTO @result (ResourceId ,Guids)
    --SELECT 
    --	'mo',
    --	ISNULL(STUFF
    --		(
    --		 (SELECT DISTINCT ','+
    --			CAST(AssetID AS NVARCHAR(36))
    --		  FROM web.ActionMO('Correct') 
    --		  WHERE AssetID IN 
    --		  (
    --				SELECT 
    --					DISTINCT AssetID
    --				FROM @WorkOrder
    --				UNION 
    --				SELECT DISTINCT AssetID
    --				FROM MntAction 
    --				WHERE MntWorkOrderID IN (
    --					SELECT MntWorkOrderID
    --					FROM @WorkOrder)
    --				AND Deleted IS NULL
    --				)  
    --		 -- WHERE  MntWorkOrderId IN 
    --			--(SELECT MntWorkOrderId 
    --			--	FROM @WorkOrder )	
    --		FOR xml path ('')
    --		),1
    --		,1
    --		,''),'')

    SELECT * FROM  @result
END
GO
/****** Object:  StoredProcedure [web].[GetSystemHealthIndex]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [web].[GetSystemHealthIndex]
AS
BEGIN
	SET NOCOUNT ON;

    
	SELECT
		NEWID () AS [Id],
		g.descriptionENU AS [AssetGroup],
		h.AlertClassIndex AS [AlertClassIndex],
		h.AlertClassText AS [AlertClassText],
		NULL AS [Percentage]
	FROM
		CmHealthIndex h INNER JOIN
		MntAsset a ON h.HealthIndexId = a.AssetId INNER JOIN
		MntAssetType t ON a.AssetTypeId = t.AssetTypeId INNER JOIN
		MntGroupType g ON t.MntGroupTypeId = g.MntGroupTypeId INNER JOIN
		MntFolderPath f ON a.FolderId = f.FolderID LEFT JOIN
		MntDevice d ON a.AssetId = d.AssetId 
	WHERE
		a.Deleted IS NULL AND
		f.Deleted IS NULL AND
		f.LocationPathENU LIKE 'IPS Internal Demo/Distributie Energie Electrica Romania (DEER)%'  --- only for DEER DEMO

	UNION ALL

	SELECT 
		station.FolderId  AS [Id],
		'Substation' AS [AssetGroup],
		MAX(hi.AlertClassIndex) AS AlertClassIndex,
		CaSE 
			WHEN MAX(hi.AlertClassIndex) = 10 THEN 'VERY POOR'
			WHEN MAX(hi.AlertClassIndex) = 7 THEN 'POOR'
			WHEN MAX(hi.AlertClassIndex) = 4 THEN 'FAIR'
			WHEN MAX(hi.AlertClassIndex) = 1 THEN 'GOOD'
		END AS AlertClassText,
		NULL AS[Percentage]
	FROM 
		MntFolder station INNER JOIN 
		MntFolderPath fp ON station.FolderId = fp.FolderID INNER JOIN 
		MntFolder asset ON station.FolderId = asset.StationID INNER JOIN 
		MntAsset a ON asset.FolderId = a.FolderId LEFT JOIN 
		CmHealthIndex hi ON a.AssetId = hi.HealthIndexID
	WHERE 
		station.Deleted IS NULL AND
		asset.Deleted IS NULL AND
		a.Deleted IS NULL AND
		--fp.LocationPathENU LIKE 'TNB-T%'  AND
		fp.LocationPathENU LIKE 'IPS Internal Demo/Distributie Energie Electrica Romania (DEER)%'  AND
		hi.AlertClassIndex IS NOT NULL
	GROUP BY 
		station.FolderID
END
GO
/****** Object:  StoredProcedure [web].[GetSystemHealthIndexWater]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [web].[GetSystemHealthIndexWater]
AS
BEGIN
	SET NOCOUNT ON;

    
	SELECT
		NEWID () AS [Id],
		g.descriptionENU AS [AssetGroup],
		h.AlertClassIndex AS [AlertClassIndex],
		h.AlertClassText AS [AlertClassText],
		NULL AS [Percentage]
	FROM
		CmHealthIndex h INNER JOIN
		MntAsset a ON h.HealthIndexId = a.AssetId INNER JOIN
		MntAssetType t ON a.AssetTypeId = t.AssetTypeId INNER JOIN
		MntGroupType g ON t.MntGroupTypeId = g.MntGroupTypeId INNER JOIN
		MntFolderPath f ON a.FolderId = f.FolderID LEFT JOIN
		MntDevice d ON a.AssetId = d.AssetId 
	WHERE
		a.Deleted IS NULL AND
		f.Deleted IS NULL AND
		f.LocationPathENU LIKE 'IPS Internal Demo/Distributie Energie Electrica Romania (DEER)%'  --- only for DEER DEMO

	UNION ALL

	SELECT 
		station.FolderId  AS [Id],
		'Substation' AS [AssetGroup],
		MAX(hi.AlertClassIndex) AS AlertClassIndex,
		CaSE 
			WHEN MAX(hi.AlertClassIndex) = 10 THEN 'VERY POOR'
			WHEN MAX(hi.AlertClassIndex) = 7 THEN 'POOR'
			WHEN MAX(hi.AlertClassIndex) = 4 THEN 'FAIR'
			WHEN MAX(hi.AlertClassIndex) = 1 THEN 'GOOD'
		END AS AlertClassText,
		NULL AS[Percentage]
	FROM 
		MntFolder station INNER JOIN 
		MntFolderPath fp ON station.FolderId = fp.FolderID INNER JOIN 
		MntFolder asset ON station.FolderId = asset.StationID INNER JOIN 
		MntAsset a ON asset.FolderId = a.FolderId LEFT JOIN 
		CmHealthIndex hi ON a.AssetId = hi.HealthIndexID
	WHERE 
		station.Deleted IS NULL AND
		asset.Deleted IS NULL AND
		a.Deleted IS NULL AND
		--fp.LocationPathENU LIKE 'TNB-T%'  AND
		fp.LocationPathENU LIKE 'IPS Internal Demo/Distributie Energie Electrica Romania (DEER)%'  AND
		hi.AlertClassIndex IS NOT NULL
	GROUP BY 
		station.FolderID
END
GO
/****** Object:  StoredProcedure [web].[GetSystemHealthMonitor]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [web].[GetSystemHealthMonitor]
AS
BEGIN
	SET NOCOUNT ON;

    
	SELECT TOP 500
		h.HealthIndexId,
		--h.ImportanceClassIndex,
		a.[Name] AS [AssetName],
		a.[FolderId],
		f.LocationPathENU AS [Location],
		a.InternalRefNumber AS [InternalRefNumber],
		ISNULL(d.serial, '') AS [SerialNumber],
		t.[Manufacturer],
		g.DescriptionENU AS [AssetGroup],
		t.NameENU AS [AssetTypeName],
		h.AlertClassIndex AS [HealthStatus]
	FROM
		CmHealthIndex h INNER JOIN
		MntAsset a ON h.HealthIndexId = a.AssetId INNER JOIN
		MntAssetType t ON a.AssetTypeId = t.AssetTypeId INNER JOIN
		MntGroupType g ON t.MntGroupTypeId = g.MntGroupTypeId INNER JOIN
		MntFolderPath f ON a.FolderId = f.FolderID LEFT JOIN
		MntDevice d ON a.assetId = d.assetId 
	WHERE
		a.Deleted IS NULL AND
		f.Deleted IS NULL AND
		h.AlertClassIndex > 7 AND 
		f.LocationPathENU LIKE 'IPS Internal Demo/Distributie Energie Electrica Romania (DEER)%'  --- only for DEER DEMO
	ORDER BY
		 h.AlertClassIndex DESC,
		 h.ImportanceClassIndex


END
GO
/****** Object:  StoredProcedure [web].[GetSystemHealthMonitorWater]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [web].[GetSystemHealthMonitorWater]
AS
BEGIN
	SET NOCOUNT ON;

    
	SELECT TOP 500
		h.HealthIndexId,
		--h.ImportanceClassIndex,
		a.[Name] AS [AssetName],
		a.[FolderId],
		f.LocationPathENU AS [Location],
		a.InternalRefNumber AS [InternalRefNumber],
		ISNULL(d.serial, '') AS [SerialNumber],
		t.[Manufacturer],
		g.DescriptionENU AS [AssetGroup],
		t.NameENU AS [AssetTypeName],
		h.AlertClassIndex AS [HealthStatus]
	FROM
		CmHealthIndex h INNER JOIN
		MntAsset a ON h.HealthIndexId = a.AssetId INNER JOIN
		MntAssetType t ON a.AssetTypeId = t.AssetTypeId INNER JOIN
		MntGroupType g ON t.MntGroupTypeId = g.MntGroupTypeId INNER JOIN
		MntFolderPath f ON a.FolderId = f.FolderID LEFT JOIN
		MntDevice d ON a.assetId = d.assetId 
	WHERE
		a.Deleted IS NULL AND
		f.Deleted IS NULL AND
		h.AlertClassIndex > 7 AND 
		f.LocationPathENU LIKE 'IPS Internal Demo/Distributie Energie Electrica Romania (DEER)%'  --- only for DEER DEMO
	ORDER BY
		 h.AlertClassIndex DESC,
		 h.ImportanceClassIndex


END
GO
/****** Object:  StoredProcedure [web].[LocationVisibilityInsert]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [web].[LocationVisibilityInsert]( @UserGroupID UNIQUEIDENTIFIER)
AS

DECLARE @TypeID UNIQUEIDENTIFIER ,@Br INT ,@Uk INT,@ObjectID UNIQUEIDENTIFIER,@Path NVARCHAR(MAX),@FolderID UNIQUEIDENTIFIER, @VisibilityFlag INT

CREATE TABLE #Tmp (Rn INT IDENTITY(1,1),ObjectID UNIQUEIDENTIFIER,GroupID UNIQUEIDENTIFIER,TypeID UNIQUEIDENTIFIER,ObjectInvisible INT)
CREATE TABLE #Locations (Rn INT IDENTITY(1,1),FolderPath NVARCHAR(MAX))
CREATE TABLE #PreFinall (ObjectID UNIQUEIDENTIFIER,Number INT,Step INT)
CREATE TABLE #Inv (Rn INT IDENTITY(1,1),ObjectID UNIQUEIDENTIFIER)
CREATE TABLE #Finall (ObjectID UNIQUEIDENTIFIER)

SET @TypeID = 'E15FF72B-51BB-43A4-B1E5-8D6FD71E7D3F'

INSERT INTO #Tmp
SELECT 
  	ObjectID, 
	GroupID, 
	TypeID,
	ObjectInvisible
FROM 
   UsrInvisibleObjects   
   WHERE GroupID=@UserGroupID AND TypeID=@TypeID

SET @Uk=@@ROWCOUNT

IF @Uk = 0
BEGIN
	DELETE FROM [web].[LocationVisibilityWorking] 
	WHERE [UserGroupId]=@UserGroupID

	INSERT INTO [web].[LocationVisibilityWorking]
		(
		Id,
		LocationId,
		UserGroupId,
		HasVisibilitySet
		)
	SELECT 
		NEWID(),
		FolderID,
		@UserGroupID,
		1
	FROM dbo.MntFolder 
	WHERE Deleted IS NULL
	RETURN
END
SELECT 
	@VisibilityFlag = COUNT(*) 
FROM #Tmp 
WHERE ObjectInvisible=0



IF @VisibilityFlag <>0
BEGIN
	SET @Br=0
	WHILE @Br<@Uk
	BEGIN
		SET @Br=@Br+1
		SELECT @FolderID = ObjectID FROM #Tmp WHERE RN=@BR
		INSERT INTO #Locations
		SELECT FolderPath FROM dbo.MntFolderPath WHERE 
		FolderID = @FolderID 
	END

	SET @br=0
	SELECT @Uk=MAX(RN) FROM #Locations
	WHILE @Br<@Uk
	BEGIN
		SET @Br=@Br+1
		SET @Path = ''
		SELECT @Path=FolderPath FROM #Locations WHERE RN=@Br
		INSERT INTO #PreFinall (Step,Number,ObjectID)
		SELECT @Br,[Number],LTRIM(RTRIM(SUBSTRING(@Path, [Number],
						CHARINDEX('/', @Path + '/', [Number]) - [Number])))
					FROM (SELECT Number = ROW_NUMBER() OVER (ORDER BY name)
					  FROM sys.all_objects) AS x
					  WHERE Number <= LEN(@Path)
					  AND SUBSTRING('/' + @Path, [Number], LEN('/')) = '/'
	

	END
	
	INSERT INTO #Finall 
	SELECT 
		DISTINCT  FolderID 
	FROM dbo.MntFolderPath fp CROSS APPLY 
		(SELECT ObjectID FROM #PreFinall a CROSS APPLY
		(SELECT MAX(Number) AS Number FROM #PreFinall WHERE Step = a.Step) b
			WHERE a.Number=b.Number)  t 
	WHERE fp.FolderPath LIKE N'%'+CAST(t.ObjectID AS NVARCHAR(36))+'%' COLLATE Latin1_General_BIN
	UNION
	SELECT 
		DISTINCT ObjectID 
	FROM #PreFinall p CROSS APPLY 
		(SELECT Step,COUNT(*) AS Nr FROM  #PreFinall GROUP BY Step HAVING COUNT (*) >1) t
	WHERE p.Step=t.Step AND Number=1 
	UNION 
	SELECT 
		DISTINCT  FolderID 
	FROM dbo.MntFolderPath fp CROSS APPLY 
	(SELECT 
		DISTINCT ObjectID 
	FROM #PreFinall p CROSS APPLY 
		(SELECT Step,COUNT(*) AS Nr FROM  #PreFinall GROUP BY Step HAVING COUNT (*) =1) t
	WHERE p.Step=t.Step AND Number=1 ) r
	WHERE fp.FolderPath LIKE N'%'+CAST(r.ObjectID AS NVARCHAR(36))+'%'COLLATE Latin1_General_BIN
	UNION 
	SELECT 
		DISTINCT  FolderID 
	FROM dbo.MntFolderPath fp
	WHERE fp.FolderID IN 
	(SELECT ObjectID FROM #PreFinall WHERE ObjectID NOT IN (SELECT ObjectID FROM #Finall))


END
ELSE 
INSERT INTO #Finall
SELECT FolderID 
FROM dbo.MntFolder	WHERE Deleted IS NULL
	
INSERT INTO #Inv
SELECT 
	ObjectID
FROM #Tmp
WHERE ObjectInvisible <>0

SET @Uk=@@ROWCOUNT
SET @Br=0

WHILE @Br<@Uk
BEGIN
	SET @Br=@Br+1
	SET @ObjectID=NULL

	SELECT  
		@ObjectID =ObjectID 
	FROM #Inv 
	WHERE Rn=@Br

	DELETE FROM #Finall 
	WHERE ObjectID IN (SELECT 
							FolderID 
						FROM dbo.MntFolderPath 
						WHERE FolderPath LIKE N'%'+CAST(@ObjectID AS NVARCHAR(250))+'%' COLLATE Latin1_General_BIN)
END


DELETE FROM [web].[LocationVisibilityWorking] 
WHERE [UserGroupId]=@UserGroupID

INSERT INTO [web].[LocationVisibilityWorking]
	(
	Id,
	LocationId,
	UserGroupId,
	HasVisibilitySet
	)

SELECT 
	NEWID(),
	ObjectID,
	@UserGroupID,
	1
FROM #Finall 



DROP TABLE #Tmp
DROP TABLE #Locations
DROP TABLE #PreFinall
DROP TABLE #Finall
DROP TABLE #Inv



GO
/****** Object:  StoredProcedure [web].[OHLAddPole]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [web].[OHLAddPole]

(
    @AssetId uniqueidentifier, 
	@Latitude float,
	@Longitude float,
	@AddToOther bit,
	@AddCommunication bit
	--@Result int output
)
AS
BEGIN

BEGIN TRY
	BEGIN TRAN

		IF OBJECT_ID('tempdb..#SpanUpdated') IS NOT NULL
		DROP TABLE #SpanUpdated

		--SELECT AssetId, ObjectFromId, ObjectToId
		----INTO #SpanUpdated
		--FROM 
		--	AmObLineSpan
		--WHERE
		--	AssetId = @AssetId

		print '1'
		SELECT 
			ls.AssetId,
			ls.ObjectFromID,
			ls.ObjectToId,
			CASE 
				WHEN p1.Gps_latitude > p2.Gps_latitude THEN (p1.Gps_latitude - p2.Gps_latitude) / 2 + p2.Gps_latitude
				ELSE  (p2.Gps_latitude - p1.Gps_latitude) / 2 + p1.Gps_latitude
			END 'MiddleLatitude',
			CASE 
				WHEN p1.Gps_Longitude > p2.Gps_Longitude THEN (p1.Gps_Longitude - p2.Gps_Longitude) / 2 + p2.Gps_Longitude
				ELSE  (p2.Gps_Longitude - p1.Gps_Longitude) / 2 + p1.Gps_Longitude
			END 'MiddleLongitude',
			vl.DisplayENU
		INTO #SpanUpdated
		FROM 
			AmObLineSpan AS ls
			JOIN MntAsset AS p1 ON p1.AssetId = ls.ObjectFromID
			JOIN MntAsset AS p2 ON p2.AssetId = ls.ObjectToID
			LEFT JOIN MntDevice AS d ON d.AssetId = ls.AssetId AND d.Deleted IS NULL
			LEFT JOIN MntRefItem AS vl ON vl.RefItemId = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		WHERE
			ls.Deleted IS NULL
			AND p1.Deleted IS NULL
			AND p2.Deleted IS NULL
			AND ls.AssetId = @AssetId

		print '2'
		IF(@Latitude IS NULL OR @Latitude = 0)
		BEGIN
			SET @Latitude = (SELECT MiddleLatitude FROM #SpanUpdated)
		END

		IF(@Longitude IS NULL OR @Longitude = 0)
		BEGIN
			SET @Longitude = (SELECT MiddleLongitude FROM #SpanUpdated)
		END


		print '2'
		IF OBJECT_ID('tempdb..#FolderBay') IS NOT NULL
		DROP TABLE #FolderBay

		SELECT 
			NewId() AS 'FolderId',
			f.FolderId AS 'FolderIdOld',
			f.ParentFolderId,
			f.LocationTypeId,
			f.NameENU + '(1)' AS 'NameENU',
			f.DescriptionENU,
			f.FeederId,
			fp.LocationPathENU,
			fp.FolderPath
		INTO #FolderBay
		FROM 
			MntAsset AS a
			JOIN AmObLineSpan AS ls ON ls.AssetId = a.AssetId
			JOIN MntFolder AS f ON f.FolderId = a.FolderId
			JOIN #SpanUpdated AS su ON su.AssetId = a.AssetId
			JOIN MntFolderPath AS fp ON f.FolderID = fp.FolderId
		WHERE
			a.Deleted IS NULL
			AND ls.Deleted IS NULL
			AND f.Deleted IS NULL
			AND fp.Deleted IS NULL


		print '3'
		INSERT INTO MntFolder (FolderId, ParentFolderId, LocationTypeId, NameENU, DescriptionENU, FeederId, CreationOrigin, CreationDate, CreatedByLogin, CreatedOnMachine)
		SELECT 
			FolderId,
			ParentFolderId,
			LocationTypeId,
			NameENU,
			DescriptionENU,
			FeederId,
			1,
			GetDate(),
			'sinbog00',
			'IpsMaps'
		FROM 
			#FolderBay 


		print '4'
		--select * from #FolderBay
		INSERT INTO MntFolderPath (FolderId, FolderPath, LocationPathENU)
		SELECT 
			FolderId, 
			folderPath + cast(folderId as nvarchar(36)) + '/', 
			locationPathEnu + NameEnu + '/'
		FROM 
			#FolderBay





		--exec dbo.AdmRecalculateLocation '20794403-9012-4CB5-A2CC-40D71ED46AAC', 3, 1
		print '5'
		IF OBJECT_ID('tempdb..#Pole') IS NOT NULL
		DROP TABLE #Pole

		----Insert new pole
		SELECT 
			NewId() AS 'AssetId',
			(SELECT ParentFolderID FROM #FolderBay) AS 'FolderId',
			p1.Name,
			p1.ParentAssetId,
			p1.AssetTypeId
		INTO #Pole
		FROM 
			AmObLineSpan AS ls
			JOIN MntAsset AS p1 on p1.AssetId = ls.ObjectFromID
			JOIN #SpanUpdated AS su ON su.AssetId = ls.AssetID
		WHERE
			ls.Deleted IS NULL
			AND p1.Deleted IS NULL



		PRINT @Latitude;
		print @Longitude;
		----Insert Pole's MntAsset
		INSERT INTO MntAsset (AssetId, FolderId, Name, AssetTypeId, ParentAssetId, GPS_Latitude, GPS_Longitude, CreationOrigin, CreationDate, CreatedByLogin, CreatedOnMachine)
		SELECT 
			AssetId,
			FolderId,
			Name + '(1)',
			AssetTypeId,
			ParentAssetId,
			@Latitude,
			@Longitude,
			1,
			GetDate(),
			'sinbog00',
			'IpsMaps'
		FROM 
			#Pole


		----Insert Pole's MntDevice
		INSERT INTO MntDevice (AssetId)
		SELECT AssetId FROM #Pole


		----Insert Pole's specific data (transfer from Asset Type) - TO DO
		IF OBJECT_ID('tempdb..#Spans') IS NOT NULL
		DROP TABLE #Spans

		----Insert new Span
		SELECT cat.nameENU, cgt.GroupType,
			NewId() AS 'AssetId',
			ca.AssetId AS 'AssetIdOld',
			ca.ParentAssetId AS 'ParentAssetIdOld',
			ca.Name,
			ca.AssetTypeId,
			ca.InternalRefNumber,
			ca.OwnerID,
			NewID() AS 'LineSectionId',
			ls.LineSectionID AS 'LineSectionIdOld',
			ls.ObjectFromID,
			ls.ObjectToID,
			vl.displayENU
		INTO #Spans
		FROM 
			MntAsset AS a
			JOIN MntAsset AS ca ON ca.FolderId = a.FolderId
			JOIN MntAssetType AS cat ON cat.AssetTypeID = ca.AssetTypeId
			JOIN MntGroupType cgt on cgt.MntGroupTypeID = cat.MntGroupTypeID
			JOIN AmObLineSpan AS ls ON ls.AssetID = ca.AssetId
			JOIN #SpanUpdated AS su ON su.AssetId = a.AssetId
			JOIN MntDevice AS d ON d.AssetId = ca.AssetId
			LEFT JOIN MntRefItem AS vl ON vl.RefItemId = d.DeviceVoltageLevel AND vl.Deleted IS NULL
		WHERE
			a.Deleted IS NULL
			AND ls.Deleted IS NULL
			AND cat.Deleted IS NULL
			AND (
				cat.NameENU = 'Bay' 
				OR su.AssetId = ca.AssetId
				OR (vl.DisplayENU IS NULL AND @AddCommunication = 1)
				OR (vl.DisplayENU IS NOT NULL AND ca.AssetId <> su.AssetId AND @AddToOther = 1)
			)
			--AND a.AssetId = 'b5128e64-3d00-4dc6-8925-46e8b3e14b20'
			

		----Insert Span's MntAsset
		INSERT INTO MntAsset (AssetId, FolderId, ParentAssetId, Name, AssetTypeId, InternalRefNumber, OwnerId, CreationOrigin, CreationDate, CreatedByLogin, CreatedOnMachine)
		SELECT 
			AssetId,
			(SELECT TOP 1 FolderID FROM #FolderBay),
			ParentAssetIdOld,
			Name + '(1)',
			AssetTypeId,
			InternalRefNumber + '(1)',
			OwnerId,
			1,
			GetDate(),
			'sinbog00',
			'IpsMaps'
		FROM 
			#Spans


		----Set Span's propert parent asset 
		--select sa.name, a.name, pa.name
		UPDATE sa SET ParentAssetId = pa.AssetId
		from 
			#spans AS s
			JOIN #spans AS s2 ON s.AssetIdOld = s2.ParentAssetIdOld
			JOIN MntAsset AS sa ON sa.AssetId = s2.assetId
			JOIN MntAsset AS a on a.AssetId = s2.ParentAssetIdOld
			JOIN MntAsset AS pa ON pa.Name = a.Name + '(1)' 
		where
			a.Deleted IS NULL
			AND pa.Deleted IS NULL
			AND pa.AssetId <> a.AssetId
			AND sa.FolderId = pa.FolderId



		----Insert Span's Device
		INSERT INTO MntDevice (AssetID, DeviceVoltageLevel, Serial, StatusId, DateCreated, CreatedLogin, CreatedMachine)
		SELECT 
			s.AssetId,
			od.DeviceVoltageLevel,
			od.Serial,
			od.StatusID,
			GetDate(),
			'sinbog00',
			'IpsMaps'
		FROM 
			#Spans AS s
			JOIN MntDevice AS od ON od.AssetID = s.AssetIdOld
		WHERE
			od.Deleted IS NULL


		----Insert Span's Span tab
		INSERT INTO AmObLineSpan (AssetId, ObjectFromId, ObjectFromTable, ObjectToId, ObjectToTable)
		select
			s.AssetId,
			(select AssetID From #Pole),
			ls.ObjectFromTable,
			ls.ObjectToID,
			ls.ObjectToTable
		FROM 
			#Spans AS s
			JOIN AmObLineSpan AS ls ON ls.AssetID = s.AssetIdOld
		WHERE
			ls.Deleted IS NULL


		----UPDATE Span's data from Asset Type TO DO



		----Update previous Spans 'To' Asset
		--select *
		UPDATE ls SET ObjectToID = (SELECT AssetID from #Pole)
		FROM 
			#Spans AS s
			JOIN AmObLineSpan AS ls ON ls.AssetID = s.AssetIdOld
			JOIN #SpanUpdated AS su ON s.ObjectToID = su.ObjectToID
		WHERE
			ls.Deleted IS NULL
			AND ls.ObjectToID = s.ObjectToID



		IF OBJECT_ID('tempdb..#AmLineLinks') IS NOT NULL
		DROP TABLE #AmLineLinks


		SELECT DISTINCT ll.AssetId
		INTO #AmLineLinks
		FROM 
			#Spans AS s
			JOIN AmLineLinks AS ll ON ll.LinkObjectID = s.AssetIdOld
		WHERE
			ll.Deleted IS NULL


		INSERT INTO AmLineLinks (AssetId, LinkObjectId , LinkType, NmbElements, ItemIndex)
		SELECT ll.AssetID, s.AssetId, ll.LinkType, ll.NmbElements, ll.ItemIndex + 1
		FROM 
			#Spans AS s
			JOIN AmLineLinks AS ll ON ll.LinkObjectID = s.AssetIdOld
		WHERE
			ll.Deleted IS NULL



		INSERT INTO AmLineLinks (AssetId, LinkObjectId , LinkType, NmbElements, ItemIndex)
		SELECT DISTINCT ll.AssetID, (SELECT AssetId from #Pole), ll.LinkType, ll.NmbElements, ll.ItemIndex + 1 --3
		FROM 
			#Spans AS s
			JOIN AmObLineSpan AS ls ON ls.AssetId = s.AssetIdOld
			JOIN AmLineLinks AS ll ON ll.LinkObjectID = ls.ObjectFromID
		WHERE
			ls.Deleted IS NULL
			AND ll.Deleted IS NULL



		IF OBJECT_ID('tempdb..#PolesNewItemIndex') IS NOT NULL
		DROP TABLE #PolesNewItemIndex

		SELECT ll.AssetId, ll.linkType, ll.ItemIndex, a.name,
			ll.AmLineLinksID,
			ROW_NUMBER() OVER(PARTITION BY ll.AssetId, ll.linkType ORDER BY ll.ItemIndex, a.Name /*DESC*/) AS 'NewItemIndex'
		INTO #PolesNewItemIndex
		FROM 
			AmLineLinks AS ll 
			JOIN MntAsset AS a ON a.AssetId = ll.LinkObjectID 
		WHERE
			ll.Deleted IS NULL
			AND a.Deleted IS NULL
			AND ll.AssetID IN (SELECT * FROM #AmLineLinks)


		--SELECT *
		UPDATE ll SET ItemIndex = pnii.NewItemIndex
		FROM
			#PolesNewItemIndex AS pnii
			JOIN AmLineLinks AS ll ON ll.AmLineLinksID = pnii.AmLineLinksID
		WHERE
			pnii.NewItemIndex <> ll.ItemIndex
		--order by ll.AssetID, ll.ItemIndex asc
	COMMIT;
	--EXEC [dbo].[AdmRecalculateLocations] 3, 1
	--SET @Result = 1
END TRY
	BEGIN CATCH
		ROLLBACK
		PRINT  CONCAT
			(
				'ErrorNumber = ', ERROR_NUMBER(),', ',
				'ErrorSeverity = ', ERROR_SEVERITY(),', ',
				'ErrorState = ', ERROR_STATE(),', ',
				'ErrorProcedure = ', ERROR_PROCEDURE(),', ',
				'ErrorLine = ', ERROR_LINE(), ', ',
				'ErrorMessage =', ERROR_MESSAGE()
			)
	--SET @Result = -1
	END CATCH
END
GO
/****** Object:  StoredProcedure [web].[OHLDeletePole]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [web].[OHLDeletePole]
(
    @AssetId uniqueidentifier--,
	--@Result int OUTPUT
)
AS
BEGIN

BEGIN TRY
	BEGIN TRAN

		IF OBJECT_ID('tempdb..#DeletedPole') IS NOT NULL
		DROP TABLE #DeletedPole


		SELECT @AssetId AS AssetId 
		INTO #DeletedPole

		IF OBJECT_ID('tempdb..#DeletedSpans') IS NOT NULL
		DROP TABLE #DeletedSpans


		-----1. Update Spans
		SELECT a.AssetId, ls.LineSectionID, ls.ObjectToID
		INTO #DeletedSpans
		FROM 
			MntAsset AS a
			JOIN AmObLineSpan AS ls ON ls.AssetID = a.AssetId
			JOIN #DeletedPole AS dp ON dp.AssetId = ls.ObjectFromID 
		WHERE
			a.Deleted IS NULL
			AND ls.Deleted IS NULL


		----1.1 Set 'To' Pole for updated Spans
		--SELECT distinct us.ObjectToID, ds.ObjectToID
		UPDATE us SET ObjectToID = ds.ObjectToId
		FROM 
			MntAsset AS a
			JOIN AmObLineSpan AS us ON us.AssetID = a.AssetId
			JOIN AmObLineSpan AS ds ON ds.ObjectFromID = us.ObjectToID
			JOIN #DeletedPole AS dp ON dp.AssetId = us.ObjectToID 
		WHERE
			us.Deleted IS NULL
			AND ds.Deleted IS NULL



		----1.2. Delete Spans (MntAsset)
		--SELECT a.*
		UPDATE a SET Deleted = GetDate(), IpsUserNameUpdated = 'IpsMaps'
		FROM 
			#DeletedSpans AS ds
			JOIN MntAsset AS a ON a.AssetId = ds.AssetId
		WHERE
			a.Deleted IS NULL


		----1.3. Delete Spans (AmObLinSpan)
		--SELECT ls.*
		UPDATE ls SET Deleted = GetDate()
		FROM 
			#DeletedSpans AS ds
			JOIN AmObLineSpan AS ls ON ls.AssetID = ds.AssetId
		WHERE
			ls.Deleted IS NULL


		----1.4. Delete Spans (MntDevice)
		--SELECT d.*
		UPDATE d SET Deleted = GetDate(), UpdatedIpsUserName = 'IpsMaps'
		FROM 
			#DeletedSpans AS ds
			JOIN MntDevice AS d ON d.AssetID = ds.AssetId
		WHERE
			d.Deleted IS NULL


		----1.5. Delete Spans (MntPropValue)
		--SELECT pv.*
		UPDATE pv SET Deleted = GetDate()
		FROM 
			#DeletedSpans AS ds
			JOIN MntPropValue AS pv ON pv.ObjectID = ds.AssetId
		WHERE
			pv.Deleted IS NULL


		----1.6. Delete Spans (Container folder)
		--SELECT f.*
		UPDATE f SET Deleted = GetDate()
		FROM 
			#DeletedSpans AS ds
			JOIN MntAsset AS da on da.AssetId = ds.AssetId
			JOIN MntFolder AS f ON f.FolderID = da.FolderId
		WHERE
			f.Deleted IS NULL


		----1.7. Delete Spans (AmLineLinks in OHL / Feeders)
		--SELECT ll.*
		UPDATE ll SET Deleted = GetDate()
		FROM 
			#DeletedSpans AS ds
			JOIN AmLineLinks AS ll ON ll.LinkObjectID = ds.AssetId
		WHERE
			ll.Deleted IS NULL



		----2. Delete Pole
		--SELECT *
		UPDATE a SET Deleted = GetDate()
		FROM 
			MntAsset AS a
			JOIN #DeletedPole AS dp ON dp.AssetId = a.AssetId
		WHERE
			a.Deleted IS NULL


		--SELECT *
		UPDATE p SET Deleted = GetDate()
		FROM 
			AmObPole AS p
			JOIN #DeletedPole AS dp ON dp.AssetId = p.AssetId
		WHERE
			p.Deleted IS NULL 


		--SELECT *
		UPDATE d SET Deleted = GetDate()
		FROM 
			MntDevice AS d
			JOIN #DeletedPole AS dp ON dp.AssetId = d.AssetId
		WHERE
			d.Deleted IS NULL


	
		--SELECT *
		UPDATE pv SET Deleted = GetDate()
		FROM 
			MntPropValue AS pv
			JOIN #DeletedPole AS dp ON dp.AssetId = pv.ObjectID
		WHERE
			pv.Deleted IS NULL


----------------------------------------

		IF OBJECT_ID('tempdb..#UpdatedAmLineLinks') IS NOT NULL
		DROP TABLE #UpdatedAmLineLinks


		SELECT ll.AssetID
		INTO #UpdatedAmLineLinks
		FROM 
			#DeletedSpans AS ds
			JOIN AmLineLinks AS ll ON ll.LinkObjectID = ds.AssetId



		--SELECT *
		UPDATE ll SET Deleted = GetDate()
		FROM 
			AmLineLinks AS ll
			JOIN #DeletedPole AS dp ON dp.AssetId = ll.LinkObjectID



		IF OBJECT_ID('tempdb..#PolesNewItemIndex') IS NOT NULL
		DROP TABLE #PolesNewItemIndex

		SELECT 
			ll.AmLineLinksID,
			ROW_NUMBER() OVER(PARTITION BY ll.AssetId, ll.LinkType ORDER BY ll.ItemIndex, a.Name DESC) AS 'NewItemIndex'
		INTO #PolesNewItemIndex
		FROM 
			AmLineLinks AS ll 
			JOIN MntAsset AS a ON a.AssetId = ll.LinkObjectID 
		WHERE
			ll.Deleted IS NULL
			AND a.Deleted IS NULL
			--AND ll.LinkType = 1
			AND ll.AssetID IN (SELECT * FROM #UpdatedAmLineLinks)


		--SELECT *
		UPDATE ll SET ItemIndex = pnii.NewItemIndex
		FROM
			#PolesNewItemIndex AS pnii
			JOIN AmLineLinks AS ll ON ll.AmLineLinksID = pnii.AmLineLinksID
		WHERE
			pnii.NewItemIndex <> ll.ItemIndex

	COMMIT;
		--SET @Result = 1
END TRY
	BEGIN CATCH
		ROLLBACK
		PRINT  CONCAT
			(
				'ErrorNumber = ', ERROR_NUMBER(),', ',
				'ErrorSeverity = ', ERROR_SEVERITY(),', ',
				'ErrorState = ', ERROR_STATE(),', ',
				'ErrorProcedure = ', ERROR_PROCEDURE(),', ',
				'ErrorLine = ', ERROR_LINE(), ', ',
				'ErrorMessage =', ERROR_MESSAGE()
			)
		--SET @Result = - 1
	END CATCH
END
GO
/****** Object:  StoredProcedure [web].[WorkCenterLocationVisibilityInsert]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [web].[WorkCenterLocationVisibilityInsert] (@UserID UNIQUEIDENTIFIER)

AS
DECLARE @WorkCenter NVARCHAR(150),@Br INT ,@Uk INT,@ObjectID UNIQUEIDENTIFIER,@Path NVARCHAR(MAX)

DELETE FROM web.WorkCenterLocationVisibilityWorking  WHERE UserId=@UserID

DECLARE @Group TABLE (GroupID UNIQUEIDENTIFIER)

IF OBJECT_ID ('tempdb..#Tmp') IS NOT NULL
DROP TABLE #Tmp

IF OBJECT_ID ('tempdb..#Finall') IS NOT NULL
DROP TABLE #Final

CREATE TABLE #Tmp (Rn INT IDENTITY(1,1),FolderPath NVARCHAR(MAX),FolderID UNIQUEIDENTIFIER)
CREATE TABLE #Finall (ObjectID UNIQUEIDENTIFIER)

SELECT 
	@WorkCenter=DisplayENU 
FROM dbo.UsrUsers u INNER JOIN 
	dbo.MntRefItem r ON u.WorkCenterID=r.RefItemID
WHERE UserID=@UserID

INSERT INTO @Group (GroupID)
SELECT 
	GroupID 
FROM 
	dbo.UsrUsersGroups
WHERE UserID = @UserID



INSERT INTO #Tmp (FolderPath,FolderID)
SELECT 
	fp.FolderPath,
	fp.FolderID 
FROM MntFolderPath fp INNER JOIN 
	MntFolder f ON fp.FolderID=f.FolderId AND f.Deleted IS NULL
	WHERE f.FolderID IN 
		(SELECT
			ObjectID
		FROM dbo.MntPropValue 
		WHERE PropValue=@WorkCenter
		AND Deleted IS NULL )
UNION
SELECT 
	fp.FolderPath,
	fp.FolderID 
FROM MntFolderPath fp INNER JOIN 
	MntFolder f ON fp.FolderID=f.FolderId AND f.Deleted IS NULL
	WHERE f.FolderID IN 
	(SELECT
			ObjectID
		FROM dbo.MntPropValue 
		WHERE PropValue IN(
				SELECT 
					DisplayENU
				FROM 
				web.WorkCenterVisibilityWorking wv INNER JOIN
				dbo.MntRefItem r ON wv.WorkCenterID=r.RefItemID
				WHERE wv.UserGroupID IN 
					(SELECT GroupID FROM @Group)
				)
		AND Deleted IS NULL )

SET @Br=0
SELECT 
	@Uk=MAX(Rn) 
FROM #Tmp

WHILE @Br<@Uk
BEGIN
	SET @Br=@Br+1

	SELECT 
		@Path=FolderPath,
		@ObjectID=FolderID
	FROM #Tmp 
	WHERE Rn=@Br

	INSERT INTO #Finall
	SELECT LTRIM(RTRIM(SUBSTRING(@Path, [Number],
						CHARINDEX('/', @Path + '/', [Number]) - [Number])))
					FROM (SELECT Number = ROW_NUMBER() OVER (ORDER BY name)
					  FROM sys.all_objects) AS x
					  WHERE Number <= LEN(@Path)
					  AND SUBSTRING('/' + @Path, [Number], LEN('/')) = '/'
	
	--INSERT INTO #Finall
	--SELECT DISTINCT
	--	FolderID 
	--FROM dbo.MntFolderPath
	--WHERE FolderPath LIKE '%'+CAST(@ObjectID AS NVARCHAR(36))+'%'

END

INSERT INTO #Finall
	--SELECT DISTINCT
	--	fp.FolderID 
	--FROM dbo.MntFolderPath fp INNER JOIN 
	--#Tmp t ON fp.FolderPath LIKE '%'+CAST(t.FolderID AS NVARCHAR(36))+'%'
	SELECT DISTINCT
		fp.FolderID 
	FROM dbo.MntFolderPath fp  INNER JOIN 
	#Tmp t ON fp.FolderPath LIKE N'%'+CAST(t.FolderID AS NVARCHAR(36))+'%'COLLATE Latin1_General_BIN

INSERT INTO web.WorkCenterLocationVisibilityWorking 
	(Id,
	FolderId,
	UserId	
	)

SELECT 
	NEWID(),
	f.ObjectID,
	@UserID
FROM 
  (SELECT 
	DISTINCT ObjectID 
	FROM #Finall
	WHERE ObjectID IN 
		(SELECT 
			DISTINCT LocationId
		FROM web.LocationVisibilityWorking 
		WHERE UserGroupId IN (SELECT GroupID FROM  @Group) )
	) f

DROP TABLE #Tmp
DROP TABLE #Finall
GO
/****** Object:  StoredProcedure [web].[WorkCenterVisibilityInsert]    Script Date: 11/6/2025 10:04:22 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [web].[WorkCenterVisibilityInsert]( @UserGroupID UNIQUEIDENTIFIER)
AS

DECLARE @TypeID UNIQUEIDENTIFIER

SET @TypeId='CEEE04E9-E0C0-E311-89D8-00155D014B0C'

	DELETE 
	FROM web.WorkCenterVisibilityWorking 
	WHERE UserGroupID = @UserGroupID

	INSERT INTO web.WorkCenterVisibilityWorking 
				(Id,
				WorkCenterID,
				UserGroupID													
				)
	SELECT
		NEWID(),
		ObjectID,
		GroupID
	FROM UsrInvisibleObjects   
	WHERE GroupID=@UserGroupID AND TypeID=@TypeID 
GO
