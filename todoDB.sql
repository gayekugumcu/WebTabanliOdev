USE [master]
GO
CREATE DATABASE [todoDB];
GO
USE [todoDB]
GO
/****** Nesnesi: Table [dbo].[Gorevler] Betik Tarihi: 9.12.2026 17:31:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Gorevler](
	[GorevID] [int] IDENTITY(1,1) NOT NULL,
	[GorevAdi] [nvarchar](100) NOT NULL,
	[Aciklama] [nvarchar](500) NULL,
	[Durum] [bit] NOT NULL,
 CONSTRAINT [PK_Gorevler] PRIMARY KEY CLUSTERED 
(
	[GorevID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Gorevler] ON 

INSERT [dbo].[Gorevler] ([GorevID], [GorevAdi], [Aciklama], [Durum]) VALUES (4, N'Görsel Programlama Ödevi', N'MAUI projesini tamamla', 0)
INSERT [dbo].[Gorevler] ([GorevID], [GorevAdi], [Aciklama], [Durum]) VALUES (5, N'Web ödevini tamamla', N'To - Do List projesini tamamla', 1)
SET IDENTITY_INSERT [dbo].[Gorevler] OFF
GO
ALTER TABLE [dbo].[Gorevler] ADD  CONSTRAINT [DF_Gorevler_Durum]  DEFAULT ((0)) FOR [Durum]
GO
