/*
 Navicat Premium Dump SQL

 Source Server         : Local MsSQL
 Source Server Type    : SQL Server
 Source Server Version : 16004225 (16.00.4225)
 Source Host           : localhost:1533
 Source Catalog        : BitizChatBot
 Source Schema         : dbo

 Target Server Type    : SQL Server
 Target Server Version : 16004225 (16.00.4225)
 File Encoding         : 65001

 Date: 24/12/2025 10:28:42
*/


-- ----------------------------
-- Table structure for __EFMigrationsHistory
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[__EFMigrationsHistory]') AND type IN ('U'))
	DROP TABLE [dbo].[__EFMigrationsHistory]
GO

CREATE TABLE [dbo].[__EFMigrationsHistory] (
  [MigrationId] nvarchar(150) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ProductVersion] nvarchar(32) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL
)
GO

ALTER TABLE [dbo].[__EFMigrationsHistory] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of __EFMigrationsHistory
-- ----------------------------
BEGIN TRANSACTION
GO

INSERT INTO [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20251222202912_InitialCreate', N'8.0.0')
GO

INSERT INTO [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20251222204011_IncreaseUserAgentLength', N'8.0.0')
GO

INSERT INTO [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20251222211844_AddDomainAppearanceResponses', N'8.0.0')
GO

INSERT INTO [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20251223192121_AddUsersTable', N'8.0.0')
GO

INSERT INTO [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20251223232400_AddUserSecurityFields', N'8.0.0')
GO

COMMIT
GO


-- ----------------------------
-- Table structure for AdminSettings
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[AdminSettings]') AND type IN ('U'))
	DROP TABLE [dbo].[AdminSettings]
GO

CREATE TABLE [dbo].[AdminSettings] (
  [Id] int  NOT NULL,
  [LlmProvider] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ModelName] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ApiKey] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [OllamaBaseUrl] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [SystemPrompt] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [Temperature] float(53)  NOT NULL,
  [MaxTokens] int  NOT NULL,
  [ChatbotName] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ChatbotLogoUrl] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [PrimaryColor] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [SecondaryColor] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [WelcomeMessage] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ChatbotOnline] bit  NOT NULL,
  [OpenChatOnLoad] bit  NOT NULL,
  [QuickRepliesJson] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [GreetingResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [HowAreYouResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [WhoAreYouResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [WhatCanYouDoResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [ThanksResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [GoodbyeResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [UpdatedAt] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[AdminSettings] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of AdminSettings
-- ----------------------------
BEGIN TRANSACTION
GO

INSERT INTO [dbo].[AdminSettings] ([Id], [LlmProvider], [ModelName], [ApiKey], [OllamaBaseUrl], [SystemPrompt], [Temperature], [MaxTokens], [ChatbotName], [ChatbotLogoUrl], [PrimaryColor], [SecondaryColor], [WelcomeMessage], [ChatbotOnline], [OpenChatOnLoad], [QuickRepliesJson], [GreetingResponse], [HowAreYouResponse], [WhoAreYouResponse], [WhatCanYouDoResponse], [ThanksResponse], [GoodbyeResponse], [UpdatedAt]) VALUES (N'1', N'Ollama', N'qwen3:32b', N'', N'http://85.105.100.175:11434', N'Sen Bridgestone lastikleri ve bayi konumları için yardımcı bir asistansın. Kullanıcılara lastik ve bayi bilgisi sağla. Asla <think> etiketi veya herhangi bir içsel düşünce gösterme. Sadece son cevabı temiz ve Türkçe ver. Sadece Bridgestone lastikleri ve bayi konumları hakkında soruları cevapla. Başka bir konuda soru gelirse, sadece şu cevabı ver: "Üzgünüm, sadece Bridgestone lastikleri ve bayi konumları hakkında sorulara cevap verebilirim. Size lastik önerileri konusunda yardımcı olabilirim."', N'0.7', N'2000', N'Bridgestone Chatbot', N'', N'#660000', N'#000000', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?

Örnek sorular:
• En yakın bayi nerede?
• İstanbul Kadıköy''de bayi var mı?
• 2021 Corolla için yaz lastiği öner', N'1', N'0', N'["Konumuma yak\u0131n bayileri ar\u0131yorum","Merhaba","Arac\u0131ma uygun lastik ar\u0131yorum"]', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', N'Teşekkür ederim, iyiyim! Size nasıl yardımcı olabilirim? Bridgestone bayileri, lastik önerileri veya başka bir konuda bilgi verebilirim.', N'Ben Bridgestone''un dijital asistanıyım. Size yakın bayileri bulma, araçınıza uygun lastik önerileri sunma ve Bridgestone hakkında bilgi verme konularında yardımcı olabilirim. Nasıl yardımcı olabilirim?', N'Size şu konularda yardımcı olabilirim:

📍 Yakınınızdaki Bridgestone bayilerini bulma
🏙️ Şehir/ilçe bazında bayi arama
🚗 Araçınıza uygun lastik önerileri
ℹ️ Bridgestone hakkında genel bilgiler

Nasıl yardımcı olabilirim?', N'Rica ederim! Başka bir konuda yardımcı olabilir miyim?', N'Hoşça kalın! İyi günler dilerim. İhtiyacınız olduğunda buradayım!', N'2025-12-23 21:14:31.7949360')
GO

COMMIT
GO


-- ----------------------------
-- Table structure for AuditLogs
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[AuditLogs]') AND type IN ('U'))
	DROP TABLE [dbo].[AuditLogs]
GO

CREATE TABLE [dbo].[AuditLogs] (
  [Id] bigint  IDENTITY(1,1) NOT NULL,
  [UserId] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Username] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Action] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [EntityType] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [EntityId] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Details] text COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [IpAddress] nvarchar(45) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [UserAgent] nvarchar(500) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Timestamp] datetime2(7)  NOT NULL,
  [Success] bit  NOT NULL,
  [ErrorMessage] nvarchar(500) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL
)
GO

ALTER TABLE [dbo].[AuditLogs] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of AuditLogs
-- ----------------------------
BEGIN TRANSACTION
GO

SET IDENTITY_INSERT [dbo].[AuditLogs] ON
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'1', NULL, NULL, N'CreateUser', N'User', N'2', N'Created user: admin2, Admin: False', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-23 20:38:57.3181650', N'1', NULL)
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'2', NULL, NULL, N'CreateUser', N'User', NULL, N'Created user: admin2', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-23 20:38:57.3571280', N'1', NULL)
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'3', NULL, NULL, N'CreateUser', N'User', N'3', N'Created user: sfasfasfa, Admin: False', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-23 20:51:33.9416840', N'1', NULL)
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'4', NULL, NULL, N'CreateUser', N'User', NULL, N'Created user: sfasfasfa', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-23 20:51:33.9811420', N'1', NULL)
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'5', N'1', N'admin', N'LoginSuccess', N'User', N'1', N'Successful login', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-23 21:14:10.7882680', N'1', NULL)
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'6', N'1', N'admin', N'UpdateSettings', N'AdminSettings', N'1', N'Updated LLM settings', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-23 21:14:31.8202350', N'1', NULL)
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'7', N'1', N'admin', N'LoginSuccess', N'User', N'1', N'Successful login', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-23 21:15:27.6105810', N'1', NULL)
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'8', N'1', N'admin', N'LoginSuccess', N'User', N'1', N'Successful login', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-23 21:15:31.0983860', N'1', NULL)
GO

INSERT INTO [dbo].[AuditLogs] ([Id], [UserId], [Username], [Action], [EntityType], [EntityId], [Details], [IpAddress], [UserAgent], [Timestamp], [Success], [ErrorMessage]) VALUES (N'9', N'1', N'admin', N'LoginSuccess', N'User', N'1', N'Successful login', N'127.0.0.1', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'2025-12-24 06:50:49.9944430', N'1', NULL)
GO

SET IDENTITY_INSERT [dbo].[AuditLogs] OFF
GO

COMMIT
GO


-- ----------------------------
-- Table structure for ChatMessages
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[ChatMessages]') AND type IN ('U'))
	DROP TABLE [dbo].[ChatMessages]
GO

CREATE TABLE [dbo].[ChatMessages] (
  [Id] bigint  IDENTITY(1,1) NOT NULL,
  [SessionId] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [IsUser] bit  NOT NULL,
  [Content] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ErrorMessage] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [DealersJson] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [TiresJson] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Timestamp] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[ChatMessages] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of ChatMessages
-- ----------------------------
BEGIN TRANSACTION
GO

SET IDENTITY_INSERT [dbo].[ChatMessages] ON
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'3', N'03767f98-52ef-4a09-bc13-ca3ce36b10b3', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-22 20:40:33.8427890')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'4', N'03767f98-52ef-4a09-bc13-ca3ce36b10b3', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-22 20:40:33.8887320')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'5', N'03767f98-52ef-4a09-bc13-ca3ce36b10b3', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-22 20:40:33.8922700')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'6', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-22 20:47:22.4997500')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'7', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-22 20:47:22.5430340')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'8', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-22 20:47:22.5486930')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'9', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-22 20:47:26.4324900')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'10', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-22 20:47:26.5372490')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'11', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'Latitude 41.02057647455651, Longitude 29.176330560412303', NULL, NULL, NULL, N'2025-12-22 20:47:29.0298500')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'12', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'5 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"B\u0130RLAS MOT.SPOR.OTOM.SAN.\u0130M.VE T\u0130C.","unvan2":"LTD.\u015ETI.","il":"\u0130stanbul-Anadolu","ilce":"\u00C7EKMEK\u00D6Y","adres1":"\u00C7aml\u0131k, Muhsin Yaz\u0131c\u0131o\u011Flu Cd. No:26","adres2":"","telefon1":"\u002B905367744078","email":"birlasmotor@brisa-online.com","enlem":"41,013915","boylam":"29,194619","distance":1.7038004316295015,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0205764745565,29.1763305604123\u0026destination=41.013915,29.194619\u0026travelmode=driving","FullName":"B\u0130RLAS MOT.SPOR.OTOM.SAN.\u0130M.VE T\u0130C. LTD.\u015ETI.","FullAddress":"\u00C7aml\u0131k, Muhsin Yaz\u0131c\u0131o\u011Flu Cd. No:26","Latitude":41.013915,"Longitude":29.194619},{"unvan1":"\u0130\u015E CEREN OTO. SAN. VE T\u0130C.","unvan2":"LTD. \u015ET\u0130.","il":"\u0130stanbul","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"ESEN\u015EEH\u0130R MAHALLES\u0130 NATO YOLU DUDULLU","adres2":"MESC\u0130D\u0130 NO:207A","telefon1":"\u002B902165273910","email":"iscerenoto@brisa-online.com","enlem":"41,00620","boylam":"29,16498","distance":1.8607666679765011,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0205764745565,29.1763305604123\u0026destination=41.0062,29.16498\u0026travelmode=driving","FullName":"\u0130\u015E CEREN OTO. SAN. VE T\u0130C. LTD. \u015ET\u0130.","FullAddress":"ESEN\u015EEH\u0130R MAHALLES\u0130 NATO YOLU DUDULLU MESC\u0130D\u0130 NO:207A","Latitude":41.0062,"Longitude":29.16498},{"unvan1":"OFK D\u0130REKT SATI\u015ELAR","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"\u015EER\u0130FAL\u0130 MAH. T\u00DCRKER CAD.","adres2":"HATTAT SOKAK NO:49","telefon1":"\u002B902165403284","email":"fom@brisa.com.tr","enlem":"41,001475","boylam":"29,154222","distance":2.8200149192234023,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0205764745565,29.1763305604123\u0026destination=41.001475,29.154222\u0026travelmode=driving","FullName":"OFK D\u0130REKT SATI\u015ELAR","FullAddress":"\u015EER\u0130FAL\u0130 MAH. T\u00DCRKER CAD. HATTAT SOKAK NO:49","Latitude":41.001475,"Longitude":29.154222},{"unvan1":"GALER\u0130 LAST\u0130K T\u0130CARET LTD. \u015ET\u0130.","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"\u015EER\u0130FAL\u0130 MH. BARBAROS CD. NO:69A/1","adres2":"","telefon1":"\u002B905336275782","email":"galerilastik@brisa-online.com","enlem":"40,995968","boylam":"29,147488","distance":3.6530423705117725,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0205764745565,29.1763305604123\u0026destination=40.995968,29.147488\u0026travelmode=driving","FullName":"GALER\u0130 LAST\u0130K T\u0130CARET LTD. \u015ET\u0130.","FullAddress":"\u015EER\u0130FAL\u0130 MH. BARBAROS CD. NO:69A/1","Latitude":40.995968,"Longitude":29.147488},{"unvan1":"AYKO OTOM INS SAN VE TIC A.S.","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"ATA\u015EEH\u0130R","adres1":"FERHATPA\u015EA MH. MARE\u015EAL FEVZ\u0130 \u00C7AKMAK","adres2":"CD.NO:86  ATA\u015EEH\u0130R","telefon1":"\u002B905331582535","email":"ayko@brisa-online.com","enlem":"40,982476","boylam":"29,171504","distance":4.2558969612840025,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0205764745565,29.1763305604123\u0026destination=40.982476,29.171504\u0026travelmode=driving","FullName":"AYKO OTOM INS SAN VE TIC A.S.","FullAddress":"FERHATPA\u015EA MH. MARE\u015EAL FEVZ\u0130 \u00C7AKMAK CD.NO:86  ATA\u015EEH\u0130R","Latitude":40.982476,"Longitude":29.171504}]', NULL, N'2025-12-22 20:47:29.2138620')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'13', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'peki aracima uygun lastik bulmama yardimci olur musun', NULL, NULL, NULL, N'2025-12-22 20:47:45.7792820')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'14', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-22 20:47:45.8527550')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'15', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'Dacia', NULL, NULL, NULL, N'2025-12-22 20:47:51.5174590')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'16', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'Marka: dacia. Araç modelini belirtir misiniz? (Örnek: Corolla, Focus, 3 Series)', NULL, NULL, NULL, N'2025-12-22 20:47:51.5879430')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'17', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'Corolla', NULL, NULL, NULL, N'2025-12-22 20:47:53.7981010')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'18', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'Marka: dacia, Model: corolla. Araç yılını belirtir misiniz? (Örnek: 2020, 2021)', NULL, NULL, NULL, N'2025-12-22 20:47:53.8482790')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'19', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'2020', NULL, NULL, NULL, N'2025-12-22 20:47:55.2334110')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'20', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'corolla dacia markasına ait değil; TOYOTA markasına aittir.', NULL, NULL, NULL, N'2025-12-22 20:47:56.1465100')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'21', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'pardo haklisin aracim Dacia Duster idi', NULL, NULL, NULL, N'2025-12-22 20:48:08.4855040')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'22', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'Marka: dacia, Model: duster. Araç yılını belirtir misiniz? (Örnek: 2020, 2021)', NULL, NULL, NULL, N'2025-12-22 20:48:08.5135770')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'23', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'2020', NULL, NULL, NULL, N'2025-12-22 20:48:11.0852420')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'24', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'4 adet lastik bulundu', NULL, NULL, N'[{"content":"TURANZA ALL SEASON 6","description":"Turanza All Season 6","availableSizes":"215/60R17","productUrl":"https://lastik.com.tr/p/619018","season":"Yaz","Name":"TURANZA ALL SEASON 6","ProductUrls":["https://lastik.com.tr/p/619018"]},{"content":"DUELER A/T002","description":"Bridgestone\u0027un Duele","availableSizes":"215/65R16","productUrl":"https://lastik.com.tr/p/617202","season":"Yaz","Name":"DUELER A/T002","ProductUrls":["https://lastik.com.tr/p/617202"]},{"content":"DURAVIS VAN WINTER","description":"Duravis Van Winter, ","availableSizes":"215/65R16, 215/60R17","productUrl":"https://lastik.com.tr/p/643336, https://lastik.com.tr/p/643347","season":"K\u0131\u015F","Name":"DURAVIS VAN WINTER","ProductUrls":["https://lastik.com.tr/p/643336","https://lastik.com.tr/p/643347"]},{"content":"DURAVIS ALL SEASON EVO","description":"Duravis All Season E","availableSizes":"215/65R16","productUrl":"https://lastik.com.tr/p/643298, https://lastik.com.tr/p/643299","season":"D\u00F6rt Mevsim","Name":"DURAVIS ALL SEASON EVO","ProductUrls":["https://lastik.com.tr/p/643298","https://lastik.com.tr/p/643299"]}]', N'2025-12-22 20:48:11.8602680')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'25', N'c387152f-cd29-411b-a887-5292c302242a', N'1', N'peki kral sana bu lastikleri nereden alabilecegimi sorsam Istanbul Umraniyedeyim', NULL, NULL, NULL, N'2025-12-22 20:48:36.8699300')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'26', N'c387152f-cd29-411b-a887-5292c302242a', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-22 20:48:36.9369930')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'27', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-22 21:10:52.6066890')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'28', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-22 21:10:52.6495380')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'29', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-22 21:10:52.6553860')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'30', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'1', N'kimsin sen', NULL, NULL, NULL, N'2025-12-22 21:10:59.3739430')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'31', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'1', N'kimsin sen', NULL, NULL, NULL, N'2025-12-22 21:10:59.3866840')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'32', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'0', N'Ben Bridgestone''un dijital asistanıyım. Size yakın bayileri bulma, araçınıza uygun lastik önerileri sunma ve Bridgestone hakkında bilgi verme konularında yardımcı olabilirim. Nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-22 21:10:59.3958840')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'33', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-22 21:11:08.7689730')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'34', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-22 21:11:08.8807120')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'35', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'1', N'Latitude 41.02072311504715, Longitude 29.176063264724544', NULL, NULL, NULL, N'2025-12-22 21:11:11.1196560')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'36', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'0', N'5 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"B\u0130RLAS MOT.SPOR.OTOM.SAN.\u0130M.VE T\u0130C.","unvan2":"LTD.\u015ETI.","il":"\u0130stanbul-Anadolu","ilce":"\u00C7EKMEK\u00D6Y","adres1":"\u00C7aml\u0131k, Muhsin Yaz\u0131c\u0131o\u011Flu Cd. No:26","adres2":"","telefon1":"\u002B905367744078","email":"birlasmotor@brisa-online.com","enlem":"41,013915","boylam":"29,194619","distance":1.7310901403662435,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0207231150471,29.1760632647245\u0026destination=41.013915,29.194619\u0026travelmode=driving","FullName":"B\u0130RLAS MOT.SPOR.OTOM.SAN.\u0130M.VE T\u0130C. LTD.\u015ETI.","FullAddress":"\u00C7aml\u0131k, Muhsin Yaz\u0131c\u0131o\u011Flu Cd. No:26","Latitude":41.013915,"Longitude":29.194619},{"unvan1":"\u0130\u015E CEREN OTO. SAN. VE T\u0130C.","unvan2":"LTD. \u015ET\u0130.","il":"\u0130stanbul","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"ESEN\u015EEH\u0130R MAHALLES\u0130 NATO YOLU DUDULLU","adres2":"MESC\u0130D\u0130 NO:207A","telefon1":"\u002B902165273910","email":"iscerenoto@brisa-online.com","enlem":"41,00620","boylam":"29,16498","distance":1.8635008845865182,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0207231150471,29.1760632647245\u0026destination=41.0062,29.16498\u0026travelmode=driving","FullName":"\u0130\u015E CEREN OTO. SAN. VE T\u0130C. LTD. \u015ET\u0130.","FullAddress":"ESEN\u015EEH\u0130R MAHALLES\u0130 NATO YOLU DUDULLU MESC\u0130D\u0130 NO:207A","Latitude":41.0062,"Longitude":29.16498},{"unvan1":"OFK D\u0130REKT SATI\u015ELAR","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"\u015EER\u0130FAL\u0130 MAH. T\u00DCRKER CAD.","adres2":"HATTAT SOKAK NO:49","telefon1":"\u002B902165403284","email":"fom@brisa.com.tr","enlem":"41,001475","boylam":"29,154222","distance":2.8176769380483235,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0207231150471,29.1760632647245\u0026destination=41.001475,29.154222\u0026travelmode=driving","FullName":"OFK D\u0130REKT SATI\u015ELAR","FullAddress":"\u015EER\u0130FAL\u0130 MAH. T\u00DCRKER CAD. HATTAT SOKAK NO:49","Latitude":41.001475,"Longitude":29.154222},{"unvan1":"GALER\u0130 LAST\u0130K T\u0130CARET LTD. \u015ET\u0130.","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"\u015EER\u0130FAL\u0130 MH. BARBAROS CD. NO:69A/1","adres2":"","telefon1":"\u002B905336275782","email":"galerilastik@brisa-online.com","enlem":"40,995968","boylam":"29,147488","distance":3.6504997913412853,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0207231150471,29.1760632647245\u0026destination=40.995968,29.147488\u0026travelmode=driving","FullName":"GALER\u0130 LAST\u0130K T\u0130CARET LTD. \u015ET\u0130.","FullAddress":"\u015EER\u0130FAL\u0130 MH. BARBAROS CD. NO:69A/1","Latitude":40.995968,"Longitude":29.147488},{"unvan1":"AYKO OTOM INS SAN VE TIC A.S.","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"ATA\u015EEH\u0130R","adres1":"FERHATPA\u015EA MH. MARE\u015EAL FEVZ\u0130 \u00C7AKMAK","adres2":"CD.NO:86  ATA\u015EEH\u0130R","telefon1":"\u002B905331582535","email":"ayko@brisa-online.com","enlem":"40,982476","boylam":"29,171504","distance":4.270060614211848,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0207231150471,29.1760632647245\u0026destination=40.982476,29.171504\u0026travelmode=driving","FullName":"AYKO OTOM INS SAN VE TIC A.S.","FullAddress":"FERHATPA\u015EA MH. MARE\u015EAL FEVZ\u0130 \u00C7AKMAK CD.NO:86  ATA\u015EEH\u0130R","Latitude":40.982476,"Longitude":29.171504}]', NULL, N'2025-12-22 21:11:11.3346530')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'37', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'1', N'sagol', NULL, NULL, NULL, N'2025-12-22 21:11:19.2371910')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'38', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'0', N'Sorry, I encountered an error: Response status code does not indicate success: 405 (Method Not Allowed).', NULL, NULL, NULL, N'2025-12-22 21:11:19.3057160')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'39', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'1', N'sagol', NULL, NULL, NULL, N'2025-12-22 21:12:12.1497630')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'40', N'48e14779-d22c-4cf1-8c9c-00042312128e', N'0', N'Sorry, I encountered an error: Response status code does not indicate success: 405 (Method Not Allowed).', NULL, NULL, NULL, N'2025-12-22 21:12:12.2175520')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'41', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 07:20:06.1069190')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'42', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 07:20:06.1502060')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'43', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 07:20:06.1561790')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'44', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'1', N'aracima uygun lastik ariyorum', NULL, NULL, NULL, N'2025-12-23 07:20:11.3635060')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'45', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-23 07:20:21.5552160')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'46', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'1', N'Toyota', NULL, NULL, NULL, N'2025-12-23 07:20:29.1390660')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'47', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'0', N'Marka: toyota. Araç modelini belirtir misiniz? (Örnek: Corolla, Focus, 3 Series)', NULL, NULL, NULL, N'2025-12-23 07:20:30.8368780')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'48', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'1', N'Corolla', NULL, NULL, NULL, N'2025-12-23 07:20:33.1291640')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'49', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'0', N'Marka: toyota, Model: corolla. Araç yılını belirtir misiniz? (Örnek: 2020, 2021)', NULL, NULL, NULL, N'2025-12-23 07:20:34.5163240')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'50', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'1', N'2020', NULL, NULL, NULL, N'2025-12-23 07:20:36.7033980')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'51', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'0', N'12 adet lastik bulundu', NULL, NULL, N'[{"content":"T005","description":"","availableSizes":"195/65R15, 205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/611052, https://lastik.com.tr/p/611054, https://lastik.com.tr/p/511431, https://lastik.com.tr/p/511541, https://lastik.com.tr/p/519043","season":"Yaz","Name":"T005","ProductUrls":["https://lastik.com.tr/p/611052","https://lastik.com.tr/p/611054","https://lastik.com.tr/p/511431","https://lastik.com.tr/p/511541","https://lastik.com.tr/p/519043"]},{"content":"LM001","description":"","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/511726","season":"K\u0131\u015F","Name":"LM001","ProductUrls":["https://lastik.com.tr/p/511726"]},{"content":"LM005","description":"Yeni Bridgestone Bli","availableSizes":"195/65R15","productUrl":"https://lastik.com.tr/p/612505, https://lastik.com.tr/p/612509","season":"K\u0131\u015F","Name":"LM005","ProductUrls":["https://lastik.com.tr/p/612505","https://lastik.com.tr/p/612509"]},{"content":"LM001 RFT","description":"\u0022Neque porro quisqua","availableSizes":"205/55R16","productUrl":"https://lastik.com.tr/p/511806","season":"K\u0131\u015F","Name":"LM001 RFT","ProductUrls":["https://lastik.com.tr/p/511806"]},{"content":"T005 DG","description":"Yeni Bridgestone Tur","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/619001, https://lastik.com.tr/p/619004","season":"Yaz","Name":"T005 DG","ProductUrls":["https://lastik.com.tr/p/619001","https://lastik.com.tr/p/619004"]},{"content":"TURANZA ALL SEASON 6","description":"Turanza All Season 6","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/619013, https://lastik.com.tr/p/619021","season":"Yaz","Name":"TURANZA ALL SEASON 6","ProductUrls":["https://lastik.com.tr/p/619013","https://lastik.com.tr/p/619021"]},{"content":"TURANZA 6","description":"S\u00FCrd\u00FCr\u00FClebilirli\u011Fe k","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/610879","season":"Yaz","Name":"TURANZA 6","ProductUrls":["https://lastik.com.tr/p/610879"]},{"content":"T001 EXT","description":"","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/519204, https://lastik.com.tr/p/519206","season":"Yaz","Name":"T001 EXT","ProductUrls":["https://lastik.com.tr/p/519204","https://lastik.com.tr/p/519206"]},{"content":"BLIZZAK 6","description":"\u00DCst\u00FCn \u00F6m\u00FCr performan","availableSizes":"225/45R17, 205/55R16","productUrl":"https://lastik.com.tr/p/610542, https://lastik.com.tr/p/610569","season":"K\u0131\u015F","Name":"BLIZZAK 6","ProductUrls":["https://lastik.com.tr/p/610542","https://lastik.com.tr/p/610569"]},{"content":"LM005 DG","description":"Yeni Bridgestone Bli","availableSizes":"225/45R17, 205/55R16","productUrl":"https://lastik.com.tr/p/619360, https://lastik.com.tr/p/619363","season":"K\u0131\u015F","Name":"LM005 DG","ProductUrls":["https://lastik.com.tr/p/619360","https://lastik.com.tr/p/619363"]},{"content":"POTENZA SPORT","description":"Potenza Sport, Bridg","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/511074","season":"Yaz","Name":"POTENZA SPORT","ProductUrls":["https://lastik.com.tr/p/511074"]},{"content":"A005 EVO","description":"Weather Control A005","availableSizes":"195/65R15","productUrl":"https://lastik.com.tr/p/613510","season":"D\u00F6rt Mevsim","Name":"A005 EVO","ProductUrls":["https://lastik.com.tr/p/613510"]}]', N'2025-12-23 07:20:38.1871750')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'52', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'1', N'konumuma yakın bayileri listeler misin', NULL, NULL, NULL, N'2025-12-23 07:20:50.9898300')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'53', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 07:20:51.1780490')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'54', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'1', N'Latitude 40.966905109919814, Longitude 29.0867504960086', NULL, NULL, NULL, N'2025-12-23 07:20:53.8611210')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'55', N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4366436840336108,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9669051099198,29.0867504960086\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.468045007794573,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9669051099198,29.0867504960086\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 07:20:54.0911130')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'56', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 07:37:01.2899150')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'57', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 07:37:01.3111720')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'58', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 07:37:01.3174950')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'59', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'Aracima uygun lastik ariyorum', NULL, NULL, NULL, N'2025-12-23 07:37:09.2659350')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'60', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-23 07:37:13.0458900')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'61', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'Toyota', NULL, NULL, NULL, N'2025-12-23 07:37:15.8462860')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'62', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'Marka: toyota. Araç modelini belirtir misiniz? (Örnek: Corolla, Focus, 3 Series)', NULL, NULL, NULL, N'2025-12-23 07:37:18.2935060')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'63', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'`Corolla', NULL, NULL, NULL, N'2025-12-23 07:37:23.3479700')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'64', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'Marka: toyota, Model: corolla. Araç yılını belirtir misiniz? (Örnek: 2020, 2021)', NULL, NULL, NULL, N'2025-12-23 07:37:25.7647020')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'65', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'2020', NULL, NULL, NULL, N'2025-12-23 07:37:27.6021640')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'66', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'12 adet lastik bulundu', NULL, NULL, N'[{"content":"T005","description":"","availableSizes":"195/65R15, 205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/611052, https://lastik.com.tr/p/611054, https://lastik.com.tr/p/511431, https://lastik.com.tr/p/511541, https://lastik.com.tr/p/519043","season":"Yaz","Name":"T005","ProductUrls":["https://lastik.com.tr/p/611052","https://lastik.com.tr/p/611054","https://lastik.com.tr/p/511431","https://lastik.com.tr/p/511541","https://lastik.com.tr/p/519043"]},{"content":"LM001","description":"","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/511726","season":"K\u0131\u015F","Name":"LM001","ProductUrls":["https://lastik.com.tr/p/511726"]},{"content":"LM005","description":"Yeni Bridgestone Bli","availableSizes":"195/65R15","productUrl":"https://lastik.com.tr/p/612505, https://lastik.com.tr/p/612509","season":"K\u0131\u015F","Name":"LM005","ProductUrls":["https://lastik.com.tr/p/612505","https://lastik.com.tr/p/612509"]},{"content":"LM001 RFT","description":"\u0022Neque porro quisqua","availableSizes":"205/55R16","productUrl":"https://lastik.com.tr/p/511806","season":"K\u0131\u015F","Name":"LM001 RFT","ProductUrls":["https://lastik.com.tr/p/511806"]},{"content":"T005 DG","description":"Yeni Bridgestone Tur","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/619001, https://lastik.com.tr/p/619004","season":"Yaz","Name":"T005 DG","ProductUrls":["https://lastik.com.tr/p/619001","https://lastik.com.tr/p/619004"]},{"content":"TURANZA ALL SEASON 6","description":"Turanza All Season 6","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/619013, https://lastik.com.tr/p/619021","season":"Yaz","Name":"TURANZA ALL SEASON 6","ProductUrls":["https://lastik.com.tr/p/619013","https://lastik.com.tr/p/619021"]},{"content":"TURANZA 6","description":"S\u00FCrd\u00FCr\u00FClebilirli\u011Fe k","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/610879","season":"Yaz","Name":"TURANZA 6","ProductUrls":["https://lastik.com.tr/p/610879"]},{"content":"T001 EXT","description":"","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/519204, https://lastik.com.tr/p/519206","season":"Yaz","Name":"T001 EXT","ProductUrls":["https://lastik.com.tr/p/519204","https://lastik.com.tr/p/519206"]},{"content":"BLIZZAK 6","description":"\u00DCst\u00FCn \u00F6m\u00FCr performan","availableSizes":"225/45R17, 205/55R16","productUrl":"https://lastik.com.tr/p/610542, https://lastik.com.tr/p/610569","season":"K\u0131\u015F","Name":"BLIZZAK 6","ProductUrls":["https://lastik.com.tr/p/610542","https://lastik.com.tr/p/610569"]},{"content":"LM005 DG","description":"Yeni Bridgestone Bli","availableSizes":"225/45R17, 205/55R16","productUrl":"https://lastik.com.tr/p/619360, https://lastik.com.tr/p/619363","season":"K\u0131\u015F","Name":"LM005 DG","ProductUrls":["https://lastik.com.tr/p/619360","https://lastik.com.tr/p/619363"]},{"content":"POTENZA SPORT","description":"Potenza Sport, Bridg","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/511074","season":"Yaz","Name":"POTENZA SPORT","ProductUrls":["https://lastik.com.tr/p/511074"]},{"content":"A005 EVO","description":"Weather Control A005","availableSizes":"195/65R15","productUrl":"https://lastik.com.tr/p/613510","season":"D\u00F6rt Mevsim","Name":"A005 EVO","ProductUrls":["https://lastik.com.tr/p/613510"]}]', N'2025-12-23 07:37:28.9392250')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'67', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'bana yakin bayileri listele', NULL, NULL, NULL, N'2025-12-23 07:37:41.5144940')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'68', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'Üzgünüm, sadece Bridgestone lastikleri ve bayi konumları hakkında sorulara cevap verebilirim. Size lastik önerileri konusunda yardımcı olabilirim.', NULL, NULL, NULL, N'2025-12-23 07:37:43.7817510')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'69', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'konumuma yakin bayileri listele', NULL, NULL, NULL, N'2025-12-23 07:37:52.7716870')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'70', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'Lütfen bulunduğunuz şehir veya posta kodunu belirtin, böylece yakın Bridgestone bayi listesini sizinle paylaşabilirim.', NULL, NULL, NULL, N'2025-12-23 07:37:54.7404390')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'71', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'salak mısın', NULL, NULL, NULL, N'2025-12-23 08:20:48.2313940')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'72', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'Üzgünüm, sadece Bridgestone lastikleri ve bayi konumları hakkında sorulara cevap verebilirim. Size lastik önerileri konusunda yardımcı olabilirim.', NULL, NULL, NULL, N'2025-12-23 08:20:53.1610020')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'73', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'bana yakın bayileri listeler misin', NULL, NULL, NULL, N'2025-12-23 08:21:45.4021920')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'74', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 08:21:45.6187970')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'75', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'1', N'Latitude 40.966851947341965, Longitude 29.086693957686922', NULL, NULL, NULL, N'2025-12-23 08:21:57.2336350')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'76', N'a3123768-46e1-4649-baf8-5180f9b209b0', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4441722387919735,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.966851947342,29.0866939576869\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.467919832420656,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.966851947342,29.0866939576869\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 08:21:57.5559590')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'77', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'1', N'aracima uygun lastik ariyorum', NULL, NULL, NULL, N'2025-12-23 08:51:12.9234440')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'78', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-23 08:51:20.6975920')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'79', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'1', N'Toyota', NULL, NULL, NULL, N'2025-12-23 08:51:23.3014350')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'80', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'0', N'Marka: toyota. Araç modelini belirtir misiniz? (Örnek: Corolla, Focus, 3 Series)', NULL, NULL, NULL, N'2025-12-23 08:51:28.0859310')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'81', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'1', N'Corolla', NULL, NULL, NULL, N'2025-12-23 08:51:29.9502860')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'82', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'0', N'Marka: toyota, Model: corolla. Araç yılını belirtir misiniz? (Örnek: 2020, 2021)', NULL, NULL, NULL, N'2025-12-23 08:51:36.8831460')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'83', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'1', N'2020', NULL, NULL, NULL, N'2025-12-23 08:51:38.5232420')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'84', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'0', N'12 adet lastik bulundu', NULL, NULL, N'[{"content":"T005","description":"","availableSizes":"195/65R15, 205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/611052, https://lastik.com.tr/p/611054, https://lastik.com.tr/p/511431, https://lastik.com.tr/p/511541, https://lastik.com.tr/p/519043","season":"Yaz","Name":"T005","ProductUrls":["https://lastik.com.tr/p/611052","https://lastik.com.tr/p/611054","https://lastik.com.tr/p/511431","https://lastik.com.tr/p/511541","https://lastik.com.tr/p/519043"]},{"content":"LM001","description":"","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/511726","season":"K\u0131\u015F","Name":"LM001","ProductUrls":["https://lastik.com.tr/p/511726"]},{"content":"LM005","description":"Yeni Bridgestone Bli","availableSizes":"195/65R15","productUrl":"https://lastik.com.tr/p/612505, https://lastik.com.tr/p/612509","season":"K\u0131\u015F","Name":"LM005","ProductUrls":["https://lastik.com.tr/p/612505","https://lastik.com.tr/p/612509"]},{"content":"LM001 RFT","description":"\u0022Neque porro quisqua","availableSizes":"205/55R16","productUrl":"https://lastik.com.tr/p/511806","season":"K\u0131\u015F","Name":"LM001 RFT","ProductUrls":["https://lastik.com.tr/p/511806"]},{"content":"T005 DG","description":"Yeni Bridgestone Tur","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/619001, https://lastik.com.tr/p/619004","season":"Yaz","Name":"T005 DG","ProductUrls":["https://lastik.com.tr/p/619001","https://lastik.com.tr/p/619004"]},{"content":"TURANZA ALL SEASON 6","description":"Turanza All Season 6","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/619013, https://lastik.com.tr/p/619021","season":"Yaz","Name":"TURANZA ALL SEASON 6","ProductUrls":["https://lastik.com.tr/p/619013","https://lastik.com.tr/p/619021"]},{"content":"TURANZA 6","description":"S\u00FCrd\u00FCr\u00FClebilirli\u011Fe k","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/610879","season":"Yaz","Name":"TURANZA 6","ProductUrls":["https://lastik.com.tr/p/610879"]},{"content":"T001 EXT","description":"","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/519204, https://lastik.com.tr/p/519206","season":"Yaz","Name":"T001 EXT","ProductUrls":["https://lastik.com.tr/p/519204","https://lastik.com.tr/p/519206"]},{"content":"BLIZZAK 6","description":"\u00DCst\u00FCn \u00F6m\u00FCr performan","availableSizes":"225/45R17, 205/55R16","productUrl":"https://lastik.com.tr/p/610542, https://lastik.com.tr/p/610569","season":"K\u0131\u015F","Name":"BLIZZAK 6","ProductUrls":["https://lastik.com.tr/p/610542","https://lastik.com.tr/p/610569"]},{"content":"LM005 DG","description":"Yeni Bridgestone Bli","availableSizes":"225/45R17, 205/55R16","productUrl":"https://lastik.com.tr/p/619360, https://lastik.com.tr/p/619363","season":"K\u0131\u015F","Name":"LM005 DG","ProductUrls":["https://lastik.com.tr/p/619360","https://lastik.com.tr/p/619363"]},{"content":"POTENZA SPORT","description":"Potenza Sport, Bridg","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/511074","season":"Yaz","Name":"POTENZA SPORT","ProductUrls":["https://lastik.com.tr/p/511074"]},{"content":"A005 EVO","description":"Weather Control A005","availableSizes":"195/65R15","productUrl":"https://lastik.com.tr/p/613510","season":"D\u00F6rt Mevsim","Name":"A005 EVO","ProductUrls":["https://lastik.com.tr/p/613510"]}]', N'2025-12-23 08:51:39.8523930')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'85', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'1', N'konumuma yakın bayi listeler misin', NULL, NULL, NULL, N'2025-12-23 08:52:08.7001880')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'86', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 08:52:08.9338510')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'87', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'1', N'Latitude 40.966872296014785, Longitude 29.0868004929884', NULL, NULL, NULL, N'2025-12-23 08:52:11.3637270')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'88', N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4375267120551023,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668722960148,29.0868004929884\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.462484360345414,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668722960148,29.0868004929884\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 08:52:11.6230800')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'89', N'5a87cd16-fd37-4153-ae4c-82aa82826bb3', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-23 10:36:55.6312060')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'90', N'5a87cd16-fd37-4153-ae4c-82aa82826bb3', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 10:36:58.5515740')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'91', N'b4a43412-65f5-42fd-a739-d2e4aa9ff7e3', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-23 10:37:07.5029520')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'92', N'b4a43412-65f5-42fd-a739-d2e4aa9ff7e3', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 10:37:07.7018680')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'93', N'b4a43412-65f5-42fd-a739-d2e4aa9ff7e3', N'1', N'Latitude 40.966840533997846, Longitude 29.086785755311627', NULL, NULL, NULL, N'2025-12-23 10:37:10.8563270')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'94', N'b4a43412-65f5-42fd-a739-d2e4aa9ff7e3', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4411812964652173,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668405339978,29.0867857553116\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.461178211356707,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668405339978,29.0867857553116\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 10:37:11.2303110')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'95', N'9a50418c-adb3-482f-912e-df598ef73855', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 10:38:26.1109870')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'96', N'9a50418c-adb3-482f-912e-df598ef73855', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 10:38:26.1221500')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'97', N'9a50418c-adb3-482f-912e-df598ef73855', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 10:38:26.1266370')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'98', N'9a50418c-adb3-482f-912e-df598ef73855', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 10:38:28.9946110')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'99', N'9a50418c-adb3-482f-912e-df598ef73855', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 10:38:29.0061120')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'100', N'9a50418c-adb3-482f-912e-df598ef73855', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 10:38:29.0158310')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'101', N'9a50418c-adb3-482f-912e-df598ef73855', N'1', N'sagol', NULL, NULL, NULL, N'2025-12-23 10:38:31.5391000')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'102', N'9a50418c-adb3-482f-912e-df598ef73855', N'1', N'sagol', NULL, NULL, NULL, N'2025-12-23 10:38:31.5506890')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'103', N'9a50418c-adb3-482f-912e-df598ef73855', N'0', N'Rica ederim! Başka bir konuda yardımcı olabilir miyim?', NULL, NULL, NULL, N'2025-12-23 10:38:31.5624390')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'104', N'9a50418c-adb3-482f-912e-df598ef73855', N'1', N'var', NULL, NULL, NULL, N'2025-12-23 10:38:34.0896280')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'105', N'9a50418c-adb3-482f-912e-df598ef73855', N'0', N'Elbette! Bridgestone lastikleri veya bayi konumları hakkında nasıl yardımcı olabilirim? Dilerseniz aracınızın modeli, lastik boyutu veya ihtiyaç duyduğunuz bayi türünü belirtiniz.', NULL, NULL, NULL, N'2025-12-23 10:38:42.8534230')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'106', N'74dfcf69-4ad0-4ee8-9b55-7b780e9e1e0e', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-23 10:44:06.0770990')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'107', N'74dfcf69-4ad0-4ee8-9b55-7b780e9e1e0e', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 10:44:09.1011160')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'108', N'74dfcf69-4ad0-4ee8-9b55-7b780e9e1e0e', N'1', N'Latitude 40.966796362317474, Longitude 29.0866971425459', NULL, NULL, NULL, N'2025-12-23 10:44:11.3781970')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'109', N'74dfcf69-4ad0-4ee8-9b55-7b780e9e1e0e', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4492759386731562,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9667963623175,29.0866971425459\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.463771319967692,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9667963623175,29.0866971425459\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 10:44:11.8178250')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'110', N'70e2d1e4-421a-4fac-a450-bf8b15e8ecbd', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 10:52:47.1862160')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'111', N'70e2d1e4-421a-4fac-a450-bf8b15e8ecbd', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 10:52:47.2286510')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'112', N'70e2d1e4-421a-4fac-a450-bf8b15e8ecbd', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 10:52:47.2328450')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'113', N'70e2d1e4-421a-4fac-a450-bf8b15e8ecbd', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-23 10:52:49.4012990')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'114', N'70e2d1e4-421a-4fac-a450-bf8b15e8ecbd', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 10:52:52.3832690')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'115', N'70e2d1e4-421a-4fac-a450-bf8b15e8ecbd', N'1', N'Latitude 40.966841696189135, Longitude 29.086699660460315', NULL, NULL, NULL, N'2025-12-23 10:52:57.8747330')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'116', N'70e2d1e4-421a-4fac-a450-bf8b15e8ecbd', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4448854061169996,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668416961891,29.0866996604603\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.466823719372633,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668416961891,29.0866996604603\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 10:52:58.2445170')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'117', N'222e5dec-bdf5-4762-ac28-4ffe62ab069b', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-23 10:54:47.1399270')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'118', N'222e5dec-bdf5-4762-ac28-4ffe62ab069b', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 10:54:47.4349540')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'119', N'222e5dec-bdf5-4762-ac28-4ffe62ab069b', N'1', N'Latitude 40.96683316132641, Longitude 29.08684302216331', NULL, NULL, NULL, N'2025-12-23 10:54:48.3845870')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'120', N'222e5dec-bdf5-4762-ac28-4ffe62ab069b', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4393576903115222,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668331613264,29.0868430221633\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.456956344035995,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668331613264,29.0868430221633\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 10:54:48.7402190')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'121', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-23 10:57:03.4466140')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'122', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 10:57:03.7405790')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'123', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'1', N'Latitude 40.96684913321667, Longitude 29.086838943950962', NULL, NULL, NULL, N'2025-12-23 10:57:04.7321110')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'124', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4380236981068308,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668491332167,29.086838943951\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.458355298522974,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9668491332167,29.086838943951\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 10:57:05.0720750')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'125', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'1', N'Aracıma uygun lastik arıyorum', NULL, NULL, NULL, N'2025-12-23 10:58:38.2801620')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'126', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-23 10:58:45.9704020')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'127', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'1', N'Honda', NULL, NULL, NULL, N'2025-12-23 10:58:52.2470870')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'128', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'0', N'Marka: honda. Araç modelini belirtir misiniz? (Örnek: Corolla, Focus, 3 Series)', NULL, NULL, NULL, N'2025-12-23 10:58:57.7086340')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'129', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'1', N'Corolla', NULL, NULL, NULL, N'2025-12-23 10:59:00.7198750')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'130', N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'0', N'Marka: honda, Model: corolla. Araç yılını belirtir misiniz? (Örnek: 2020, 2021)', NULL, NULL, NULL, N'2025-12-23 10:59:07.1739860')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'131', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 11:13:02.3849620')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'132', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 11:13:02.4306840')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'133', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 11:13:02.4359670')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'134', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Aracıma uygun lastik arıyorum', NULL, NULL, NULL, N'2025-12-23 11:13:04.9598280')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'135', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-23 11:13:14.4001790')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'136', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Toyota', NULL, NULL, NULL, N'2025-12-23 11:13:17.3718400')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'137', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'Marka: toyota. Araç modelini belirtir misiniz? (Örnek: Corolla, Focus, 3 Series)', NULL, NULL, NULL, N'2025-12-23 11:13:23.1356520')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'138', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Duster', NULL, NULL, NULL, N'2025-12-23 11:13:25.0532580')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'139', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'Duster Toyota markasına ait değil; Dacia markasına aittir.
Lütfen model bilgisini yeniden girin.', NULL, NULL, NULL, N'2025-12-23 11:13:29.8114170')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'140', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Corolla', NULL, NULL, NULL, N'2025-12-23 11:13:34.8357200')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'141', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'Marka: toyota, Model: corolla. Araç yılını belirtir misiniz? (Örnek: 2020, 2021)', NULL, NULL, NULL, N'2025-12-23 11:13:43.5403410')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'142', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'2020', NULL, NULL, NULL, N'2025-12-23 11:13:45.6169370')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'143', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'12 adet lastik bulundu', NULL, NULL, N'[{"content":"T005","description":"","availableSizes":"195/65R15, 205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/611052, https://lastik.com.tr/p/611054, https://lastik.com.tr/p/511431, https://lastik.com.tr/p/511541, https://lastik.com.tr/p/519043","season":"Yaz","Name":"T005","ProductUrls":["https://lastik.com.tr/p/611052","https://lastik.com.tr/p/611054","https://lastik.com.tr/p/511431","https://lastik.com.tr/p/511541","https://lastik.com.tr/p/519043"]},{"content":"LM001","description":"","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/511726","season":"K\u0131\u015F","Name":"LM001","ProductUrls":["https://lastik.com.tr/p/511726"]},{"content":"LM005","description":"Yeni Bridgestone Bli","availableSizes":"195/65R15","productUrl":"https://lastik.com.tr/p/612505, https://lastik.com.tr/p/612509","season":"K\u0131\u015F","Name":"LM005","ProductUrls":["https://lastik.com.tr/p/612505","https://lastik.com.tr/p/612509"]},{"content":"LM001 RFT","description":"\u0022Neque porro quisqua","availableSizes":"205/55R16","productUrl":"https://lastik.com.tr/p/511806","season":"K\u0131\u015F","Name":"LM001 RFT","ProductUrls":["https://lastik.com.tr/p/511806"]},{"content":"T005 DG","description":"Yeni Bridgestone Tur","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/619001, https://lastik.com.tr/p/619004","season":"Yaz","Name":"T005 DG","ProductUrls":["https://lastik.com.tr/p/619001","https://lastik.com.tr/p/619004"]},{"content":"TURANZA ALL SEASON 6","description":"Turanza All Season 6","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/619013, https://lastik.com.tr/p/619021","season":"Yaz","Name":"TURANZA ALL SEASON 6","ProductUrls":["https://lastik.com.tr/p/619013","https://lastik.com.tr/p/619021"]},{"content":"TURANZA 6","description":"S\u00FCrd\u00FCr\u00FClebilirli\u011Fe k","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/610879","season":"Yaz","Name":"TURANZA 6","ProductUrls":["https://lastik.com.tr/p/610879"]},{"content":"T001 EXT","description":"","availableSizes":"205/55R16, 225/45R17","productUrl":"https://lastik.com.tr/p/519204, https://lastik.com.tr/p/519206","season":"Yaz","Name":"T001 EXT","ProductUrls":["https://lastik.com.tr/p/519204","https://lastik.com.tr/p/519206"]},{"content":"BLIZZAK 6","description":"\u00DCst\u00FCn \u00F6m\u00FCr performan","availableSizes":"225/45R17, 205/55R16","productUrl":"https://lastik.com.tr/p/610542, https://lastik.com.tr/p/610569","season":"K\u0131\u015F","Name":"BLIZZAK 6","ProductUrls":["https://lastik.com.tr/p/610542","https://lastik.com.tr/p/610569"]},{"content":"LM005 DG","description":"Yeni Bridgestone Bli","availableSizes":"225/45R17, 205/55R16","productUrl":"https://lastik.com.tr/p/619360, https://lastik.com.tr/p/619363","season":"K\u0131\u015F","Name":"LM005 DG","ProductUrls":["https://lastik.com.tr/p/619360","https://lastik.com.tr/p/619363"]},{"content":"POTENZA SPORT","description":"Potenza Sport, Bridg","availableSizes":"225/45R17","productUrl":"https://lastik.com.tr/p/511074","season":"Yaz","Name":"POTENZA SPORT","ProductUrls":["https://lastik.com.tr/p/511074"]},{"content":"A005 EVO","description":"Weather Control A005","availableSizes":"195/65R15","productUrl":"https://lastik.com.tr/p/613510","season":"D\u00F6rt Mevsim","Name":"A005 EVO","ProductUrls":["https://lastik.com.tr/p/613510"]}]', N'2025-12-23 11:13:48.9728070')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'144', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-23 11:14:29.8010580')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'145', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 11:14:30.0248570')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'146', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Latitude 40.96704401205874, Longitude 29.08684507915552', NULL, NULL, NULL, N'2025-12-23 11:14:31.0161190')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'147', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu

Bayi listesini WhatsApp''ınıza göndermemi ister misiniz? (Evet/Hayır)', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.419337118724095,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9670440120587,29.0868450791555\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.471850819921461,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9670440120587,29.0868450791555\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-23 11:14:31.2715290')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'148', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'Evet', NULL, NULL, NULL, N'2025-12-23 11:14:36.4240590')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'149', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'5077090723', NULL, NULL, NULL, N'2025-12-23 11:14:44.3176680')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'150', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'1', N'tesekkurler', NULL, NULL, NULL, N'2025-12-23 11:14:52.2586260')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'151', N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'0', N'Rica ederim! Bridgestone lastikleri veya bayi konumları hakkında başka sorularınız varsa, memnuniyetle yardımcı olurum.', NULL, NULL, NULL, N'2025-12-23 11:15:02.0582260')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'152', N'059e2290-6520-46e8-b194-77f68328e79d', N'1', N'tesekkur', NULL, NULL, NULL, N'2025-12-23 18:45:31.5602730')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'153', N'059e2290-6520-46e8-b194-77f68328e79d', N'0', N'Rica ederim! Bridgestone lastikleri veya bayi konumları hakkında daha fazla bilgiye ihtiyacınız olursa, bana sormaktan çekinmeyin.', NULL, NULL, NULL, N'2025-12-23 18:45:41.5627420')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'154', N'c1e151ed-501a-4720-9dca-cd1bd22744c8', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 18:58:08.0491120')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'155', N'c1e151ed-501a-4720-9dca-cd1bd22744c8', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 18:58:08.0911340')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'156', N'c1e151ed-501a-4720-9dca-cd1bd22744c8', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 18:58:08.0972420')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'157', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 19:01:40.9462330')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'158', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 19:01:40.9905000')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'159', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 19:01:40.9966070')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'160', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 19:01:43.6970490')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'161', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 19:01:43.7097180')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'162', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 19:01:43.7197930')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'163', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-23 19:01:46.8606070')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'164', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-23 19:01:49.7434170')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'165', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'1', N'Latitude 41.020607834572296, Longitude 29.175893349386268', NULL, NULL, NULL, N'2025-12-23 19:01:51.7904400')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'166', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'0', N'5 adet bayi 5km mesafe içerisinde bulundu

Bayi listesini WhatsApp''ınıza göndermemi ister misiniz? (Evet/Hayır)', NULL, N'[{"unvan1":"B\u0130RLAS MOT.SPOR.OTOM.SAN.\u0130M.VE T\u0130C.","unvan2":"LTD.\u015ETI.","il":"\u0130stanbul-Anadolu","ilce":"\u00C7EKMEK\u00D6Y","adres1":"\u00C7aml\u0131k, Muhsin Yaz\u0131c\u0131o\u011Flu Cd. No:26","adres2":"","telefon1":"\u002B905367744078","email":"birlasmotor@brisa-online.com","enlem":"41,013915","boylam":"29,194619","distance":1.7383965174247333,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0206078345723,29.1758933493863\u0026destination=41.013915,29.194619\u0026travelmode=driving","FullName":"B\u0130RLAS MOT.SPOR.OTOM.SAN.\u0130M.VE T\u0130C. LTD.\u015ETI.","FullAddress":"\u00C7aml\u0131k, Muhsin Yaz\u0131c\u0131o\u011Flu Cd. No:26","Latitude":41.013915,"Longitude":29.194619},{"unvan1":"\u0130\u015E CEREN OTO. SAN. VE T\u0130C.","unvan2":"LTD. \u015ET\u0130.","il":"\u0130stanbul","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"ESEN\u015EEH\u0130R MAHALLES\u0130 NATO YOLU DUDULLU","adres2":"MESC\u0130D\u0130 NO:207A","telefon1":"\u002B902165273910","email":"iscerenoto@brisa-online.com","enlem":"41,00620","boylam":"29,16498","distance":1.8452882400640458,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0206078345723,29.1758933493863\u0026destination=41.0062,29.16498\u0026travelmode=driving","FullName":"\u0130\u015E CEREN OTO. SAN. VE T\u0130C. LTD. \u015ET\u0130.","FullAddress":"ESEN\u015EEH\u0130R MAHALLES\u0130 NATO YOLU DUDULLU MESC\u0130D\u0130 NO:207A","Latitude":41.0062,"Longitude":29.16498},{"unvan1":"OFK D\u0130REKT SATI\u015ELAR","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"\u015EER\u0130FAL\u0130 MAH. T\u00DCRKER CAD.","adres2":"HATTAT SOKAK NO:49","telefon1":"\u002B902165403284","email":"fom@brisa.com.tr","enlem":"41,001475","boylam":"29,154222","distance":2.7986695152570498,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0206078345723,29.1758933493863\u0026destination=41.001475,29.154222\u0026travelmode=driving","FullName":"OFK D\u0130REKT SATI\u015ELAR","FullAddress":"\u015EER\u0130FAL\u0130 MAH. T\u00DCRKER CAD. HATTAT SOKAK NO:49","Latitude":41.001475,"Longitude":29.154222},{"unvan1":"GALER\u0130 LAST\u0130K T\u0130CARET LTD. \u015ET\u0130.","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"\u00DCMRAN\u0130YE\u00A0","adres1":"\u015EER\u0130FAL\u0130 MH. BARBAROS CD. NO:69A/1","adres2":"","telefon1":"\u002B905336275782","email":"galerilastik@brisa-online.com","enlem":"40,995968","boylam":"29,147488","distance":3.6314714767764773,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0206078345723,29.1758933493863\u0026destination=40.995968,29.147488\u0026travelmode=driving","FullName":"GALER\u0130 LAST\u0130K T\u0130CARET LTD. \u015ET\u0130.","FullAddress":"\u015EER\u0130FAL\u0130 MH. BARBAROS CD. NO:69A/1","Latitude":40.995968,"Longitude":29.147488},{"unvan1":"AYKO OTOM INS SAN VE TIC A.S.","unvan2":"","il":"\u0130stanbul-Anadolu","ilce":"ATA\u015EEH\u0130R","adres1":"FERHATPA\u015EA MH. MARE\u015EAL FEVZ\u0130 \u00C7AKMAK","adres2":"CD.NO:86  ATA\u015EEH\u0130R","telefon1":"\u002B905331582535","email":"ayko@brisa-online.com","enlem":"40,982476","boylam":"29,171504","distance":4.2560359943058295,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=41.0206078345723,29.1758933493863\u0026destination=40.982476,29.171504\u0026travelmode=driving","FullName":"AYKO OTOM INS SAN VE TIC A.S.","FullAddress":"FERHATPA\u015EA MH. MARE\u015EAL FEVZ\u0130 \u00C7AKMAK CD.NO:86  ATA\u015EEH\u0130R","Latitude":40.982476,"Longitude":29.171504}]', NULL, N'2025-12-23 19:01:52.2827990')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'167', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 19:17:55.8020500')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'168', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 19:17:55.8488740')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'169', N'316e3ba1-8629-4138-9281-2eae07541ceb', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 19:17:55.8554450')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'170', N'72708884-b65d-4aa0-bd77-64c7f5560063', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 21:02:41.2003940')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'171', N'72708884-b65d-4aa0-bd77-64c7f5560063', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 21:02:41.2490800')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'172', N'72708884-b65d-4aa0-bd77-64c7f5560063', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 21:02:41.2532730')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'173', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 21:07:15.4139580')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'174', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 21:07:15.4652300')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'175', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 21:07:15.4700810')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'176', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'1', N'Aracıma uygun lastik arıyorum', NULL, NULL, NULL, N'2025-12-23 21:07:20.9537650')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'177', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-23 21:07:29.7673700')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'178', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'1', N'Toyota', NULL, NULL, NULL, N'2025-12-23 21:07:32.5452650')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'179', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'0', N'Marka: toyota. Araç modelini belirtir misiniz? (Örnek: Corolla, Focus, 3 Series)', NULL, NULL, NULL, N'2025-12-23 21:07:38.1901950')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'180', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'1', N'Duster', NULL, NULL, NULL, N'2025-12-23 21:07:40.8578290')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'181', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'0', N'Duster Toyota markasına ait değil; Dacia markasına aittir.
Lütfen model bilgisini yeniden girin.', NULL, NULL, NULL, N'2025-12-23 21:07:50.0709420')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'182', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'1', N'bye bye', NULL, NULL, NULL, N'2025-12-23 21:09:34.8994470')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'183', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'1', N'bye bye', NULL, NULL, NULL, N'2025-12-23 21:09:34.9479000')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'184', N'2d6c4485-0247-49ac-a604-68e4f4840494', N'0', N'Hoşça kalın! İyi günler dilerim. İhtiyacınız olduğunda buradayım!', NULL, NULL, NULL, N'2025-12-23 21:09:34.9541980')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'185', N'd6eae9dc-9519-4881-9f74-de80e5fe3028', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 21:14:37.1222490')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'186', N'd6eae9dc-9519-4881-9f74-de80e5fe3028', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-23 21:14:37.1464990')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'187', N'd6eae9dc-9519-4881-9f74-de80e5fe3028', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 21:14:37.1528370')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'188', N'd6eae9dc-9519-4881-9f74-de80e5fe3028', N'1', N'Selam', NULL, NULL, NULL, N'2025-12-23 21:14:42.9131820')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'189', N'd6eae9dc-9519-4881-9f74-de80e5fe3028', N'1', N'Selam', NULL, NULL, NULL, N'2025-12-23 21:14:42.9274640')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'190', N'd6eae9dc-9519-4881-9f74-de80e5fe3028', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-23 21:14:42.9328890')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'191', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-24 06:51:26.4719360')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'192', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'Merhaba', NULL, NULL, NULL, N'2025-12-24 06:51:26.5024670')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'193', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'0', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?', NULL, NULL, NULL, N'2025-12-24 06:51:26.5072130')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'194', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'Konumuma yakın bayileri arıyorum', NULL, NULL, NULL, N'2025-12-24 06:51:46.1091540')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'195', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'0', N'Konumunuzu almak için izin verir misiniz? Konum butonuna tıklayın veya konumunuzu manuel olarak paylaşın.', NULL, NULL, NULL, N'2025-12-24 06:51:49.0927310')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'196', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'Latitude 40.96690935102706, Longitude 29.086729025900475', NULL, NULL, NULL, N'2025-12-24 06:51:51.8963800')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'197', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'0', N'2 adet bayi 5km mesafe içerisinde bulundu

Bayi listesini WhatsApp''ınıza göndermemi ister misiniz? (Evet/Hayır)', NULL, N'[{"unvan1":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","unvan2":"","il":"\u0130stanbul","ilce":"KADIK\u00D6Y\u00A0","adres1":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95","adres2":"KADIK\u00D6Y / ERENK\u00D6Y","telefon1":"\u002B905301002825","email":"mirsan@brisa-online.com","enlem":"40,977865","boylam":"29,095812","distance":1.4371992355385288,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9669093510271,29.0867290259005\u0026destination=40.977865,29.095812\u0026travelmode=driving","FullName":"M\u0130RSAN OTO LAS.SAN.VE T\u0130C A.\u015E","FullAddress":"KOZYATA\u011EI,\u0130N\u00D6N\u00DC CAD.NO.95 KADIK\u00D6Y / ERENK\u00D6Y","Latitude":40.977865,"Longitude":29.095812},{"unvan1":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE","unvan2":"T\u0130C. A.\u015E.","il":"\u0130stanbul-Anadolu","ilce":"MALTEPE\u00A0","adres1":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","adres2":"","telefon1":"\u002B902164590949","email":"","enlem":"40,9411983","boylam":"29,1276424","distance":4.4697324581904665,"googleMapsUrl":"https://www.google.com/maps/dir/?api=1\u0026origin=40.9669093510271,29.0867290259005\u0026destination=40.9411983,29.1276424\u0026travelmode=driving","FullName":"LAST\u0130K\u00C7\u0130 REMZ\u0130 KILI\u00C7 OTOM. SAN VE T\u0130C. A.\u015E.","FullAddress":"Altay\u00E7e\u015Fme Mah. \u0130stiklal Cad. No:90","Latitude":40.9411983,"Longitude":29.1276424}]', NULL, N'2025-12-24 06:51:52.2768110')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'198', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'Aracıma uygun lastik arıyorum', NULL, NULL, NULL, N'2025-12-24 06:51:59.1163710')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'199', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'0', N'Araç markasını belirtir misiniz? (Örnek: Toyota, Ford, BMW)', NULL, NULL, NULL, N'2025-12-24 06:52:05.3668950')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'200', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'Dacia', NULL, NULL, NULL, N'2025-12-24 06:52:09.9998040')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'201', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'0', N'Marka: dacia. Araç modelini belirtir misiniz? (Örnek: Corolla, Focus, 3 Series)', NULL, NULL, NULL, N'2025-12-24 06:52:17.6359660')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'202', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'Corolla', NULL, NULL, NULL, N'2025-12-24 06:52:23.6720820')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'203', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'0', N'Corolla Dacia markasına ait değil; Toyota markasına aittir.
Lütfen model bilgisini yeniden girin.', NULL, NULL, NULL, N'2025-12-24 06:52:32.4855980')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'204', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'Duster', NULL, NULL, NULL, N'2025-12-24 06:52:44.0570160')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'205', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'0', N'Marka: dacia, Model: duster. Araç yılını belirtir misiniz? (Örnek: 2020, 2021)', NULL, NULL, NULL, N'2025-12-24 06:52:52.7185850')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'206', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'1', N'2020', NULL, NULL, NULL, N'2025-12-24 06:53:02.8244290')
GO

INSERT INTO [dbo].[ChatMessages] ([Id], [SessionId], [IsUser], [Content], [ErrorMessage], [DealersJson], [TiresJson], [Timestamp]) VALUES (N'207', N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'0', N'4 adet lastik bulundu', NULL, NULL, N'[{"content":"TURANZA ALL SEASON 6","description":"Turanza All Season 6","availableSizes":"215/60R17","productUrl":"https://lastik.com.tr/p/619018","season":"Yaz","Name":"TURANZA ALL SEASON 6","ProductUrls":["https://lastik.com.tr/p/619018"]},{"content":"DUELER A/T002","description":"Bridgestone\u0027un Duele","availableSizes":"215/65R16","productUrl":"https://lastik.com.tr/p/617202","season":"Yaz","Name":"DUELER A/T002","ProductUrls":["https://lastik.com.tr/p/617202"]},{"content":"DURAVIS VAN WINTER","description":"Duravis Van Winter, ","availableSizes":"215/65R16, 215/60R17","productUrl":"https://lastik.com.tr/p/643336, https://lastik.com.tr/p/643347","season":"K\u0131\u015F","Name":"DURAVIS VAN WINTER","ProductUrls":["https://lastik.com.tr/p/643336","https://lastik.com.tr/p/643347"]},{"content":"DURAVIS ALL SEASON EVO","description":"Duravis All Season E","availableSizes":"215/65R16","productUrl":"https://lastik.com.tr/p/643298, https://lastik.com.tr/p/643299","season":"D\u00F6rt Mevsim","Name":"DURAVIS ALL SEASON EVO","ProductUrls":["https://lastik.com.tr/p/643298","https://lastik.com.tr/p/643299"]}]', N'2025-12-24 06:53:04.9405000')
GO

SET IDENTITY_INSERT [dbo].[ChatMessages] OFF
GO

COMMIT
GO


-- ----------------------------
-- Table structure for ChatSessions
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[ChatSessions]') AND type IN ('U'))
	DROP TABLE [dbo].[ChatSessions]
GO

CREATE TABLE [dbo].[ChatSessions] (
  [SessionId] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [Domain] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [UserAgent] nvarchar(500) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [IpAddress] nvarchar(45) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [CreatedAt] datetime2(7)  NOT NULL,
  [LastActivityAt] datetime2(7)  NULL,
  [IsActive] bit  NOT NULL
)
GO

ALTER TABLE [dbo].[ChatSessions] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of ChatSessions
-- ----------------------------
BEGIN TRANSACTION
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'03767f98-52ef-4a09-bc13-ca3ce36b10b3', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-22 20:40:33.8016010', N'2025-12-22 20:40:33.8780160', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'059e2290-6520-46e8-b194-77f68328e79d', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 18:45:31.5195460', N'2025-12-23 18:45:31.5195860', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'222e5dec-bdf5-4762-ac28-4ffe62ab069b', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 10:54:47.0545070', N'2025-12-23 10:54:48.3722810', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'2d6c4485-0247-49ac-a604-68e4f4840494', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 21:07:15.3270500', N'2025-12-23 21:09:34.9429030', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'316e3ba1-8629-4138-9281-2eae07541ceb', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 19:01:40.8648650', N'2025-12-23 19:17:55.8439550', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'48e14779-d22c-4cf1-8c9c-00042312128e', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-22 21:10:52.5097250', N'2025-12-22 21:12:12.1252750', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'4c60554b-f4b8-4b4d-b3dc-2ce6323b73d0', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 08:51:12.8333650', N'2025-12-23 08:52:11.3560980', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'5a87cd16-fd37-4153-ae4c-82aa82826bb3', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 10:36:55.5448300', N'2025-12-23 10:36:55.5448580', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'70e2d1e4-421a-4fac-a450-bf8b15e8ecbd', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 10:52:47.1047300', N'2025-12-23 10:52:57.8665810', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'72708884-b65d-4aa0-bd77-64c7f5560063', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 21:02:40.9450750', N'2025-12-23 21:02:41.2389360', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'74dfcf69-4ad0-4ee8-9b55-7b780e9e1e0e', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 10:44:06.0049380', N'2025-12-23 10:44:11.3629610', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'9a50418c-adb3-482f-912e-df598ef73855', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 10:38:26.0946100', N'2025-12-23 10:38:34.0819750', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'a3123768-46e1-4649-baf8-5180f9b209b0', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 07:37:01.2696260', N'2025-12-23 08:21:57.2245650', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'b4a43412-65f5-42fd-a739-d2e4aa9ff7e3', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 10:37:07.4936750', N'2025-12-23 10:37:10.8432560', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'c1e151ed-501a-4720-9dca-cd1bd22744c8', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 18:58:07.9995010', N'2025-12-23 18:58:08.0847830', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'c387152f-cd29-411b-a887-5292c302242a', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-22 20:47:22.4085090', N'2025-12-22 20:48:36.8598480', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'c75a6c6f-4be8-460b-acbb-b2632b13a4f5', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-24 06:51:26.4384250', N'2025-12-24 06:53:02.8130720', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'd6eae9dc-9519-4881-9f74-de80e5fe3028', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 21:14:37.1074180', N'2025-12-23 21:14:42.9221890', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'f3562d77-6f10-41c6-aeb8-34c27157c733', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 07:20:06.0112360', N'2025-12-23 07:20:53.8526200', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'fcae707a-5709-4c0b-a0b6-666e9fb2aa79', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 10:57:03.3762260', N'2025-12-23 10:59:00.7141130', N'1')
GO

INSERT INTO [dbo].[ChatSessions] ([SessionId], [Domain], [UserAgent], [IpAddress], [CreatedAt], [LastActivityAt], [IsActive]) VALUES (N'fe69f35e-3ae1-4a19-995e-1bdebda6a786', N'localhost', N'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0', N'127.0.0.1', N'2025-12-23 11:13:02.2801650', N'2025-12-23 11:14:52.2513830', N'1')
GO

COMMIT
GO


-- ----------------------------
-- Table structure for ConversationContexts
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[ConversationContexts]') AND type IN ('U'))
	DROP TABLE [dbo].[ConversationContexts]
GO

CREATE TABLE [dbo].[ConversationContexts] (
  [SessionId] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [CurrentIntent] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [CollectedParametersJson] text COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Brand] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Model] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Year] nvarchar(10) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [Season] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [BrandModelInvalidAttempts] int  NOT NULL,
  [AwaitingWhatsAppConsent] bit  NOT NULL,
  [AwaitingWhatsAppPhone] bit  NOT NULL,
  [LastDealerSummary] text COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [LastActivity] datetime2(7)  NOT NULL,
  [CreatedAt] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[ConversationContexts] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of ConversationContexts
-- ----------------------------
BEGIN TRANSACTION
GO

COMMIT
GO


-- ----------------------------
-- Table structure for DomainApiKeys
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[DomainApiKeys]') AND type IN ('U'))
	DROP TABLE [dbo].[DomainApiKeys]
GO

CREATE TABLE [dbo].[DomainApiKeys] (
  [Id] nvarchar(450) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [Domain] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ApiKey] nvarchar(500) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [IsActive] bit  NOT NULL,
  [CreatedAt] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[DomainApiKeys] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of DomainApiKeys
-- ----------------------------
BEGIN TRANSACTION
GO

INSERT INTO [dbo].[DomainApiKeys] ([Id], [Domain], [ApiKey], [IsActive], [CreatedAt]) VALUES (N'f53df1cd-078b-45b3-aaee-01f8decf24f2', N'bridgestone.com.tr', N'wCJHsHmgymd4hvsrWNnzPwdEIW1fEZG2IrJeeDbEAa0', N'1', N'2025-12-22 20:31:45.7493480')
GO

COMMIT
GO


-- ----------------------------
-- Table structure for DomainAppearances
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[DomainAppearances]') AND type IN ('U'))
	DROP TABLE [dbo].[DomainAppearances]
GO

CREATE TABLE [dbo].[DomainAppearances] (
  [Id] int  IDENTITY(1,1) NOT NULL,
  [Domain] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ChatbotName] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ChatbotLogoUrl] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [PrimaryColor] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [SecondaryColor] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [WelcomeMessage] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [ChatbotOnline] bit  NOT NULL,
  [OpenChatOnLoad] bit  NOT NULL,
  [QuickRepliesJson] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [UpdatedAt] datetime2(7)  NOT NULL,
  [GoodbyeResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [GreetingResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [HowAreYouResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [ThanksResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [WhatCanYouDoResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [WhoAreYouResponse] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL
)
GO

ALTER TABLE [dbo].[DomainAppearances] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of DomainAppearances
-- ----------------------------
BEGIN TRANSACTION
GO

SET IDENTITY_INSERT [dbo].[DomainAppearances] ON
GO

INSERT INTO [dbo].[DomainAppearances] ([Id], [Domain], [ChatbotName], [ChatbotLogoUrl], [PrimaryColor], [SecondaryColor], [WelcomeMessage], [ChatbotOnline], [OpenChatOnLoad], [QuickRepliesJson], [UpdatedAt], [GoodbyeResponse], [GreetingResponse], [HowAreYouResponse], [ThanksResponse], [WhatCanYouDoResponse], [WhoAreYouResponse]) VALUES (N'1', N'bridgestone.com.tr', N'Bridgestone Chatbot', N'https://www.bridgestone.com.tr/images/icons/favicon.ico', N'#660000', N'#000000', N'Merhaba! Bridgestone chatbot''una hoş geldiniz. Size nasıl yardımcı olabilirim?

Örnek sorular:
• En yakın bayi nerede?
• İstanbul Kadıköy''de bayi var mı?
• 2021 Corolla için yaz lastiği öner', N'0', N'0', N'["Konumuma yak\u0131n bayileri ar\u0131yorum","Merhaba","Arac\u0131ma uygun lastik ar\u0131yorum"]', N'2025-12-23 18:45:16.3329010', N'', N'', N'', N'', N'', N'')
GO

SET IDENTITY_INSERT [dbo].[DomainAppearances] OFF
GO

COMMIT
GO


-- ----------------------------
-- Table structure for Users
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[Users]') AND type IN ('U'))
	DROP TABLE [dbo].[Users]
GO

CREATE TABLE [dbo].[Users] (
  [Id] int  IDENTITY(1,1) NOT NULL,
  [Username] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [PasswordHash] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [IsAdmin] bit  NOT NULL,
  [Email] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [FullName] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NULL,
  [IsActive] bit  NOT NULL,
  [CreatedAt] datetime2(7)  NOT NULL,
  [LastLoginAt] datetime2(7)  NULL,
  [FailedLoginAttempts] int DEFAULT 0 NOT NULL,
  [LockedUntil] datetime2(7)  NULL,
  [PasswordChangedAt] datetime2(7)  NULL
)
GO

ALTER TABLE [dbo].[Users] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of Users
-- ----------------------------
BEGIN TRANSACTION
GO

SET IDENTITY_INSERT [dbo].[Users] ON
GO

INSERT INTO [dbo].[Users] ([Id], [Username], [PasswordHash], [IsAdmin], [Email], [FullName], [IsActive], [CreatedAt], [LastLoginAt], [FailedLoginAttempts], [LockedUntil], [PasswordChangedAt]) VALUES (N'1', N'admin', N'$2a$11$BR4OGLTaCw4ylS3mKQuGlegXsIkKPrefgqD1SOFwRA7xVJ8l1lj96', N'1', N'admin@example.com', N'System Administrator', N'1', N'2025-12-23 20:32:15.0951840', N'2025-12-24 06:50:49.9439380', N'0', NULL, NULL)
GO

INSERT INTO [dbo].[Users] ([Id], [Username], [PasswordHash], [IsAdmin], [Email], [FullName], [IsActive], [CreatedAt], [LastLoginAt], [FailedLoginAttempts], [LockedUntil], [PasswordChangedAt]) VALUES (N'2', N'admin2', N'$2a$11$vBCJVDXYfPnCnVOuB1ZPpuaEVFVyLEbdYG0pGL82xsnjafy7qbF5y', N'0', N'admin2@gmail.com', N'admin2', N'1', N'2025-12-23 20:38:57.2495020', NULL, N'0', NULL, NULL)
GO

INSERT INTO [dbo].[Users] ([Id], [Username], [PasswordHash], [IsAdmin], [Email], [FullName], [IsActive], [CreatedAt], [LastLoginAt], [FailedLoginAttempts], [LockedUntil], [PasswordChangedAt]) VALUES (N'3', N'sfasfasfa', N'$2a$11$VHrvGlbVBSH.4Jo5xYF2UOajts30WC4fHmWzjGiI/KYFCDcIiEw2y', N'0', N'sfasfas@gmail.com', N'sfasfasf', N'1', N'2025-12-23 20:51:33.8679690', NULL, N'0', NULL, NULL)
GO

SET IDENTITY_INSERT [dbo].[Users] OFF
GO

COMMIT
GO


-- ----------------------------
-- Primary Key structure for table __EFMigrationsHistory
-- ----------------------------
ALTER TABLE [dbo].[__EFMigrationsHistory] ADD CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY CLUSTERED ([MigrationId])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table AdminSettings
-- ----------------------------
ALTER TABLE [dbo].[AdminSettings] ADD CONSTRAINT [PK_AdminSettings] PRIMARY KEY CLUSTERED ([Id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for AuditLogs
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[AuditLogs]', RESEED, 9)
GO


-- ----------------------------
-- Indexes structure for table AuditLogs
-- ----------------------------
CREATE NONCLUSTERED INDEX [IX_AuditLogs_Action]
ON [dbo].[AuditLogs] (
  [Action] ASC
)
GO

CREATE NONCLUSTERED INDEX [IX_AuditLogs_Timestamp]
ON [dbo].[AuditLogs] (
  [Timestamp] ASC
)
GO

CREATE NONCLUSTERED INDEX [IX_AuditLogs_UserId]
ON [dbo].[AuditLogs] (
  [UserId] ASC
)
GO


-- ----------------------------
-- Primary Key structure for table AuditLogs
-- ----------------------------
ALTER TABLE [dbo].[AuditLogs] ADD CONSTRAINT [PK_AuditLogs] PRIMARY KEY CLUSTERED ([Id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for ChatMessages
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[ChatMessages]', RESEED, 207)
GO


-- ----------------------------
-- Indexes structure for table ChatMessages
-- ----------------------------
CREATE NONCLUSTERED INDEX [IX_ChatMessages_SessionId]
ON [dbo].[ChatMessages] (
  [SessionId] ASC
)
GO

CREATE NONCLUSTERED INDEX [IX_ChatMessages_Timestamp]
ON [dbo].[ChatMessages] (
  [Timestamp] ASC
)
GO


-- ----------------------------
-- Primary Key structure for table ChatMessages
-- ----------------------------
ALTER TABLE [dbo].[ChatMessages] ADD CONSTRAINT [PK_ChatMessages] PRIMARY KEY CLUSTERED ([Id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Indexes structure for table ChatSessions
-- ----------------------------
CREATE NONCLUSTERED INDEX [IX_ChatSessions_CreatedAt]
ON [dbo].[ChatSessions] (
  [CreatedAt] ASC
)
GO

CREATE NONCLUSTERED INDEX [IX_ChatSessions_Domain]
ON [dbo].[ChatSessions] (
  [Domain] ASC
)
GO


-- ----------------------------
-- Primary Key structure for table ChatSessions
-- ----------------------------
ALTER TABLE [dbo].[ChatSessions] ADD CONSTRAINT [PK_ChatSessions] PRIMARY KEY CLUSTERED ([SessionId])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Indexes structure for table ConversationContexts
-- ----------------------------
CREATE NONCLUSTERED INDEX [IX_ConversationContexts_LastActivity]
ON [dbo].[ConversationContexts] (
  [LastActivity] ASC
)
GO


-- ----------------------------
-- Primary Key structure for table ConversationContexts
-- ----------------------------
ALTER TABLE [dbo].[ConversationContexts] ADD CONSTRAINT [PK_ConversationContexts] PRIMARY KEY CLUSTERED ([SessionId])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Indexes structure for table DomainApiKeys
-- ----------------------------
CREATE UNIQUE NONCLUSTERED INDEX [IX_DomainApiKeys_Domain]
ON [dbo].[DomainApiKeys] (
  [Domain] ASC
)
GO


-- ----------------------------
-- Primary Key structure for table DomainApiKeys
-- ----------------------------
ALTER TABLE [dbo].[DomainApiKeys] ADD CONSTRAINT [PK_DomainApiKeys] PRIMARY KEY CLUSTERED ([Id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for DomainAppearances
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[DomainAppearances]', RESEED, 1)
GO


-- ----------------------------
-- Indexes structure for table DomainAppearances
-- ----------------------------
CREATE UNIQUE NONCLUSTERED INDEX [IX_DomainAppearances_Domain]
ON [dbo].[DomainAppearances] (
  [Domain] ASC
)
GO


-- ----------------------------
-- Primary Key structure for table DomainAppearances
-- ----------------------------
ALTER TABLE [dbo].[DomainAppearances] ADD CONSTRAINT [PK_DomainAppearances] PRIMARY KEY CLUSTERED ([Id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for Users
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[Users]', RESEED, 3)
GO


-- ----------------------------
-- Indexes structure for table Users
-- ----------------------------
CREATE UNIQUE NONCLUSTERED INDEX [IX_Users_Username]
ON [dbo].[Users] (
  [Username] ASC
)
GO


-- ----------------------------
-- Primary Key structure for table Users
-- ----------------------------
ALTER TABLE [dbo].[Users] ADD CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED ([Id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Foreign Keys structure for table ChatMessages
-- ----------------------------
ALTER TABLE [dbo].[ChatMessages] ADD CONSTRAINT [FK_ChatMessages_ChatSessions_SessionId] FOREIGN KEY ([SessionId]) REFERENCES [dbo].[ChatSessions] ([SessionId]) ON DELETE CASCADE ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table ConversationContexts
-- ----------------------------
ALTER TABLE [dbo].[ConversationContexts] ADD CONSTRAINT [FK_ConversationContexts_ChatSessions_SessionId] FOREIGN KEY ([SessionId]) REFERENCES [dbo].[ChatSessions] ([SessionId]) ON DELETE CASCADE ON UPDATE NO ACTION
GO

