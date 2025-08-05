USE [EMS]
GO

/****** Object:  Trigger [dbo].[reminder1]    Script Date: 05-08-2025 14:19:58 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TRIGGER [dbo].[reminder1]
ON [EMS].[dbo].[UserAudit]
AFTER  UPDATE
AS RAISERROR ('Can not update audit table', 16, 10);
GO

ALTER TABLE [dbo].[UserAudit] ENABLE TRIGGER [reminder1]
GO

