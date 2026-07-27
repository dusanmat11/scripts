-- IpsEnergy193

-- Create schema if not EXISTS
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'web'
)
BEGIN
    EXEC('CREATE SCHEMA web AUTHORIZATION dbo');
END;
GO

/****** Object:  Table [web].[_LogGPS]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[_LogGPS]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[_LogGPS](
	[Id] [uniqueidentifier] NOT NULL,
	[UserId] [uniqueidentifier] NOT NULL,
	[ObjectId] [uniqueidentifier] NOT NULL,
	[ObjectType] [int] NULL,
	[ActionType] [int] NULL,
	[Value] [nvarchar](250) NULL,
	[Longitude] [float] NULL,
	[Latitude] [float] NULL,
	[GPSDisabled] [bit] NULL,
	[DateCreated] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
 CONSTRAINT [PK__LogGPS] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[AG_Terms]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[AG_Terms]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[AG_Terms](
	[Term] [nvarchar](250) NOT NULL,
	[AG] [nvarchar](50) NOT NULL,
	[Hits] [int] NULL,
	[Fails] [int] NULL,
 CONSTRAINT [PK_AG_Terms] PRIMARY KEY CLUSTERED 
(
	[Term] ASC,
	[AG] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[AipNeed]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[AipNeed]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[AipNeed](
	[NeedID] [uniqueidentifier] NOT NULL,
	[AssetID] [uniqueidentifier] NULL,
	[FolderID] [uniqueidentifier] NULL,
	[PolicyID] [uniqueidentifier] NOT NULL,
	[NeedType] [nvarchar](150) NOT NULL,
	[NeedDescription] [nvarchar](250) NOT NULL,
	[Requestor] [nvarchar](250) NULL,
	[EnabledFor] [nvarchar](250) NULL,
	[Status] [nvarchar](50) NULL,
	[PolicyStartDate] [datetime] NULL,
	[PolicyEndDate] [datetime] NULL,
	[ProjectID] [nvarchar](50) NULL,
	[ACR] [nvarchar](50) NULL,
	[ExecutionDate] [datetime] NULL,
	[CommentExternal] [nvarchar](2500) NULL,
	[CommentTechnical] [nvarchar](2500) NULL,
	[DateCreated] [datetime] NOT NULL,
	[UserCreated] [nvarchar](50) NULL,
	[DateUpdated] [datetime] NULL,
	[UserUpdated] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
 CONSTRAINT [PK_AipNeed] PRIMARY KEY CLUSTERED 
(
	[NeedID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[AipPolicy]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[AipPolicy]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[AipPolicy](
	[PolicyID] [uniqueidentifier] NOT NULL,
	[PolicyName] [nvarchar](500) NOT NULL,
	[PolicyDescription] [nvarchar](2500) NULL,
	[PolicyShortName] [nvarchar](50) NULL,
	[ParentPolicyID] [uniqueidentifier] NULL,
	[PolicyType] [nvarchar](50) NULL,
	[PolicyGroup] [nvarchar](50) NULL,
	[DateStart] [datetime] NULL,
	[DateEnd] [datetime] NULL,
	[ActionLevel] [nvarchar](50) NULL,
	[Justification] [nvarchar](750) NULL,
	[PriorityYear] [smallint] NULL,
	[DateCreated] [datetime] NOT NULL,
	[UserCreated] [nvarchar](50) NULL,
	[DateUpdated] [datetime] NULL,
	[UserUpdated] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
	[PolicyOrder] [int] NOT NULL,
 CONSTRAINT [PK_AipPolicy] PRIMARY KEY CLUSTERED 
(
	[PolicyID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[AipPolicyAssetLink]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[AipPolicyAssetLink]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[AipPolicyAssetLink](
	[AipPolicyAssetLinkId] [uniqueidentifier] NOT NULL,
	[PolicyID] [uniqueidentifier] NOT NULL,
	[AssetID] [uniqueidentifier] NOT NULL,
	[DateCreated] [datetime] NOT NULL,
	[Deleted] [datetime] NULL,
 CONSTRAINT [PK_AipPolicyAssetLink] PRIMARY KEY CLUSTERED 
(
	[AipPolicyAssetLinkId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[AssetGroupVisibilityWorking]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[AssetGroupVisibilityWorking]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[AssetGroupVisibilityWorking](
	[ID] [uniqueidentifier] NOT NULL,
	[UserGroupID] [uniqueidentifier] NULL,
	[AssetGroupID] [uniqueidentifier] NULL,
 CONSTRAINT [PK_AssetGroupVisibilityWorking] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[AssetTypeMap]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[AssetTypeMap]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[AssetTypeMap](
	[AssetTypeID] [uniqueidentifier] NOT NULL,
	[AssetTypeIDsPath] [nvarchar](4000) NULL,
	[AssetTypePath] [nvarchar](450) NULL,
	[ATNodeIDsPath] [nvarchar](4000) NULL,
	[HasAssetTypeAttachment] [bit] NULL,
 CONSTRAINT [PK_web_AssetTypeMap] PRIMARY KEY CLUSTERED 
(
	[AssetTypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[AssetTypeMapWorking]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[AssetTypeMapWorking]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[AssetTypeMapWorking](
	[AssetTypeID] [uniqueidentifier] NOT NULL,
	[UserID] [uniqueidentifier] NOT NULL,
	[TreeViewID] [uniqueidentifier] NOT NULL,
	[Selected] [bit] NULL,
 CONSTRAINT [PK_web_AssetTypeMapWorking] PRIMARY KEY CLUSTERED 
(
	[AssetTypeID] ASC,
	[UserID] ASC,
	[TreeViewID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[AssetVisibilityWorking]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[AssetVisibilityWorking]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[AssetVisibilityWorking](
	[Id] [uniqueidentifier] NOT NULL,
	[UserGroupId] [uniqueidentifier] NOT NULL,
	[AssetGroupId] [uniqueidentifier] NOT NULL,
	[AssetTypeId] [uniqueidentifier] NOT NULL,
	[AssetId] [uniqueidentifier] NOT NULL,
	[HasVisibilitySet] [bit] NULL
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[ATNodeMap]    Script Date: 2025-09-25 9:36:48 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[ATNodeMap]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[ATNodeMap](
	[ATNodeID] [uniqueidentifier] NOT NULL,
	[ATNodePath] [nvarchar](4000) NULL,
	[ATNodeIDsPath] [nvarchar](4000) NULL,
	[HasATNodeAttachment] [bit] NULL,
 CONSTRAINT [PK_web_ATNodeMap] PRIMARY KEY CLUSTERED 
(
	[ATNodeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[ATNodeWorking]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[ATNodeWorking]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[ATNodeWorking](
	[ATNodeID] [uniqueidentifier] NOT NULL,
	[UserID] [uniqueidentifier] NOT NULL,
	[TreeViewID] [uniqueidentifier] NOT NULL,
	[DateCreated] [datetime] NOT NULL,
	[Selected] [bit] NULL
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[CacheTable]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[CacheTable]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[CacheTable](
	[Id] [nvarchar](449) NOT NULL,
	[Value] [varbinary](max) NOT NULL,
	[ExpiresAtTime] [datetimeoffset](7) NOT NULL,
	[SlidingExpirationInSeconds] [bigint] NULL,
	[AbsoluteExpiration] [datetimeoffset](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[CodebookEnumItemSurveyResponse]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[CodebookEnumItemSurveyResponse]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[CodebookEnumItemSurveyResponse](
	[CodebookEnumItemSurvayResponseId] [uniqueidentifier] NOT NULL,
	[EnumItemId] [uniqueidentifier] NULL,
	[SurveyResponseId] [uniqueidentifier] NULL,
 CONSTRAINT [PK_CodebookEnumItemSurveyResponse] PRIMARY KEY CLUSTERED 
(
	[CodebookEnumItemSurvayResponseId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[CodebookSetting]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[CodebookSetting]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[CodebookSetting](
	[CodebookId] [uniqueidentifier] NOT NULL,
	[DisplayName] [nvarchar](250) NULL,
	[SurveyId] [uniqueidentifier] NULL,
	[EnumListId] [uniqueidentifier] NULL,
	[Disabled] [bit] NULL,
 CONSTRAINT [PK_CodebookSetting] PRIMARY KEY CLUSTERED 
(
	[CodebookId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[CodeGeneratorClient]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[CodeGeneratorClient]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[CodeGeneratorClient](
	[ClientId] [uniqueidentifier] NOT NULL,
	[ClientName] [nvarchar](100) NULL,
 CONSTRAINT [PK_CodeGeneratorClient] PRIMARY KEY CLUSTERED 
(
	[ClientId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[CodeGeneratorItem]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[CodeGeneratorItem]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[CodeGeneratorItem](
	[CodeId] [uniqueidentifier] NOT NULL,
	[ClientId] [uniqueidentifier] NOT NULL,
	[CodeType] [int] NULL,
	[Value] [nvarchar](max) NULL,
	[Image] [image] NULL,
	[Used] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[UpdatedDate] [datetime] NULL,
	[Deleted] [datetime] NULL,
 CONSTRAINT [PK_CodeGeneratorItem] PRIMARY KEY CLUSTERED 
(
	[CodeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCAssetData]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCAssetData]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCAssetData](
	[RecordId] [uniqueidentifier] NOT NULL,
	[AssetId] [uniqueidentifier] NOT NULL,
	[AssetTypeId] [uniqueidentifier] NOT NULL,
	[LocationId] [uniqueidentifier] NOT NULL,
	[Manufacturer] [nvarchar](50) NOT NULL,
	[AssetType] [nvarchar](50) NOT NULL,
	[AssetName] [nvarchar](50) NOT NULL,
	[InternalRefNumber] [nvarchar](256) NULL,
	[Serial] [nvarchar](50) NULL,
	[ManufacturingYear] [int] NULL,
	[ManufacturingMonth] [int] NULL,
	[Status] [nvarchar](50) NULL,
	[Technology] [nvarchar](50) NULL,
	[Comment] [nvarchar](2000) NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[ModelNumber] [nvarchar](50) NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
	[Deleted] [datetime] NULL,
 CONSTRAINT [PK_FDCAssetData] PRIMARY KEY CLUSTERED 
(
	[RecordId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCAssetRelayType]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCAssetRelayType]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCAssetRelayType](
	[RecordId] [uniqueidentifier] NOT NULL,
	[AssetId] [uniqueidentifier] NOT NULL,
	[RelayTypeId] [uniqueidentifier] NOT NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCAssetRelayType] PRIMARY KEY CLUSTERED 
(
	[RecordId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCAssetType]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCAssetType]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCAssetType](
	[AssetTypeId] [uniqueidentifier] NOT NULL,
	[AssetTypeName] [nvarchar](50) NULL,
	[ManufacturerName] [nvarchar](50) NULL,
	[TehnologyId] [uniqueidentifier] NOT NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[DefaultRelayTypeId] [uniqueidentifier] NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCAssetType] PRIMARY KEY CLUSTERED 
(
	[AssetTypeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCAttachment]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCAttachment]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCAttachment](
	[RecordId] [uniqueidentifier] NOT NULL,
	[AttachmentId] [uniqueidentifier] NOT NULL,
	[AssetId] [uniqueidentifier] NOT NULL,
	[Picture] [image] NULL,
	[Type] [nvarchar](50) NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[Name] [nvarchar](260) NULL,
	[Extension] [nvarchar](50) NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCAttachment] PRIMARY KEY CLUSTERED 
(
	[RecordId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCCustomValue]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCCustomValue]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCCustomValue](
	[RecordID] [uniqueidentifier] NOT NULL,
	[AssetID] [uniqueidentifier] NOT NULL,
	[MntPropDefID] [uniqueidentifier] NOT NULL,
	[Value] [nvarchar](200) NOT NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NOT NULL,
	[CreatedOnMachine] [nvarchar](50) NOT NULL,
	[IpsUserNameCreated] [nvarchar](50) NOT NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
 CONSTRAINT [PK_FDCCustomValue] PRIMARY KEY CLUSTERED 
(
	[RecordID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCDatabaseConfig]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCDatabaseConfig]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCDatabaseConfig](
	[Id] [uniqueidentifier] NOT NULL,
	[DatabaseCreationDate] [datetime] NOT NULL,
	[DatabaseVersion] [nvarchar](50) NULL,
 CONSTRAINT [PK_FDCDatabaseConfig] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCError]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCError]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCError](
	[RecordId] [uniqueidentifier] NOT NULL,
	[ErrorId] [uniqueidentifier] NOT NULL,
	[ObjectId] [uniqueidentifier] NOT NULL,
	[ErrorType] [int] NULL,
	[Description] [nvarchar](256) NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCErrorId] PRIMARY KEY CLUSTERED 
(
	[RecordId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCErrorAttachment]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCErrorAttachment]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCErrorAttachment](
	[RecordId] [uniqueidentifier] NOT NULL,
	[AttachmentId] [uniqueidentifier] NOT NULL,
	[ErrorId] [uniqueidentifier] NULL,
	[Picture] [image] NULL,
	[Name] [nvarchar](260) NULL,
	[Size] [nvarchar](50) NULL,
	[Extension] [nvarchar](50) NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nchar](10) NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCErrorAttachment] PRIMARY KEY CLUSTERED 
(
	[RecordId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCExportLog]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCExportLog]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCExportLog](
	[FDCExportLogID] [uniqueidentifier] NOT NULL,
	[LogDate] [datetime] NOT NULL,
	[CreatedByLogin] [nvarchar](50) NOT NULL,
	[CreatedOnMachine] [nvarchar](50) NOT NULL,
	[IpsUserNameCreated] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_FDCExportLog] PRIMARY KEY CLUSTERED 
(
	[FDCExportLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCExportLogDetail]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCExportLogDetail]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCExportLogDetail](
	[FDCExportLogDetailID] [uniqueidentifier] NOT NULL,
	[FDCExportLogID] [uniqueidentifier] NOT NULL,
	[AssetID] [uniqueidentifier] NULL,
	[TableName] [nvarchar](100) NULL,
	[LogMessage] [nvarchar](2000) NOT NULL,
	[LogDate] [datetime] NOT NULL,
	[ProcessType] [varchar](50) NOT NULL,
	[ProcessStatus] [varchar](10) NULL,
	[RowsAffected] [int] NULL,
 CONSTRAINT [PK_FDCExportLogDetail] PRIMARY KEY CLUSTERED 
(
	[FDCExportLogDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCLocationAttachment]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCLocationAttachment]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCLocationAttachment](
	[RecordId] [uniqueidentifier] NOT NULL,
	[AttachmentId] [uniqueidentifier] NOT NULL,
	[LocationId] [uniqueidentifier] NOT NULL,
	[Picture] [image] NULL,
	[Type] [nvarchar](50) NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[Name] [nvarchar](260) NULL,
	[Extension] [nvarchar](50) NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCLocationAttachment] PRIMARY KEY CLUSTERED 
(
	[RecordId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCRelayData]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCRelayData]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCRelayData](
	[RelayDataId] [uniqueidentifier] NOT NULL,
	[AssetId] [uniqueidentifier] NOT NULL,
	[RelayTypeID] [uniqueidentifier] NULL,
	[AuxVoltage] [float] NULL,
	[NativFile] [image] NULL,
	[ConvertedFile] [image] NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[SoftwareType] [uniqueidentifier] NULL,
	[SoftwareVersion] [nvarchar](50) NULL,
	[IsRelayDownloadable] [bit] NULL,
	[RelayHasSettings] [bit] NULL,
	[NativeFileName] [nvarchar](260) NULL,
	[NativeFileExtension] [nvarchar](50) NULL,
	[ConvertedFileName] [nvarchar](260) NULL,
	[ConvertedFileSize] [nvarchar](50) NULL,
	[ConvertedFileExtension] [nvarchar](50) NULL,
	[AuxAC] [bit] NULL,
	[SyncDate] [datetime] NULL,
	[ExportDate] [datetime] NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
	[NativeFileSize] [nvarchar](50) NULL,
 CONSTRAINT [PK_FDCRelayData] PRIMARY KEY CLUSTERED 
(
	[RelayDataId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCRelayNominal]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCRelayNominal]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCRelayNominal](
	[RecordId] [uniqueidentifier] NOT NULL,
	[RelayNominalId] [uniqueidentifier] NOT NULL,
	[AssetId] [uniqueidentifier] NOT NULL,
	[Quantity] [nvarchar](50) NULL,
	[Prefix] [nvarchar](50) NULL,
	[ShortName] [nvarchar](50) NULL,
	[Value] [float] NULL,
	[Tag] [nvarchar](50) NULL,
	[TransformerValue] [float] NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
	[PrimValue] [float] NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCRelayNominal] PRIMARY KEY CLUSTERED 
(
	[RecordId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCRelayParameter]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCRelayParameter]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCRelayParameter](
	[RelayParameterID] [uniqueidentifier] NOT NULL,
	[RelayTypeID] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](50) NULL,
	[Unit] [nvarchar](50) NULL,
	[Description] [nvarchar](50) NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[RelayParameterDescription] [nvarchar](50) NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
	[DataType] [nvarchar](50) NULL,
	[RelParEnumID] [uniqueidentifier] NULL,
	[RelParModelID] [uniqueidentifier] NULL,
 CONSTRAINT [PK_FDCRelayParameter] PRIMARY KEY CLUSTERED 
(
	[RelayParameterID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCRelayParameterValue]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCRelayParameterValue]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCRelayParameterValue](
	[ParameterValueID] [uniqueidentifier] NOT NULL,
	[RelayParameterID] [uniqueidentifier] NOT NULL,
	[AssetID] [uniqueidentifier] NOT NULL,
	[RecordID] [uniqueidentifier] NOT NULL,
	[Value] [nvarchar](50) NULL,
	[Comment] [nvarchar](2000) NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[RelayTypeID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCRelayParameterValue] PRIMARY KEY CLUSTERED 
(
	[ParameterValueID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCRelayType]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCRelayType]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCRelayType](
	[RelayTypeID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[RecordID] [uniqueidentifier] NULL,
	[AssetID] [uniqueidentifier] NULL,
	[AssetTypeID] [uniqueidentifier] NULL,
	[RelayName] [nvarchar](200) NULL,
	[RelayVersion] [nvarchar](50) NULL,
	[Comment] [nvarchar](2000) NULL,
	[UserFlag] [bit] NOT NULL,
	[DateLastUpdate] [datetime] NULL,
	[CreationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[IsObsolete] [bit] NULL,
	[Deleted] [datetime] NULL,
	[IsDefault] [bit] NULL,
	[SyncStatus] [bit] NULL,
	[FDCSyncLogID] [uniqueidentifier] NULL,
	[ExportStatus] [bit] NULL,
	[FDCExportLogID] [uniqueidentifier] NULL,
	[FDCVerificationID] [uniqueidentifier] NULL,
	[FDCVerificationState] [bit] NULL,
 CONSTRAINT [PK_FDCRelayType] PRIMARY KEY CLUSTERED 
(
	[RelayTypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCReport]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCReport]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCReport](
	[FDCReportId] [uniqueidentifier] NOT NULL,
	[ReportName] [nvarchar](50) NULL,
	[ReportDescription] [nvarchar](200) NULL,
	[DataSourceSql] [nvarchar](max) NULL,
 CONSTRAINT [PK_FDCReport] PRIMARY KEY CLUSTERED 
(
	[FDCReportId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCSoftwareManual]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCSoftwareManual]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCSoftwareManual](
	[SoftwareManualId] [uniqueidentifier] NOT NULL,
	[Manufacturer] [nvarchar](50) NULL,
	[Version] [nvarchar](50) NULL,
	[PCSoftware] [nvarchar](50) NULL,
	[NativFileExtensions] [nvarchar](400) NULL,
	[ConvertedFileExtensions] [nvarchar](400) NULL,
	[WarningMessage] [nvarchar](max) NULL,
	[ManualFileName] [nvarchar](250) NULL,
 CONSTRAINT [PK_FDCSoftwareManual] PRIMARY KEY CLUSTERED 
(
	[SoftwareManualId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCSyncLog]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCSyncLog]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCSyncLog](
	[FDCSyncLogID] [uniqueidentifier] NOT NULL,
	[SyncDate] [datetime] NULL,
	[SyncType] [int] NULL,
	[CreatedByLogin] [nvarchar](50) NOT NULL,
	[CreatedOnMachine] [nvarchar](50) NOT NULL,
	[IpsUserNameCreated] [nvarchar](50) NOT NULL,
	[TransferStatus] [bit] NULL,
 CONSTRAINT [PK_FDCSyncLog] PRIMARY KEY CLUSTERED 
(
	[FDCSyncLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCSyncLogDetail]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCSyncLogDetail]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCSyncLogDetail](
	[FDCSyncLogDetailID] [uniqueidentifier] NOT NULL,
	[FDCSyncLogID] [uniqueidentifier] NOT NULL,
	[AssetID] [uniqueidentifier] NOT NULL,
	[TableName] [nvarchar](100) NULL,
	[LogMessage] [nvarchar](2000) NULL,
	[SyncStatus] [bit] NULL,
	[InsertedRecords] [int] NULL,
	[UpdatedRecords] [int] NULL,
 CONSTRAINT [PK_FDCSyncLogDetail] PRIMARY KEY CLUSTERED 
(
	[FDCSyncLogDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FDCVerification]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FDCVerification]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FDCVerification](
	[VerificationId] [uniqueidentifier] NOT NULL,
	[VerificationDate] [datetime] NULL,
	[CreatedByLogin] [nvarchar](50) NULL,
	[CreatedOnMachine] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
 CONSTRAINT [PK_FDCVerification] PRIMARY KEY CLUSTERED 
(
	[VerificationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[FilterData]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FilterData]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FilterData](
	[FilterDataId] [int] IDENTITY(1,1) NOT NULL,
	[ClientID] [uniqueidentifier] NOT NULL,
	[ItemType] [nvarchar](20) NULL,
	[ItemID] [uniqueidentifier] NULL,
	[CreationDate] [datetime] NULL,
 CONSTRAINT [PK_FilterData] PRIMARY KEY NONCLUSTERED 
(
	[FilterDataId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Index [IX_WebFilterData]    Script Date: 2025-09-25 9:36:49 AM ******/
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[web].[FilterData]') AND name = N'IX_WebFilterData')
CREATE CLUSTERED INDEX [IX_WebFilterData] ON [web].[FilterData]
(
	[ClientID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Table [web].[FolderMapWorking]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[FolderMapWorking]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[FolderMapWorking](
	[FolderID] [uniqueidentifier] NOT NULL,
	[UserID] [uniqueidentifier] NOT NULL,
	[TreeViewID] [uniqueidentifier] NOT NULL,
	[DateCreated] [datetime] NULL,
	[Selected] [bit] NOT NULL,
 CONSTRAINT [PK_FolderMapWorking] PRIMARY KEY NONCLUSTERED 
(
	[FolderID] ASC,
	[UserID] ASC,
	[TreeViewID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[ImageRecognitionLog]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[ImageRecognitionLog]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[ImageRecognitionLog](
	[RecognitionId] [uniqueidentifier] NOT NULL,
	[ProcessId] [nvarchar](100) NULL,
	[RecognitionType] [int] NULL,
	[ImageToRecognize] [image] NULL,
	[Manufacturer] [nvarchar](100) NULL,
	[AssetGroupId] [uniqueidentifier] NULL,
	[Percentage] [nvarchar](50) NULL,
	[RecognizedManufacturers] [nvarchar](100) NULL,
	[RecognizedAssetGroups] [nvarchar](100) NULL,
	[RecognizedAssetTypes] [nvarchar](100) NULL,
	[RecognizedSerialNumbers] [nvarchar](100) NULL,
	[DateCreated] [datetime] NULL,
	[DateUpdated] [datetime] NULL,
 CONSTRAINT [PK_ImageRecognirionLog] PRIMARY KEY CLUSTERED 
(
	[RecognitionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[ImageRecognitionSubmitResult]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[ImageRecognitionSubmitResult]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[ImageRecognitionSubmitResult](
	[RecognitionResultId] [uniqueidentifier] NOT NULL,
	[ProcessId] [nvarchar](50) NULL,
	[Manufacturer] [nvarchar](100) NULL,
	[AssetGroupId] [uniqueidentifier] NULL,
	[AssetTypeId] [uniqueidentifier] NULL,
	[AssetTypeName] [nvarchar](100) NULL,
	[AssetTypeOrigin] [nvarchar](50) NULL,
	[AssetId] [uniqueidentifier] NULL,
	[AssetName] [nvarchar](100) NULL,
	[AssetOrigin] [nvarchar](50) NULL,
	[Image] [image] NULL,
	[Comment] [nvarchar](max) NULL,
	[DateCreated] [datetime] NULL,
	[CreatedBy] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
	[Processed] [int] NULL,
	[Longitude] [float] NULL,
	[Latitude] [float] NULL,
	[ManufacturingDate] [nvarchar](50) NULL,
	[ActionId] [uniqueidentifier] NULL,
	[LocationId] [uniqueidentifier] NULL,
 CONSTRAINT [PK__ImageRecognitionSubmitResult] PRIMARY KEY CLUSTERED 
(
	[RecognitionResultId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[LocalizedTypes]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[LocalizedTypes]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[LocalizedTypes](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[LocaleId] [int] NOT NULL,
	[Key] [nvarchar](250) NOT NULL,
	[TypeName] [nvarchar](255) NOT NULL,
	[TextName] [nvarchar](250) NOT NULL,
	[UpdatedAt] [datetime] NOT NULL,
	[UpdatedBy] [nvarchar](50) NOT NULL,
	[Value] [nvarchar](500) NOT NULL,
	[IsImportant] [bit] NULL,
 CONSTRAINT [PK_LocalizedTypes] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[LocalizedViews]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[LocalizedViews]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[LocalizedViews](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[LocaleId] [int] NOT NULL,
	[Key] [nvarchar](50) NOT NULL,
	[ViewPath] [nvarchar](255) NOT NULL,
	[TextName] [nvarchar](500) NOT NULL,
	[Value] [nvarchar](500) NOT NULL,
	[UpdatedAt] [datetime] NOT NULL,
	[UpdatedBy] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_LocalizedViews] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[LocationVisibilityWorking]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[LocationVisibilityWorking]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[LocationVisibilityWorking](
	[Id] [uniqueidentifier] NOT NULL,
	[LocationId] [uniqueidentifier] NOT NULL,
	[UserGroupId] [uniqueidentifier] NOT NULL,
	[HasVisibilitySet] [bit] NULL,
 CONSTRAINT [PK_LocationVisibilityWorking] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[ManufacturerRecognition]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[ManufacturerRecognition]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[ManufacturerRecognition](
	[ImageId] [uniqueidentifier] NOT NULL,
	[Image] [image] NOT NULL,
	[ImageSize] [int] NULL,
	[ExpectedManufacturer] [nvarchar](200) NULL,
	[RecognizedManufacturer] [nvarchar](200) NULL,
	[Matched] [bit] NULL,
	[RecognitionDate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
 CONSTRAINT [PK_ManufacturerRecognition] PRIMARY KEY CLUSTERED 
(
	[ImageId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MntAttachmentReady]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MntAttachmentReady]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MntAttachmentReady](
	[AttachmentID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[RowID] [uniqueidentifier] NULL,
	[Name] [nvarchar](100) NULL,
	[Language] [nvarchar](50) NULL,
	[Comment] [ntext] NULL,
	[FileVersion] [nvarchar](50) NULL,
	[FileName] [nvarchar](256) NULL,
	[FileType] [nvarchar](50) NULL,
	[FileLastWriteTime] [datetime] NULL,
	[FileFullName] [nvarchar](256) NULL,
	[LoginName] [nvarchar](50) NULL,
	[MachineName] [nvarchar](50) NULL,
	[ParentTable] [nvarchar](50) NULL,
	[SizeBLOB] [int] NULL,
	[BLOB] [image] NULL,
	[LastUpdate] [datetime] NULL,
	[Deleted] [datetime] NULL,
	[SessionID] [uniqueidentifier] NULL,
	[AttachmentType] [int] NULL,
	[UserComment] [nvarchar](max) NULL,
	[URL] [nvarchar](500) NULL,
	[DefaultFolder] [nvarchar](500) NULL,
	[URL_Parameter] [nvarchar](500) NULL,
	[DateCreated] [datetime] NULL,
	[LoginNameCreated] [nvarchar](50) NULL,
	[MachineNameCreated] [nvarchar](50) NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[IpsUserNameUpdated] [nvarchar](50) NULL,
	[ParentObjectType] [int] NULL,
 CONSTRAINT [PK_web_AttachmentReady] PRIMARY KEY CLUSTERED 
(
	[AttachmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MntTableValueExtended]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MntTableValueExtended]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MntTableValueExtended](
	[MntTableValueID] [uniqueidentifier] NOT NULL,
	[Value10] [nvarchar](max) NULL,
	[Value9] [nvarchar](max) NULL,
	[Value8] [nvarchar](max) NULL,
	[Value7] [nvarchar](max) NULL,
	[Value6] [nvarchar](max) NULL,
	[Value5] [nvarchar](max) NULL,
	[Value4] [nvarchar](max) NULL,
	[Value3] [nvarchar](max) NULL,
	[Value2] [nvarchar](max) NULL,
	[Value1] [nvarchar](max) NULL,
	[Deleted] [datetime] NULL,
 CONSTRAINT [PK_MntTableValueExtended] PRIMARY KEY CLUSTERED 
(
	[MntTableValueID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MntTaskExtended]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MntTaskExtended]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MntTaskExtended](
	[Id] [uniqueidentifier] NOT NULL,
	[MntTaskId] [uniqueidentifier] NOT NULL,
	[AssessmentComment] [nvarchar](max) NULL,
 CONSTRAINT [PK_MntTaskExtended] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MobAPILog]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MobAPILog]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MobAPILog](
	[LogId] [uniqueidentifier] NOT NULL,
	[RequestId] [uniqueidentifier] NOT NULL,
	[RequestUrl] [nvarchar](max) NULL,
	[RequestMethod] [nvarchar](max) NULL,
	[RequestHeaders] [nvarchar](max) NULL,
	[QueryString] [nvarchar](max) NULL,
	[RequestBody] [nvarchar](max) NULL,
	[ResponseStatus] [nvarchar](max) NULL,
	[ResponseHeaders] [nvarchar](max) NULL,
	[ContentType] [nvarchar](max) NULL,
	[ResponseBody] [nvarchar](max) NULL,
	[ErrorMessage] [nvarchar](max) NULL,
	[StackTrace] [nvarchar](max) NULL,
	[RequestTime] [datetime] NULL,
	[ResponseTime] [datetime] NULL,
 CONSTRAINT [PK_MobAPILog] PRIMARY KEY CLUSTERED 
(
	[LogId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MobAppTicket]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MobAppTicket]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MobAppTicket](
	[MobAppTicketID] [uniqueidentifier] NOT NULL,
	[MobAppTicketDate] [datetime] NOT NULL,
	[TicketInfo] [varbinary](8000) NOT NULL,
 CONSTRAINT [PK_MobAppTicket] PRIMARY KEY CLUSTERED 
(
	[MobAppTicketID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MobileApiSetting]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MobileApiSetting]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MobileApiSetting](
	[MobileApiSettingId] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](50) NULL,
	[Url] [nvarchar](200) NULL,
	[Key] [nvarchar](100) NULL,
	[Value] [nvarchar](100) NULL,
 CONSTRAINT [PK_MobileApiSettings] PRIMARY KEY CLUSTERED 
(
	[MobileApiSettingId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MobileSettings]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MobileSettings]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MobileSettings](
	[Id] [uniqueidentifier] NOT NULL,
	[Entity] [nvarchar](50) NULL,
	[Type] [int] NULL,
	[Key] [nvarchar](50) NULL,
	[Value] [nvarchar](max) NULL,
	[Description] [nvarchar](max) NULL,
 CONSTRAINT [PK_MobileSettings] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MobileSyncLog]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MobileSyncLog]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MobileSyncLog](
	[SyncLogID] [uniqueidentifier] NOT NULL,
	[OfflineDatabaseId] [uniqueidentifier] NOT NULL,
	[SyncDate] [datetime] NULL,
	[SyncType] [int] NULL,
	[CreatedByLogin] [nvarchar](50) NOT NULL,
	[CreatedOnMachine] [nvarchar](50) NOT NULL,
	[IpsUserNameCreated] [nvarchar](50) NOT NULL,
	[Active] [bit] NULL,
 CONSTRAINT [PK_MobileSyncLog] PRIMARY KEY CLUSTERED 
(
	[SyncLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MobileSyncLogDetail]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MobileSyncLogDetail]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MobileSyncLogDetail](
	[SyncLogDetailID] [uniqueidentifier] NOT NULL,
	[SyncLogID] [uniqueidentifier] NOT NULL,
	[ResourceId] [nvarchar](100) NULL,
	[LogMessage] [nvarchar](2000) NULL,
	[SyncStatus] [bit] NULL,
	[RecordsCount] [int] NULL,
 CONSTRAINT [PK_MobileSyncLogDetail] PRIMARY KEY CLUSTERED 
(
	[SyncLogDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[MobileUserProfile]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[MobileUserProfile]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[MobileUserProfile](
	[Id] [uniqueidentifier] NOT NULL,
	[UserId] [uniqueidentifier] NOT NULL,
	[Key] [nvarchar](100) NULL,
	[Value] [nvarchar](100) NULL,
 CONSTRAINT [PK_MobileUserProfile] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[NASAFiresAustralia]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[NASAFiresAustralia]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[NASAFiresAustralia](
	[latitude] [float] NULL,
	[longitude] [float] NULL,
	[bright_ti4] [float] NULL,
	[scan] [float] NULL,
	[track] [float] NULL,
	[acq_date] [datetime] NULL,
	[acq_time] [float] NULL,
	[satellite] [nvarchar](255) NULL,
	[confidence] [nvarchar](255) NULL,
	[version] [nvarchar](255) NULL,
	[bright_ti5] [float] NULL,
	[frp] [float] NULL,
	[daynight] [nvarchar](255) NULL
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[NASAFiresEurope]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[NASAFiresEurope]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[NASAFiresEurope](
	[latitude] [float] NULL,
	[longitude] [float] NULL,
	[bright_ti4] [float] NULL,
	[scan] [float] NULL,
	[track] [float] NULL,
	[acq_date] [datetime] NULL,
	[acq_time] [float] NULL,
	[satellite] [nvarchar](255) NULL,
	[confidence] [nvarchar](255) NULL,
	[version] [nvarchar](255) NULL,
	[bright_ti5] [float] NULL,
	[frp] [float] NULL,
	[daynight] [nvarchar](255) NULL
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[OHLCoordinates]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[OHLCoordinates]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[OHLCoordinates](
	[AssetId] [uniqueidentifier] NOT NULL,
	[ItemIndex] [int] NULL,
	[Type] [int] NULL,
	[latitude] [float] NULL,
	[longitude] [float] NULL
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[OHLCoordinates2]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[OHLCoordinates2]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[OHLCoordinates2](
	[AssetId] [uniqueidentifier] NOT NULL,
	[ItemIndex] [int] NULL,
	[Type] [int] NULL,
	[latitude] [float] NULL,
	[longitude] [float] NULL
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[OHLFireAreas]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[OHLFireAreas]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[OHLFireAreas](
	[latitude] [float] NULL,
	[longitude] [float] NULL,
	[bright_ti4] [float] NULL,
	[scan] [float] NULL,
	[track] [float] NULL,
	[acq_date] [datetime] NULL,
	[acq_time] [float] NULL,
	[satellite] [nvarchar](255) NULL,
	[confidence] [nvarchar](255) NULL,
	[version] [nvarchar](255) NULL,
	[bright_ti5] [float] NULL,
	[frp] [float] NULL,
	[daynight] [nvarchar](255) NULL
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[OrgChartConnections]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[OrgChartConnections]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[OrgChartConnections](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FromShapeId] [int] NULL,
	[ToShapeId] [int] NULL,
	[Text] [ntext] NULL,
	[FromPointX] [int] NULL,
	[FromPointY] [int] NULL,
	[ToPointX] [int] NULL,
	[ToPointY] [int] NULL,
 CONSTRAINT [PK_OrgChartConnections] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[OrgChartShapes]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[OrgChartShapes]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[OrgChartShapes](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[JobTitle] [nvarchar](200) NULL,
	[Color] [nvarchar](50) NULL,
	[X] [int] NULL,
	[Y] [int] NULL,
	[DiagramId] [int] NULL,
	[ParentId] [int] NULL,
 CONSTRAINT [PK_OrgChart] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[RecognitionField]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[RecognitionField]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[RecognitionField](
	[RecognitionFieldId] [uniqueidentifier] NOT NULL,
	[RecognitionTemplateId] [uniqueidentifier] NOT NULL,
	[RecognitionItemId] [uniqueidentifier] NOT NULL,
	[XPositionPercentage] [float] NULL,
	[YPositionPercentage] [float] NULL,
	[HeightPercentage] [float] NULL,
	[WidthPercentage] [float] NULL,
	[DateCreated] [datetime] NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[DateLastUpdate] [datetime] NULL,
	[IpsUserNameUpdated] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
 CONSTRAINT [PK_RecognitionField] PRIMARY KEY CLUSTERED 
(
	[RecognitionFieldId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[RecognitionItem]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[RecognitionItem]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[RecognitionItem](
	[RecognitionItemId] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Mapping] [nvarchar](100) NOT NULL,
	[MntPropEnumItemId] [uniqueidentifier] NULL,
	[DateCreated] [datetime] NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[DateLastUpdate] [datetime] NULL,
	[IpsUserNameUpdated] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
 CONSTRAINT [PK_RecognitionItem] PRIMARY KEY CLUSTERED 
(
	[RecognitionItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[RecognitionItem41]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[RecognitionItem41]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[RecognitionItem41](
	[RecognitionItemId] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Mapping] [nvarchar](100) NOT NULL,
	[MntPropEnumItemId] [uniqueidentifier] NULL,
	[DateCreated] [datetime] NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[DateLastUpdate] [datetime] NULL,
	[IpsUserNameUpdated] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[RecognitionTemplate]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[RecognitionTemplate]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[RecognitionTemplate](
	[TemplateId] [uniqueidentifier] NOT NULL,
	[TemplateName] [nvarchar](100) NOT NULL,
	[AssetGroupId] [uniqueidentifier] NOT NULL,
	[ManufacturerName] [nvarchar](50) NOT NULL,
	[DateCreated] [datetime] NULL,
	[IpsUserNameCreated] [nvarchar](50) NULL,
	[DateLastUpdate] [datetime] NULL,
	[IpsUserNameUpdated] [nvarchar](50) NULL,
	[Deleted] [datetime] NULL,
	[UserId] [uniqueidentifier] NULL,
 CONSTRAINT [PK_RecognitionTemplate] PRIMARY KEY CLUSTERED 
(
	[TemplateId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[RelayParamTemp]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[RelayParamTemp]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[RelayParamTemp](
	[RelayParamID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[RowType] [int] NOT NULL,
	[AssetID] [uniqueidentifier] NULL,
	[RelaySettingID] [uniqueidentifier] NULL,
	[RelayParamSetID] [uniqueidentifier] NULL,
	[RelParModelID] [uniqueidentifier] NULL,
	[RelParValOrgID] [uniqueidentifier] NULL,
	[VisibleFlag] [bit] NULL,
	[ReportFlag] [bit] NULL,
	[SheetFlag] [bit] NULL,
	[Imported] [bit] NULL,
	[PrimNom] [float] NULL,
	[PrimAct] [float] NULL,
	[SecNom] [float] NULL,
	[Actual] [sql_variant] NULL,
	[Comment] [nvarchar](200) NULL,
	[IpsUserName] [nvarchar](50) NULL,
	[LoginName] [nvarchar](50) NULL,
	[MachineName] [nvarchar](50) NULL,
	[DateCreated] [datetime] NULL,
	[UserId] [uniqueidentifier] NULL,
 CONSTRAINT [PK_web_RelayParam] PRIMARY KEY CLUSTERED 
(
	[RelayParamID] ASC,
	[RowType] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[RelSetCompDiffTemp]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[RelSetCompDiffTemp]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[RelSetCompDiffTemp](
	[RelSetCompDiffID] [uniqueidentifier] NOT NULL,
	[Deleted] [datetime] NULL,
	[AssetID] [uniqueidentifier] NULL,
	[RelSetCompID] [uniqueidentifier] NULL,
	[RelSetCompRemID] [uniqueidentifier] NULL,
	[RelayParamID] [uniqueidentifier] NULL,
	[RelParModelID] [uniqueidentifier] NULL,
	[ActualSite] [sql_variant] NULL,
	[Comment] [nvarchar](400) NULL,
 CONSTRAINT [PK_web_RelSetCompDiffTemp] PRIMARY KEY CLUSTERED 
(
	[RelSetCompDiffID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[ResourceFolders]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[ResourceFolders]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[ResourceFolders](
	[Id] [nvarchar](450) NOT NULL,
	[Name] [nvarchar](max) NOT NULL,
	[ParentUri] [nvarchar](max) NULL,
	[HasSubFolders] [bit] NOT NULL,
	[Uri] [nvarchar](max) NULL,
	[CreatedOn] [datetime2](7) NOT NULL,
	[ModifiedOn] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_ResourceFolders] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[Resources]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[Resources]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[Resources](
	[Id] [nvarchar](450) NOT NULL,
	[Name] [nvarchar](max) NOT NULL,
	[Bytes] [varbinary](max) NOT NULL,
	[CreatedOn] [datetime2](7) NOT NULL,
	[ModifiedOn] [datetime2](7) NOT NULL,
	[Size] [real] NOT NULL,
	[ParentUri] [nvarchar](max) NULL,
	[Uri] [nvarchar](max) NULL,
	[Description] [nvarchar](max) NULL,
	[ReportContext] [nvarchar](100) NULL,
	[ContextFilter] [nvarchar](100) NULL,
	[ReportType] [nvarchar](100) NULL,
 CONSTRAINT [PK_Resources] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[ResPrEnoserv]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[ResPrEnoserv]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[ResPrEnoserv](
	[ResEnoservID] [uniqueidentifier] NOT NULL,
	[Deleted] [datetime] NULL,
	[AssetID] [uniqueidentifier] NULL,
	[RelTestResID] [uniqueidentifier] NULL,
	[RelTestDocID] [uniqueidentifier] NULL,
	[RelResTypeID] [uniqueidentifier] NULL,
	[FaultType] [nvarchar](50) NULL,
	[Spare1] [nvarchar](255) NULL,
	[Spare2] [nvarchar](255) NULL,
	[Phase_F1] [float] NULL,
	[Voltage_F2] [float] NULL,
	[Current_F3] [float] NULL,
	[Result_F4] [float] NULL,
	[CWAngle_F5] [float] NULL,
	[CCWAngle_F6] [float] NULL,
	[RangeHI_F7] [float] NULL,
	[RangeLo_F8] [float] NULL,
	[Var_F9] [float] NULL,
	[Watts_F10] [float] NULL,
	[Z_F11] [float] NULL,
	[Mtg_F12] [float] NULL,
	[F13] [float] NULL,
	[F14] [float] NULL,
	[F15] [float] NULL,
	[F16] [float] NULL,
	[F17] [float] NULL,
	[F18] [float] NULL,
	[F19] [float] NULL,
	[F20] [float] NULL,
	[PrintMacro] [nvarchar](25) NULL,
	[GraphMacro] [nvarchar](25) NULL,
	[PrintForm] [nvarchar](25) NULL,
	[GraphForm] [nvarchar](25) NULL,
	[CurveTable] [nvarchar](25) NULL,
	[Description] [nvarchar](25) NULL,
	[CurveType] [nvarchar](25) NULL,
	[CurveModifier] [nvarchar](25) NULL,
	[TimeDial] [nvarchar](25) NULL,
	[ViewOrder] [int] NULL,
	[uniq] [int] NULL,
	[TestNotes] [image] NULL,
	[AddToResult] [int] NULL,
	[Added_Data] [nvarchar](max) NULL,
 CONSTRAINT [PK_Web_ResEnoserv] PRIMARY KEY CLUSTERED 
(
	[ResEnoservID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[Setting]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[Setting]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[Setting](
	[SettingID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[Name] [nvarchar](100) NULL,
	[Value] [nvarchar](max) NULL,
	[Html] [nvarchar](max) NULL,
 CONSTRAINT [PK_Web_Setting] PRIMARY KEY CLUSTERED 
(
	[SettingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
/****** Object:  Table [web].[SimulationSetting]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[SimulationSetting]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[SimulationSetting](
	[SimulationSettingID] [uniqueidentifier] NOT NULL,
	[ObjectID] [uniqueidentifier] NULL,
	[EquipmentType] [nvarchar](250) NULL,
	[SimulationName] [nvarchar](250) NULL,
	[LocationInfo] [nvarchar](750) NULL,
	[SettingName] [nvarchar](250) NULL,
	[SettingValue] [int] NULL,
	[MinValue] [int] NULL,
	[MaxValue] [int] NULL,
	[DateCreated] [datetime] NULL,
	[DateUpdated] [datetime] NULL,
	[HideStandardDashboards] [bit] NULL,
	[Dashboard1] [uniqueidentifier] NULL,
	[Dashboard2] [uniqueidentifier] NULL,
	[Dashboard3] [uniqueidentifier] NULL,
	[Dashboard4] [uniqueidentifier] NULL,
	[Dashboard5] [uniqueidentifier] NULL,
	[Dashboard6] [uniqueidentifier] NULL,
	[Dashboard7] [uniqueidentifier] NULL,
	[Dashboard8] [uniqueidentifier] NULL,
	[Dashboard9] [uniqueidentifier] NULL,
	[Dashboard10] [uniqueidentifier] NULL,
	[ShowSystemHealthDashboard] [bit] NULL,
	[SimulationType] [nvarchar](500) NULL,
 CONSTRAINT [PK_SimulationSetting] PRIMARY KEY CLUSTERED 
(
	[SimulationSettingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[UserEntryLog]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[UserEntryLog]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[UserEntryLog](
	[UserEntryLogID] [uniqueidentifier] NOT NULL,
	[ObjectID] [uniqueidentifier] NULL,
	[ObjectType] [nvarchar](50) NULL,
	[MappingID] [uniqueidentifier] NULL,
	[DisplayForm] [nvarchar](250) NULL,
	[PropertyName1] [nvarchar](50) NULL,
	[PropertyValue1] [nvarchar](750) NULL,
	[PropertyName2] [nvarchar](50) NULL,
	[PropertyValue2] [nvarchar](750) NULL,
	[PropertyName3] [nvarchar](50) NULL,
	[PropertyValue3] [nvarchar](750) NULL,
	[DateCreated] [datetime] NULL,
	[DateUpdated] [datetime] NULL,
	[DateDeleted] [datetime] NULL,
	[UserCreated] [nvarchar](50) NULL,
	[UserUpdated] [nvarchar](50) NULL,
	[UserDeleted] [nvarchar](50) NULL,
 CONSTRAINT [PK_UserEntryLog] PRIMARY KEY CLUSTERED 
(
	[UserEntryLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[ValidationMemo]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[ValidationMemo]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[ValidationMemo](
	[ValidationMemoId] [uniqueidentifier] NOT NULL,
	[ObjectId] [uniqueidentifier] NULL,
	[TaskId] [uniqueidentifier] NULL,
	[FieldName] [nvarchar](100) NULL,
	[OldValue] [nvarchar](100) NULL,
	[ValidatedValue] [nvarchar](100) NULL,
	[Status] [nvarchar](250) NULL,
	[SAPValue] [nvarchar](50) NULL,
	[Value] [nvarchar](50) NULL,
	[ActionResponse] [nvarchar](500) NULL,
	[Description] [nvarchar](500) NULL,
	[Importance] [nvarchar](50) NULL,
	[CreatedDate] [datetime] NULL,
	[DateUpdated] [datetime] NULL,
	[LoginCreated] [nvarchar](100) NULL,
	[LoginUpdated] [nvarchar](100) NULL,
	[Comment] [nvarchar](500) NULL,
	[ValidationComment] [nvarchar](500) NULL,
	[MntTableValueID] [uniqueidentifier] NULL,
	[CustomField1] [nvarchar](500) NULL,
	[CustomField2] [nvarchar](500) NULL,
	[CustomField3] [nvarchar](500) NULL,
	[CustomField4] [nvarchar](500) NULL,
	[CustomField5] [nvarchar](500) NULL,
 CONSTRAINT [PK_ValidationMemo] PRIMARY KEY CLUSTERED 
(
	[ValidationMemoId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[WorkCenterLocationVisibilityWorking]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[WorkCenterLocationVisibilityWorking]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[WorkCenterLocationVisibilityWorking](
	[Id] [uniqueidentifier] NOT NULL,
	[FolderId] [uniqueidentifier] NOT NULL,
	[UserId] [uniqueidentifier] NOT NULL,
 CONSTRAINT [PK__WorkCenterLocationVisibilityWorking] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[WorkCenterVisibilityWorking]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[WorkCenterVisibilityWorking]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[WorkCenterVisibilityWorking](
	[Id] [uniqueidentifier] NOT NULL,
	[WorkCenterID] [uniqueidentifier] NOT NULL,
	[UserGroupID] [uniqueidentifier] NOT NULL,
 CONSTRAINT [PK_WorkCenterVisibilityWorking] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [web].[WorkOrderMemoTaskValue]    Script Date: 2025-09-25 9:36:49 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[WorkOrderMemoTaskValue]') AND type in (N'U'))
BEGIN
CREATE TABLE [web].[WorkOrderMemoTaskValue](
	[Id] [uniqueidentifier] NOT NULL,
	[ObjectId] [uniqueidentifier] NULL,
	[TaskId] [uniqueidentifier] NULL,
	[Value] [nvarchar](50) NULL,
	[ActionResponse] [nvarchar](500) NULL,
	[Description] [nvarchar](500) NULL,
	[Importance] [nvarchar](50) NULL,
	[CreatedDate] [datetime] NULL,
	[DateUpdated] [datetime] NULL,
	[LoginCreated] [nvarchar](100) NULL,
	[LoginUpdated] [nvarchar](100) NULL,
	[Comment] [nvarchar](500) NULL,
	[ExecutionComment] [nvarchar](500) NULL,
	[PlannedHours] [int] NULL,
	[MONumber] [nvarchar](250) NULL,
 CONSTRAINT [PK_WorkOrderMemoTaskValue] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [FDCCustomValue_AssetID_MntPropDefID_Value]    Script Date: 2025-09-25 9:36:49 AM ******/
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[web].[FDCCustomValue]') AND name = N'FDCCustomValue_AssetID_MntPropDefID_Value')
CREATE NONCLUSTERED INDEX [FDCCustomValue_AssetID_MntPropDefID_Value] ON [web].[FDCCustomValue]
(
	[AssetID] ASC,
	[MntPropDefID] ASC,
	[Value] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [Idx_FDCRelayParameterValue_AssetID_relayParameterID_Value]    Script Date: 2025-09-25 9:36:49 AM ******/
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[web].[FDCRelayParameterValue]') AND name = N'Idx_FDCRelayParameterValue_AssetID_relayParameterID_Value')
CREATE NONCLUSTERED INDEX [Idx_FDCRelayParameterValue_AssetID_relayParameterID_Value] ON [web].[FDCRelayParameterValue]
(
	[RelayParameterID] ASC,
	[AssetID] ASC,
	[Value] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [NonClusteredIndex-LocationID_UserGroupID]    Script Date: 2025-09-25 9:36:49 AM ******/
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[web].[LocationVisibilityWorking]') AND name = N'NonClusteredIndex-LocationID_UserGroupID')
CREATE NONCLUSTERED INDEX [NonClusteredIndex-LocationID_UserGroupID] ON [web].[LocationVisibilityWorking]
(
	[LocationId] ASC,
	[UserGroupId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_AipNeed_NeedID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[AipNeed] ADD  CONSTRAINT [DF_AipNeed_NeedID]  DEFAULT (newsequentialid()) FOR [NeedID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_AipPolicy_PolicyID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[AipPolicy] ADD  CONSTRAINT [DF_AipPolicy_PolicyID]  DEFAULT (newsequentialid()) FOR [PolicyID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_FDCAssetData_RecordId]') AND type = 'D')
BEGIN
ALTER TABLE [web].[FDCAssetData] ADD  CONSTRAINT [DF_FDCAssetData_RecordId]  DEFAULT (newsequentialid()) FOR [RecordId]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_FDCExportLog_FDCExportLogID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[FDCExportLog] ADD  CONSTRAINT [DF_FDCExportLog_FDCExportLogID]  DEFAULT (newsequentialid()) FOR [FDCExportLogID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_FDCExportLogDetail_FDCExportLogDetailID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[FDCExportLogDetail] ADD  CONSTRAINT [DF_FDCExportLogDetail_FDCExportLogDetailID]  DEFAULT (newsequentialid()) FOR [FDCExportLogDetailID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_FDCSyncLog_FDCSyncLogID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[FDCSyncLog] ADD  CONSTRAINT [DF_FDCSyncLog_FDCSyncLogID]  DEFAULT (newsequentialid()) FOR [FDCSyncLogID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_FDCSyncLogDetail_FDCSyncLogDetailID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[FDCSyncLogDetail] ADD  CONSTRAINT [DF_FDCSyncLogDetail_FDCSyncLogDetailID]  DEFAULT (newsequentialid()) FOR [FDCSyncLogDetailID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_ImageRecognitionSubmitResult_Processed]') AND type = 'D')
BEGIN
ALTER TABLE [web].[ImageRecognitionSubmitResult] ADD  CONSTRAINT [DF_ImageRecognitionSubmitResult_Processed]  DEFAULT ((0)) FOR [Processed]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_web_AttachmentReady_AttachmentID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[MntAttachmentReady] ADD  CONSTRAINT [DF_web_AttachmentReady_AttachmentID]  DEFAULT (newsequentialid()) FOR [AttachmentID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_MobileSyncLogDetail_MobileSyncLogDetailID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[MobileSyncLogDetail] ADD  CONSTRAINT [DF_MobileSyncLogDetail_MobileSyncLogDetailID]  DEFAULT (newsequentialid()) FOR [SyncLogDetailID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_web_RelayParam_RelayParamID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[RelayParamTemp] ADD  CONSTRAINT [DF_web_RelayParam_RelayParamID]  DEFAULT (newsequentialid()) FOR [RelayParamID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_Web_ResPrEnoserv_ResEnoservID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[ResPrEnoserv] ADD  CONSTRAINT [DF_Web_ResPrEnoserv_ResEnoservID]  DEFAULT (newsequentialid()) FOR [ResEnoservID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_Web_Setting_SettingID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[Setting] ADD  CONSTRAINT [DF_Web_Setting_SettingID]  DEFAULT (newsequentialid()) FOR [SettingID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_SimulationSetting_SimulationSettingID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[SimulationSetting] ADD  CONSTRAINT [DF_SimulationSetting_SimulationSettingID]  DEFAULT (newsequentialid()) FOR [SimulationSettingID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_SimulationSetting_DateCreated]') AND type = 'D')
BEGIN
ALTER TABLE [web].[SimulationSetting] ADD  CONSTRAINT [DF_SimulationSetting_DateCreated]  DEFAULT (getdate()) FOR [DateCreated]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_UserEntryLog_UserEntryLogID]') AND type = 'D')
BEGIN
ALTER TABLE [web].[UserEntryLog] ADD  CONSTRAINT [DF_UserEntryLog_UserEntryLogID]  DEFAULT (newsequentialid()) FOR [UserEntryLogID]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_UserEntryLog_DateCreated]') AND type = 'D')
BEGIN
ALTER TABLE [web].[UserEntryLog] ADD  CONSTRAINT [DF_UserEntryLog_DateCreated]  DEFAULT (getdate()) FOR [DateCreated]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_ValidationMemo_ValidationMemoId]') AND type = 'D')
BEGIN
ALTER TABLE [web].[ValidationMemo] ADD  CONSTRAINT [DF_ValidationMemo_ValidationMemoId]  DEFAULT (newsequentialid()) FOR [ValidationMemoId]
END
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[web].[DF_WorkOrderMemoTaskValue_Id]') AND type = 'D')
BEGIN
ALTER TABLE [web].[WorkOrderMemoTaskValue] ADD  CONSTRAINT [DF_WorkOrderMemoTaskValue_Id]  DEFAULT (newsequentialid()) FOR [Id]
END
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_AipNeed_AipPolicy]') AND parent_object_id = OBJECT_ID(N'[web].[AipNeed]'))
ALTER TABLE [web].[AipNeed]  WITH CHECK ADD  CONSTRAINT [FK_AipNeed_AipPolicy] FOREIGN KEY([PolicyID])
REFERENCES [web].[AipPolicy] ([PolicyID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_AipNeed_AipPolicy]') AND parent_object_id = OBJECT_ID(N'[web].[AipNeed]'))
ALTER TABLE [web].[AipNeed] CHECK CONSTRAINT [FK_AipNeed_AipPolicy]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_AipNeed_MntAsset]') AND parent_object_id = OBJECT_ID(N'[web].[AipNeed]'))
ALTER TABLE [web].[AipNeed]  WITH CHECK ADD  CONSTRAINT [FK_AipNeed_MntAsset] FOREIGN KEY([AssetID])
REFERENCES [dbo].[MntAsset] ([AssetId])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_AipNeed_MntAsset]') AND parent_object_id = OBJECT_ID(N'[web].[AipNeed]'))
ALTER TABLE [web].[AipNeed] CHECK CONSTRAINT [FK_AipNeed_MntAsset]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetData_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetData]'))
ALTER TABLE [web].[FDCAssetData]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCAssetData_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetData_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetData]'))
ALTER TABLE [web].[FDCAssetData] CHECK CONSTRAINT [FK_FDCAssetData_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetData_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetData]'))
ALTER TABLE [web].[FDCAssetData]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCAssetData_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetData_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetData]'))
ALTER TABLE [web].[FDCAssetData] CHECK CONSTRAINT [FK_FDCAssetData_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetRelayType_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetRelayType]'))
ALTER TABLE [web].[FDCAssetRelayType]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCAssetRelayType_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetRelayType_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetRelayType]'))
ALTER TABLE [web].[FDCAssetRelayType] CHECK CONSTRAINT [FK_FDCAssetRelayType_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetRelayType_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetRelayType]'))
ALTER TABLE [web].[FDCAssetRelayType]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCAssetRelayType_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetRelayType_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetRelayType]'))
ALTER TABLE [web].[FDCAssetRelayType] CHECK CONSTRAINT [FK_FDCAssetRelayType_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetType_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetType]'))
ALTER TABLE [web].[FDCAssetType]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCAssetType_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetType_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetType]'))
ALTER TABLE [web].[FDCAssetType] CHECK CONSTRAINT [FK_FDCAssetType_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetType_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetType]'))
ALTER TABLE [web].[FDCAssetType]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCAssetType_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCAssetType_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCAssetType]'))
ALTER TABLE [web].[FDCAssetType] CHECK CONSTRAINT [FK_FDCAssetType_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCError_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCError]'))
ALTER TABLE [web].[FDCError]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCError_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCError_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCError]'))
ALTER TABLE [web].[FDCError] CHECK CONSTRAINT [FK_FDCError_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCError_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCError]'))
ALTER TABLE [web].[FDCError]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCError_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCError_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCError]'))
ALTER TABLE [web].[FDCError] CHECK CONSTRAINT [FK_FDCError_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCErrorAttachment_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCErrorAttachment]'))
ALTER TABLE [web].[FDCErrorAttachment]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCErrorAttachment_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCErrorAttachment_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCErrorAttachment]'))
ALTER TABLE [web].[FDCErrorAttachment] CHECK CONSTRAINT [FK_FDCErrorAttachment_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCErrorAttachment_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCErrorAttachment]'))
ALTER TABLE [web].[FDCErrorAttachment]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCErrorAttachment_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCErrorAttachment_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCErrorAttachment]'))
ALTER TABLE [web].[FDCErrorAttachment] CHECK CONSTRAINT [FK_FDCErrorAttachment_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCExportLogDetail_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCExportLogDetail]'))
ALTER TABLE [web].[FDCExportLogDetail]  WITH CHECK ADD  CONSTRAINT [FK_FDCExportLogDetail_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCExportLogDetail_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCExportLogDetail]'))
ALTER TABLE [web].[FDCExportLogDetail] CHECK CONSTRAINT [FK_FDCExportLogDetail_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayData_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayData]'))
ALTER TABLE [web].[FDCRelayData]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayData_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayData_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayData]'))
ALTER TABLE [web].[FDCRelayData] CHECK CONSTRAINT [FK_FDCRelayData_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayData_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayData]'))
ALTER TABLE [web].[FDCRelayData]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayData_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayData_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayData]'))
ALTER TABLE [web].[FDCRelayData] CHECK CONSTRAINT [FK_FDCRelayData_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayNominal_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayNominal]'))
ALTER TABLE [web].[FDCRelayNominal]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayNominal_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayNominal_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayNominal]'))
ALTER TABLE [web].[FDCRelayNominal] CHECK CONSTRAINT [FK_FDCRelayNominal_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayNominal_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayNominal]'))
ALTER TABLE [web].[FDCRelayNominal]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayNominal_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayNominal_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayNominal]'))
ALTER TABLE [web].[FDCRelayNominal] CHECK CONSTRAINT [FK_FDCRelayNominal_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayParameter_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayParameter]'))
ALTER TABLE [web].[FDCRelayParameter]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayParameter_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayParameter_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayParameter]'))
ALTER TABLE [web].[FDCRelayParameter] CHECK CONSTRAINT [FK_FDCRelayParameter_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayParameter_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayParameter]'))
ALTER TABLE [web].[FDCRelayParameter]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayParameter_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayParameter_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayParameter]'))
ALTER TABLE [web].[FDCRelayParameter] CHECK CONSTRAINT [FK_FDCRelayParameter_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayParameterValue_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayParameterValue]'))
ALTER TABLE [web].[FDCRelayParameterValue]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayParameterValue_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayParameterValue_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayParameterValue]'))
ALTER TABLE [web].[FDCRelayParameterValue] CHECK CONSTRAINT [FK_FDCRelayParameterValue_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayParameterValue_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayParameterValue]'))
ALTER TABLE [web].[FDCRelayParameterValue]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayParameterValue_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayParameterValue_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayParameterValue]'))
ALTER TABLE [web].[FDCRelayParameterValue] CHECK CONSTRAINT [FK_FDCRelayParameterValue_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayType_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayType]'))
ALTER TABLE [web].[FDCRelayType]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayType_FDCExportLog] FOREIGN KEY([FDCExportLogID])
REFERENCES [web].[FDCExportLog] ([FDCExportLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayType_FDCExportLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayType]'))
ALTER TABLE [web].[FDCRelayType] CHECK CONSTRAINT [FK_FDCRelayType_FDCExportLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayType_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayType]'))
ALTER TABLE [web].[FDCRelayType]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCRelayType_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCRelayType_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCRelayType]'))
ALTER TABLE [web].[FDCRelayType] CHECK CONSTRAINT [FK_FDCRelayType_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCSyncLogDetail_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCSyncLogDetail]'))
ALTER TABLE [web].[FDCSyncLogDetail]  WITH NOCHECK ADD  CONSTRAINT [FK_FDCSyncLogDetail_FDCSyncLog] FOREIGN KEY([FDCSyncLogID])
REFERENCES [web].[FDCSyncLog] ([FDCSyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_FDCSyncLogDetail_FDCSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[FDCSyncLogDetail]'))
ALTER TABLE [web].[FDCSyncLogDetail] CHECK CONSTRAINT [FK_FDCSyncLogDetail_FDCSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_MobileSyncLogDetail_MobileSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[MobileSyncLogDetail]'))
ALTER TABLE [web].[MobileSyncLogDetail]  WITH NOCHECK ADD  CONSTRAINT [FK_MobileSyncLogDetail_MobileSyncLog] FOREIGN KEY([SyncLogID])
REFERENCES [web].[MobileSyncLog] ([SyncLogID])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[web].[FK_MobileSyncLogDetail_MobileSyncLog]') AND parent_object_id = OBJECT_ID(N'[web].[MobileSyncLogDetail]'))
ALTER TABLE [web].[MobileSyncLogDetail] CHECK CONSTRAINT [FK_MobileSyncLogDetail_MobileSyncLog]
GO
IF NOT EXISTS (SELECT * FROM sys.fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'web', N'TABLE',N'ImageRecognitionSubmitResult', N'COLUMN',N'Processed'))
	EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'0 - Created; 
1 - Imported in IpsEnergy;' , @level0type=N'SCHEMA',@level0name=N'web', @level1type=N'TABLE',@level1name=N'ImageRecognitionSubmitResult', @level2type=N'COLUMN',@level2name=N'Processed'
GO
IF NOT EXISTS (SELECT * FROM sys.fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'web', N'TABLE',N'RelayParamTemp', N'COLUMN',N'SecNom'))
	EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Secondary Nominal Value' , @level0type=N'SCHEMA',@level0name=N'web', @level1type=N'TABLE',@level1name=N'RelayParamTemp', @level2type=N'COLUMN',@level2name=N'SecNom'
GO
IF NOT EXISTS (SELECT * FROM sys.fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'web', N'TABLE',N'RelayParamTemp', N'COLUMN',N'Actual'))
	EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Secondary Actual Value (Database reference regarding on-site value)' , @level0type=N'SCHEMA',@level0name=N'web', @level1type=N'TABLE',@level1name=N'RelayParamTemp', @level2type=N'COLUMN',@level2name=N'Actual'
GO
