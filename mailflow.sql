USE [VisNetic MailFlow]
GO

/****** Object:  Table [dbo].[Tickets]    Script Date: 29/09/2025 18:15:31 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Tickets](
	[TicketID] [int] IDENTITY(1,1) NOT NULL,
	[TicketStateID] [int] NOT NULL,
	[TicketBoxID] [int] NOT NULL,
	[OwnerID] [int] NOT NULL,
	[Subject] [varchar](255) NOT NULL,
	[Contacts] [varchar](255) NOT NULL,
	[PriorityID] [int] NOT NULL,
	[DateCreated] [datetime] NULL,
	[OpenTimestamp] [datetime] NULL,
	[OpenMins] [int] NOT NULL,
	[AutoReplied] [bit] NOT NULL,
	[AgeAlerted] [bit] NOT NULL,
	[IsDeleted] [tinyint] NOT NULL,
	[DeletedTime] [datetime] NULL,
	[DeletedBy] [int] NOT NULL,
	[LockedTime] [datetime] NULL,
	[LockedBy] [int] NOT NULL,
	[UseTickler] [bit] NOT NULL,
	[TicklerDateToReopen] [datetime] NULL,
	[FolderID] [int] NOT NULL,
	[TicketCategoryID] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[TicketID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsTicketStateID]  DEFAULT ('0') FOR [TicketStateID]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsTicketBoxID]  DEFAULT ('0') FOR [TicketBoxID]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsOwnerID]  DEFAULT ('0') FOR [OwnerID]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsPriorityID]  DEFAULT ('0') FOR [PriorityID]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsOpenMins]  DEFAULT ('0') FOR [OpenMins]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsAutoReplied]  DEFAULT ('0') FOR [AutoReplied]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsAgeAlerted]  DEFAULT ('0') FOR [AgeAlerted]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsIsDeleted]  DEFAULT ('0') FOR [IsDeleted]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsDeletedBy]  DEFAULT ('0') FOR [DeletedBy]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsLockedBy]  DEFAULT ('0') FOR [LockedBy]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsUseTickler]  DEFAULT ('0') FOR [UseTickler]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsFolderID]  DEFAULT ('0') FOR [FolderID]
GO

ALTER TABLE [dbo].[Tickets] ADD  CONSTRAINT [DF_TicketsTicketCategoryID]  DEFAULT ('1') FOR [TicketCategoryID]
GO

ALTER TABLE [dbo].[Tickets]  WITH CHECK ADD  CONSTRAINT [FK_Priorities] FOREIGN KEY([PriorityID])
REFERENCES [dbo].[Priorities] ([PriorityID])
GO

ALTER TABLE [dbo].[Tickets] CHECK CONSTRAINT [FK_Priorities]
GO

ALTER TABLE [dbo].[Tickets]  WITH CHECK ADD  CONSTRAINT [FK_TicketBoxes] FOREIGN KEY([TicketBoxID])
REFERENCES [dbo].[TicketBoxes] ([TicketBoxID])
GO

ALTER TABLE [dbo].[Tickets] CHECK CONSTRAINT [FK_TicketBoxes]
GO

ALTER TABLE [dbo].[Tickets]  WITH CHECK ADD  CONSTRAINT [FK_TicketStates] FOREIGN KEY([TicketStateID])
REFERENCES [dbo].[TicketStates] ([TicketStateID])
GO

ALTER TABLE [dbo].[Tickets] CHECK CONSTRAINT [FK_TicketStates]
GO


USE [VisNetic MailFlow]
GO

/****** Object:  Table [dbo].[OutboundMessages]    Script Date: 29/09/2025 18:16:18 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[OutboundMessages](
	[OutboundMessageID] [int] IDENTITY(1,1) NOT NULL,
	[TicketID] [int] NOT NULL,
	[EmailFrom] [varchar](255) NOT NULL,
	[EmailPrimaryTo] [varchar](255) NOT NULL,
	[EmailDateTime] [datetime] NULL,
	[Subject] [varchar](255) NOT NULL,
	[MediaType] [varchar](125) NOT NULL,
	[MediaSubType] [varchar](125) NOT NULL,
	[DeletedBy] [int] NOT NULL,
	[DeletedTime] [datetime] NULL,
	[IsDeleted] [tinyint] NOT NULL,
	[AgentID] [int] NOT NULL,
	[ReplyToMsgID] [int] NOT NULL,
	[ReplyToIDIsInbound] [bit] NOT NULL,
	[OutboundMessageTypeID] [int] NOT NULL,
	[OutboundMessageStateID] [int] NOT NULL,
	[Body] [text] NOT NULL,
	[EmailTo] [text] NOT NULL,
	[EmailCc] [text] NOT NULL,
	[EmailBcc] [text] NOT NULL,
	[EmailReplyTo] [text] NOT NULL,
	[TicketBoxHeaderID] [int] NOT NULL,
	[TicketBoxFooterID] [int] NOT NULL,
	[PriorityID] [int] NOT NULL,
	[ArchiveID] [int] NOT NULL,
	[SignatureID] [int] NOT NULL,
	[OriginalTicketBoxID] [int] NOT NULL,
	[DraftCloseTicket] [tinyint] NOT NULL,
	[DraftRouteToMe] [tinyint] NOT NULL,
	[TicketCategoryID] [int] NOT NULL,
	[FooterLocation] [tinyint] NOT NULL,
	[ReadReceipt] [tinyint] NOT NULL,
	[DeliveryConfirmation] [tinyint] NOT NULL,
	[MultiMail] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[OutboundMessageID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesTicketID]  DEFAULT ('0') FOR [TicketID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesDeletedBy]  DEFAULT ('0') FOR [DeletedBy]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesIsDeleted]  DEFAULT ('0') FOR [IsDeleted]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesAgentID]  DEFAULT ('0') FOR [AgentID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesReplyToMsgID]  DEFAULT ('0') FOR [ReplyToMsgID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesReplyToIDIsInbound]  DEFAULT ('0') FOR [ReplyToIDIsInbound]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesOutboundMessageTypeID]  DEFAULT ('0') FOR [OutboundMessageTypeID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesOutboundMessageStateID]  DEFAULT ('0') FOR [OutboundMessageStateID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesTicketBoxHeaderID]  DEFAULT ('0') FOR [TicketBoxHeaderID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesTicketBoxFooterID]  DEFAULT ('0') FOR [TicketBoxFooterID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesPriorityID]  DEFAULT ('3') FOR [PriorityID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesArchiveID]  DEFAULT ('0') FOR [ArchiveID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesSignatureID]  DEFAULT ('0') FOR [SignatureID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesOriginalTicketBoxID]  DEFAULT ('0') FOR [OriginalTicketBoxID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesDraftCloseTicket]  DEFAULT ('0') FOR [DraftCloseTicket]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesDraftRouteToMe]  DEFAULT ('0') FOR [DraftRouteToMe]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesTicketCategoryID]  DEFAULT ('1') FOR [TicketCategoryID]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesFooterLocation]  DEFAULT ('0') FOR [FooterLocation]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesReadReceipt]  DEFAULT ('0') FOR [ReadReceipt]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesDeliveryConfirmation]  DEFAULT ('0') FOR [DeliveryConfirmation]
GO

ALTER TABLE [dbo].[OutboundMessages] ADD  CONSTRAINT [DF_OutboundMessagesMultiMail]  DEFAULT ('0') FOR [MultiMail]
GO

ALTER TABLE [dbo].[OutboundMessages]  WITH CHECK ADD  CONSTRAINT [FK_OutboundMessageStateID] FOREIGN KEY([OutboundMessageStateID])
REFERENCES [dbo].[OutboundMessageStates] ([OutboundMsgStateID])
GO

ALTER TABLE [dbo].[OutboundMessages] CHECK CONSTRAINT [FK_OutboundMessageStateID]
GO

ALTER TABLE [dbo].[OutboundMessages]  WITH CHECK ADD  CONSTRAINT [FK_OutboundMessageTypeID] FOREIGN KEY([OutboundMessageTypeID])
REFERENCES [dbo].[OutboundMessageTypes] ([OutboundMessageTypeID])
GO

ALTER TABLE [dbo].[OutboundMessages] CHECK CONSTRAINT [FK_OutboundMessageTypeID]
GO

USE [VisNetic MailFlow]
GO

/****** Object:  Table [dbo].[InboundMessages]    Script Date: 29/09/2025 18:17:03 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[InboundMessages](
	[InboundMessageID] [int] IDENTITY(1,1) NOT NULL,
	[TicketID] [int] NOT NULL,
	[EmailFrom] [varchar](255) NOT NULL,
	[EmailFromName] [varchar](128) NOT NULL,
	[EmailPrimaryTo] [varchar](255) NOT NULL,
	[EmailDateTime] [datetime] NULL,
	[DateReceived] [datetime] NULL,
	[Subject] [varchar](255) NOT NULL,
	[MediaType] [varchar](125) NOT NULL,
	[MediaSubType] [varchar](125) NOT NULL,
	[IsDeleted] [tinyint] NOT NULL,
	[DeletedBy] [int] NOT NULL,
	[DeletedTime] [datetime] NULL,
	[RoutingRuleID] [int] NOT NULL,
	[MessageSourceID] [int] NOT NULL,
	[VirusScanStateID] [int] NOT NULL,
	[ReplyToMsgID] [int] NOT NULL,
	[ReplyToIDIsInbound] [bit] NOT NULL,
	[VirusName] [varchar](125) NOT NULL,
	[Body] [text] NOT NULL,
	[PopHeaders] [text] NOT NULL,
	[EmailTo] [text] NOT NULL,
	[EmailCc] [text] NOT NULL,
	[EmailReplyTo] [text] NOT NULL,
	[ContactID] [int] NOT NULL,
	[PriorityID] [int] NOT NULL,
	[ArchiveID] [int] NOT NULL,
	[OriginalTicketBoxID] [int] NOT NULL,
	[OriginalOwnerID] [int] NOT NULL,
	[OriginalTicketCategoryID] [int] NOT NULL,
	[ReadReceipt] [tinyint] NOT NULL,
	[ReadReceiptTo] [varchar](255) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[InboundMessageID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesTicketID]  DEFAULT ('0') FOR [TicketID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesIsDeleted]  DEFAULT ('0') FOR [IsDeleted]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesDeletedBy]  DEFAULT ('0') FOR [DeletedBy]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesRoutingRuleID]  DEFAULT ('0') FOR [RoutingRuleID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesMessageSourceID]  DEFAULT ('0') FOR [MessageSourceID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesVirusScanStateID]  DEFAULT ('1') FOR [VirusScanStateID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesReplyToMsgID]  DEFAULT ('0') FOR [ReplyToMsgID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesReplyToIDIsInbound]  DEFAULT ('0') FOR [ReplyToIDIsInbound]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesVirusName]  DEFAULT ('') FOR [VirusName]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesContactID]  DEFAULT ('0') FOR [ContactID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesPriorityID]  DEFAULT ('3') FOR [PriorityID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesArchiveID]  DEFAULT ('0') FOR [ArchiveID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesOriginalTicketBoxID]  DEFAULT ('0') FOR [OriginalTicketBoxID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesOriginalOwnerID]  DEFAULT ('0') FOR [OriginalOwnerID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesOriginalTicketCategoryID]  DEFAULT ('1') FOR [OriginalTicketCategoryID]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesReadReceipt]  DEFAULT ('0') FOR [ReadReceipt]
GO

ALTER TABLE [dbo].[InboundMessages] ADD  CONSTRAINT [DF_InboundMessagesReadReceiptTo]  DEFAULT ('''') FOR [ReadReceiptTo]
GO



