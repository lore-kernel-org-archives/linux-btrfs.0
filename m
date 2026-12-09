Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818451;
	b=zep1zFXRCkmi4jwOaKQUZLMudzhVQraAdUM/swBocU3fRux8Cz/r/h4RS3UWqidyzWc7
	 Aw+eib2sUtSZQpD7yGDjqbujtWprndMMb3mCwo0QDjdyNFOHfSmLsA4CxamBTfwukRsCp
	 YniFrC2uFZQrP3gGQimcrBcV7XTNzV3YTtdGwYVr+Kh5knc+zdXcqvyr7Trbs7ARv9FrR
	 1037pRmIxSXxctcBUnnfTTYMORNZh2jgEo+iZTzuJYEZWtVzwciBsIDI/aongwl0gXJXO
	 FzjzeEePLs5/A91UpSGGCSh13srZd8JfFymjxv5lsGZ2d/e8CJrB13fPvDty9sOvc1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818451;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=U9CcX+lYznnc7msywWfx0RzNQrTQSqD0b/S55XwnIjU=;
	b=0il0AZKdu4/YB5spHrTV/A+lwJwahXRotBqMLilZk88OYrEQ4ibWB8kfP9wgBTYHQWCg
	 8UulncVi3V0OtXmreF0SE/OKH2Co9ob+nERxQ7wksU0mAVZqUs7so++aR9LDmZoLMLXRb
	 QfA4RcV8hdtqE7WYsNfBjoExVLqcgfD8aXpvSnpYksOQ3ErlAlfTBePrHiQ4pczQAuqwT
	 gLRqUYt806Av6MBmxQuBYnlVSmlBhsBrDC19xqtU+Bx3RtimklkZZMfzf3BUglajKn//e
	 hjJUMkp9j4LM8NiEbgvTtETxTI3Qh17j+ZxmdFuM1nk9o/5RBxf2y8yqT7chluQ/yQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=WOcjS2QD;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=MQv6DXg3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEE7606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 12:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=WOcjS2QD;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=MQv6DXg3
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796818450; x=1828354450;
  h=content-transfer-encoding:subject:from:to:cc:in-reply-to:
   references:date:message-id:mime-version;
  bh=exP/6kpWIOcCamhue9fewtAZT/olm+mvE0QGEwuN8NU=;
  b=WOcjS2QDO4oNDtUjDpUMrcxYkJxvPcxSehrDIyazvc3ooHbSQFhmGCEn
   LU2+YKHUttdyQw6d7ih0n6S94co1ioj8wmiNbXKfro+LetrYVfn4p/YtZ
   sjxnBwvFRK6dI1XQpyXDAVsGsyGRyJKVeNUg8JzO7kGXFGRgW8bohlA/Q
   tkyjCg6LdP3OVeZcaiVZNxObLYjQW6aopSWXtMHZxDDWnTPGI7UnWBV+/
   doIaW4m9u97ETsyox9/rq15OvBiOxlOLxclJZzvquvwCNeb9Ud6Yh+Alw
   FcmTxbODUiw5aor1JUM3qsxv0E/ByMLnA0oj5nnrx+ik4DrmJdGP1kZcq
   g==;
X-CSE-ConnectionGUID: K0hT72ZnSXeatRZaIXBW5A==
X-CSE-MsgGUID: d7mHcCsNRz2eOOLla6a+hg==
X-IronPort-AV: E=Sophos;i="6.29,87,1794844800"; 
   d="scan'208";a="161251165"
Received: from mail-westcentralusazon11013050.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.50])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 09 Dec 2026 20:14:03 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mgK1wIhn+uPID98hrtQnD02zeKeV0ZrpMcXDKu23h14uihGc5uzcqyphVXZvmGIyfAIB2Z3i/bEpXNcg1pMsuCJ/wZuXpQmFzJ3H+7/l230iTaaX+VAJYJcqPDtHB18HoJlaaf2byWvh3DCzCQb55N1P5OItemsfKDqnnWeHgsiOoQzsa8N2VjHjhXqsKdUWhkCxA81I75M5+kKHRSlM0S0ibIhSrUykmZfsYuQuUH2D9uaQi0a/i881412tKgBN9ysYUeb28/W3k3S2OljRPQt8EdXpYRnineuSFarktozgjKz8XaH3xJI08oHCVbNpRSF+alrCKTdYmNXcq6lrnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U9CcX+lYznnc7msywWfx0RzNQrTQSqD0b/S55XwnIjU=;
 b=Du2ezASW+2e2DUl9DYMNq2Ocgq53Y4v6XXBxOlxDi5odSfmXDIAoqkeEzxYLUIgwJ82qb3GuLLYfesK11sw8/uvHG/+wfyI9v7WXycUQR9Q+B+8dDo7n6+ka0gF3BxnRu5UM8hFQL6nPgp2NuU9S0wBiIJXJi/xZzhDWSfj9AZD7B4YY60SysOJKoTZu7toPKL41SdMHvTbY1f5NlkTPS8hv/YJPtXUTVWQA2O9dof5WtEhfyfwx469z7B+5OtzjWmYRC/St4iGxfEdP73F2cpSFgOiuJKss56PDJNYso3h+XfeEyxWWk/4KSF6oIdHsZR/w880VPl6gbGARVZYrBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U9CcX+lYznnc7msywWfx0RzNQrTQSqD0b/S55XwnIjU=;
 b=MQv6DXg3Vki/MxBt2S+a1hcdbLYE8KT2aYmqYkUUr43DvavyMLuKZVqwRFx5xx7A1Wl44dS07/22DEVDHlVm/SMoK+puc67Zdweb/mZUQSlO4+7RpelJOMAmM/2JDeelPyibYaQNPIQy+MBDyTdpDCNfynQ7YQKL871GQOHkf7Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BN0PR04MB7936.namprd04.prod.outlook.com (2603:10b6:408:153::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 12:14:00 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 12:14:00 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/3] btrfs: zoned: finish raid stripe tree zones
 once all data is written
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
 Chris Mason <mason@kernel.org>, 
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, 
 Naohiro Aota <naohiro.aota@wdc.com>
In-Reply-To: <20261204185957.313982-4-mc@raidlab.org>
References: <20261204185957.313982-1-mc@raidlab.org>
 <20261204185957.313982-4-mc@raidlab.org>
Date: Wed, 09 Dec 2026 13:13:47 +0100
Message-Id: <179681842711.3149035.15046102900716081997.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=635;
 i=johannes.thumshirn@wdc.com; h=from:subject:message-id;
 bh=exP/6kpWIOcCamhue9fewtAZT/olm+mvE0QGEwuN8NU=;
 b=owGbwMvMwCV2ad4npfVdsu8YT6slMWRLurHK25zI8Fn7fEJSv+mT/CgBtfri2XK3ZfaVXZRad
 /n2X+ttHaUsDGJcDLJiiizHQ233S5geYZ9y6LUZzBxWJpAhDFycAjCRM0GMDHtXtbb8WSXte7oh
 YIHUp/03wyMZLv8z2dXzYneozq0uiTSG3+x17zrtGEKKWpfu0xGep8eVvEzwQbSVqsnfxFOrI3S
 +sQAA
X-Developer-Key: i=johannes.thumshirn@wdc.com; a=openpgp;
 fpr=EC389CABC2C4F25D8600D0D00393969D2D760850
X-ClientProxiedBy: FR2P281CA0002.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a::12) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BN0PR04MB7936:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a0515a7-4499-43cb-865f-08df55ede84d
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|19092799006|22082099003|261026140227099003|18002099003|10067099003|261022105027099003|261009223027099003|261028144727099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	wXVLYh/yeg3bX914RfqRbPhNsu1utPYecYbAWJpqZGPAk6bZO6o0fLEDJDuS3IL+sLzAlQn6nFK99Mt13YmcVs6dvMuUQZKcVp3S9yzB/Sgtd4H9eO0Fevfsd43zT7D84R9TQ3sD3fNd5QAz1ACqSC/loUt1PuH8Wj9j/LJs6WP17baFxjYDb5AftX9PTECkmFyX21ZCVadiSuCNqYRzzB9i18wp87KVoo7xB/nsgdBF66BoJwyHcTglipznc/Re9i1XjucEqlvucb4L/IaKw3x6kJ0xWagAf0fetYgaIpFNlS520uT6jCxXkIzbDgY0KvgIh9vmBDTG82gTHqVKKGMf6xu+Uah4PrrqsozYhEuKwLJTuxOp99QyKNhE8os2rLOyeekFfiR1dmADHKYJxAMTcUcAlt6S420EKyxO+q3ak5V22yaJZqSB/4X8l7H00xT9s+2DlkFfafXoOK0nzDPS1AY94ZBJIDuqArJhuq/qf4UsD1ILx4Rfc/ituE5kqHwis7V9DFkrS8ZbRBqWfD5uy+vPwi1A5C1nj6eQPIrB6LUVaQ4lde7eQ6M5pmXxO561lPsGh22PO3A6uuepUDBj7dxU6yWXwwVTyKQLv1lcMtcPu/OQPWif7vHAC62C828kDD3dvtIuESNYxvTMmyJVxVrNZ1FBmZvP8GlTYcw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(19092799006)(22082099003)(261026140227099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RkY1c2E5K0VtNWx3UWNScEttYi9hZUZ3SnhYcFphN09JVnR4Q0pKeGMxSXIz?=
 =?utf-8?B?MlNpZVl2ekpBd2xNM1MrV0hhM1pCdi9IbDA1QmcvejVLemR5NWtNS3RIRXhJ?=
 =?utf-8?B?ZDRONUhLdWlaRHRnV0FQSDZwb1BTVjI4WlpCN3hZaWJrZ0QwbnhEQitId2lU?=
 =?utf-8?B?d0tYa3FNVnhNNnVSUEYzMmN0dWxHdmVtckc5b3ZGTlRRRzZCd3NYOCtPdVZI?=
 =?utf-8?B?MGlHekNEcmtUUGpTV1o1VHdZc0IrU1V1cWZvaDVWc3RYUTdxK3g0N3A4NDJv?=
 =?utf-8?B?Q0l3WFpIUDB1cWpJaTdUSCtocG9jcVdCRzdndTVpS3l5aHpHUVdSTmVMN0pr?=
 =?utf-8?B?cnU0WTdTYTdVSHE0K0FYVXpGNEVnOEVNYk4zVmF4N0IvUS82dEU3bUlOM20z?=
 =?utf-8?B?bGJlL1J0TXNUMDVJelAvQ2E1amV2MHhQRmdwd1cxWDB5NDNWQWVoUGxYZlRk?=
 =?utf-8?B?MFNlRHZyTG5RL1BhVVJlODRock0xQTUzWEdGeFVhQ2ZhcVZCdStzK1JZaWc3?=
 =?utf-8?B?RnRMTXhPSzRrQ0Z6cmpSdFJsOXp3Y0tPdmQycVlXd01yYmFkeDhFZnFVeVRU?=
 =?utf-8?B?dTRsODQ1bmsxencvc2lWZ3VoSnJiNkVJM1hIQ3FsYUx4amw0OS9NajR6aUdn?=
 =?utf-8?B?NTdKb3pSRGl0Q0FQajlyODRmRXJ1ZHdMRFAvdjIrZlZtcDk1N3FEK09wQ3BM?=
 =?utf-8?B?NVo0SXdiSVNLZldTeFNxclY4cXBsdVlDOGVZRFJNMWNnQUZQcGhjTXd3U29l?=
 =?utf-8?B?UDB5SWU4dld6YlNnZzgvYTRET2hqZWJDOElvVExBNzh2Mm5OQzA4eUdpZmVM?=
 =?utf-8?B?c0hGYndITGJSTzZlck5wNDhNWHZsTTVIOGFUdVhOWDRlaDFsT3BHMUdIWkxr?=
 =?utf-8?B?d1lEeW9jTXM4YWs2blB4NUYxV0lvcWFORDZZNnFScm9taStHMURBb0h0Mkdm?=
 =?utf-8?B?R2xaZHFhNHYyNGVXVlUrR1M1aXNOOUFIeWlvM2pqcTNmMlExUCtsRS9kV0pH?=
 =?utf-8?B?enIxYjB0OTg4N2JqMzRHVXNDMGZ3WEsxL1BYYzBOeVIzVy9nWVR0bVBPdkZy?=
 =?utf-8?B?dWRCNXFIMzRyTG5QZlUxbG5JbUdzS0psOWEybUxlOVQ4WEpEbW84dU42RU5a?=
 =?utf-8?B?K0cxbmVTRU8xL1R0QmdrdTJoSEFhVi9RY2RlT3d1dmdyUWIzbTBEMkFqL0g3?=
 =?utf-8?B?enp5cVRneHZRWm5GQ1dUNkNtMlhDZkVhbWJZdmxoSzNQNms3S0l5dmtXbHRk?=
 =?utf-8?B?SDlXTjlxZlZORE5Mejd0YVRmWTRXN2dRYTlpZUZJL05IOTdzSjRQV2Iya2VW?=
 =?utf-8?B?WTZBeGF4VHZIa1RzY2FudjUxZXYzYUc1a25TV3Yrai9MVVgwS2lOc1QzWHhY?=
 =?utf-8?B?aWE0bk1LQ1Z6MWlYK2JHRXh1dFQ0MGxvVFNuU3ZEcCtlQ0svajdPRURtZVps?=
 =?utf-8?B?RTFlbVEyTmdjdnZQRWhncXV0ZEIxcU5TUTZNZXVxdlI5ZTZiQXJpSDRSNDI2?=
 =?utf-8?B?UkV6V1BjakZqa3l3RUNtaFpBQW11NG9QS1JGMEI1L0NLNVVqQkZzSUpFZC9P?=
 =?utf-8?B?Y3Q1NkFHTVkrakt1d2xkRGNYZFJmcFZrU3RHNlhVOUtYWFE1WjQwN3dRRk0r?=
 =?utf-8?B?cXIya1JKY2dpMWJxcFpPZ2hVbERCK3Qya0NBNTNxbWd3Z0Vqa1E5d0FCU214?=
 =?utf-8?B?V2RnRE4rZ0NmeXh3ZU5ZVmF5clFybFV4bDU4L1d3QTN3R05Uems3WkRQL2FW?=
 =?utf-8?B?SEY2ODhhU3N0NUJXNWRSZitUTm4yeXJoMzhpa2ZHTTdYMjFkaEZ5YS91R2h3?=
 =?utf-8?B?cWVTZmxKSzBad1JZSHllaGpuSkYvNHphcTFiYmpqOXhQMlhYcXBHWHVEdjY5?=
 =?utf-8?B?WXVWNmx6RGZ5bUdzUklxUUpiQTIrd0J4anN1ZnRhd3JXaUVhMExxQXNUS3Ju?=
 =?utf-8?B?V3R3NnBlRWJ0QlFwbFRzV3BTTUJYNXZ4UW9BbHIrekJLOVdpNkdSdDdVZ1Vk?=
 =?utf-8?B?UU95cWdnWnVvVjRZeFBMSFI0d3lNaDhTSlVZQnhwYWRYd0xPM0FxM00vQm1G?=
 =?utf-8?B?THh0Z1pMRUVGeDh1RDNRNjFxWWVONWJXeS9Wa1h4V1llOFFNM0F2SVR1V056?=
 =?utf-8?B?MC9rTWhWeVRLRVRPQmFndVdCTWtFQVZRalhvcFJtK2JpdDFnRDRDZkJiQlUy?=
 =?utf-8?B?WWdFZUd1R05uOXFUU2tQYWpXV0pRemV2Zm0zYTRFcVJ6Q25JTUpVcm1CcXp2?=
 =?utf-8?B?UzBIb0NWMGZsZlJHVkwrb2xCQTZvaVo1cGlyWncxTHJtemNLMFRwY0M5NUtm?=
 =?utf-8?B?K0pYUnRIWnZybHVSMUtRK212VVRraEVMdjVYVjUxazhnUVZ4bUZUQ2V5bnVu?=
 =?utf-8?Q?fCU/UGyTHcWdQ12dHzu2TSdcQsJi8yT+Gvs6j6Jy9d9Zm?=
X-MS-Exchange-AntiSpam-MessageData-1: 8s+XBtXSsCSJ0iuCXYiBx9kPKWuTjhQ2+W0=
X-Exchange-RoutingPolicyChecked:
	MFBZR/YdNU0jIlU2g1FQj3sH+gFJmhpzsJDQxznBovldW5HIuXAIqLWwWkAQM4LygTkPdWtQnvEWP1eGJQzgpB/QFPtPyXUmBZcpbgDNo9CLlMTIIrV6/kdC0TacsBFNXFUbU/mkBsY9KawPGZBmkDjRp6r98styETmMn8FiMAjcV6WdbpkGqN6iWY/iE6qIzNDmJFzE5MnvtuM6kXG3SOxpxhZSle2VdXn2A9pwOQ2x8es99RIw/ReRPT7nWG9tYjKRgRQklr4FoqeqjzKe5dphmHJTmrs4+7F2DM6iVIgYMF1FvsRWXS9gkz34uItFDYbTyRj9hqDf1034T3VleQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	v4n/bKK9zbv6CujA3iW33TGoB9sZH3eYXYSSJgW+5a+u+07h8QSQdfkCt/TVCZaOk7RA/Z9PO4rCN0JuhHbmszj3DNoycY7FOCQsyZ7UfexOxrGqE1X3ttbdyS8fPpsOrx4Vj4ZqnIGc8oivnxPQO0WoIBhm5ffPls8llsQmAutq6XkhwMj5G9HcEHyPL8Bv+Ao5Eo5leQ4yEadWhNLtR06l2KKSrd82aHRsXONEpSZwlfm3bZVrDU67tae1f38TM+E1DenLXtl5c8tUL8cd998d5um/7e11ED6ll+NpxTJ6PMyysU78mUYbtYzLG3rpUoNYhpOvN8ZOgaBclfGd+9K1Lc4+QGMJ7hFNfWdMqf55kewZfggDzRTYsDEzT4jATCfmZNsEs66zWdKM21jsl3TjdstqjWK3kCWStCDKcTteA4sf7kxREljRPWCsuRAh0whGrEzqU2wNLzM+r7LKdpbD9TybZjmCvpFP4BtSA+zjiAQ8tMVZTKlL7MiBjKvj5WvJBNWeJccJ3ozRvgVjJaZAsfBSM2IbUohApu8dY0oA6DJojtkLCSL05FFHI+IHcaFI/DTVJwzPk+B3OaenqQbSbybq8NTdRcq1NuX3Nqnc5lu0OHot6zMDXgTQqFNK
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a0515a7-4499-43cb-865f-08df55ede84d
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:14:00.3896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nuMEzpnVeZ1ZgRGg1AufhAe1RDLWEE678iSYGYYvYIRyysWTMiovKNFdlaTDPO+wXu3TxmzuNpbmT2ps9xB1iOkRNsCgSuudE2MelQgPXiQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR04MB7936

On Fri, 04 Dec 2026 18:59:57 +0000, Miroslav Cimerman <mc@raidlab.org> wrote:
> btrfs_zone_finish_endio() finishes the zones of a data block group when
> the ordered extent that ends at its capacity completes. It assumes that
> all other data of the block group is written by then. Without the raid
> stripe tree that holds: btrfs_finish_ordered_zoned() moves an extent to
> the address where zone append wrote it, so the extent at the end of the
> block group is the last one the device wrote.
> 
> [...]

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

-- 
Johannes Thumshirn <johannes.thumshirn@wdc.com>
