Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630060;
	b=p7/xOdyugwuEEm+voEO4sJ/IQMANz7iVhtY6lnoRL1c2tZRgAzcv1AtDPEKV6yjtTUwk
	 CtW6YsSSarrFQfFoYyCv1/4Q2Wm6wTLz0YevxX0KHEnyyuwwLKNBlmX0SeS156SZpi/5T
	 JPurvuKxXcnuKnKGCsiPGdKaDJoh/moFQ83tr1oLneQ9kYCOjXHWigqpykURJVxSQaPpy
	 ddSHCzNv7VL42VWQSJIMtx0ZZ94HCqyuAZjryfZwzmsO5HcBQhinIV3KLiT7auQ8UUUwA
	 YncPm26JpJfrWcLcATTNttt5cy2sYMP799M2BuqGo/r7X+pcFt15IpHQrBOKuYMX+5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=yjJ+hGD74q2xo4zN/CrauDLUyY9fmE/yA7taFCOlZDw=;
	b=JL5HLPI06P5PziuyQTTNiYAVuO3ruXwCmY4ifnLMJ7oc9DkHEM9/0NHiPYhuNE0yO4cI
	 ZsOH30//p65P49FUDCP9Q/xES11aw76LTNUfdB5i5QjyjUrCFZRAWVk2Ft0HhhKsFS4pF
	 ZCJL6tmYfALU71wsSR8Gc+/rCt90Vw6B0IDi5vVf8q6N7fF3YnfhJ8CUSygYKAH08cvgP
	 YuySosteEQXzNws4PCR7CNek/RFw7tgB6UXEENq2pa5bWi8+BGhWTPZkrRDIPQWD0WUP6
	 ko2nl/KlbUn1MWk64C3ax3SuzNoKBTerwVQ44SbeXsyCsxCkHRBQeg8ss4X5JaKMDxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Ek6BDJd4;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="jItG/QKF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8566C606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 07:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8566C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Ek6BDJd4;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=jItG/QKF
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796630059; x=1828166059;
  h=content-transfer-encoding:date:message-id:subject:cc:
   from:to:references:in-reply-to:mime-version;
  bh=2NzrhxOgZPwD1ZtXI0Sze7yODdmR2JxqtKvSxxYN3UY=;
  b=Ek6BDJd4MnSHnge+oWSz+7uIwHRU9rwAquT/Ffeexy2NnDKpb7s3Rm/7
   1hhy/U3oAqjizRNoaBzeNsbk53WfyDAKRmx4/SKylx57zDAGT4lxHEjgl
   jtVJUMlvy8AusQZDmq79/cb0lJgRldY3gkkWw9xQi/yc2CO2aUQHidsx8
   r65puBrdF8CFBYjlVMha54ilx4qLngdXApZ2xXdDjWeubiBwXmeFeBM7n
   COBUvxNvQrSqBJnN7bYenqigJvlMb1RiKMSte38aBG2K2TsrPoNgk38cv
   4NdZXN6+tOczEHiRQYQHz4LIscvdHzPpSiv9hb3TeFUOokKir2OBVIUg7
   g==;
X-CSE-ConnectionGUID: i7X/LkuDQNGUPpLSoAp8AQ==
X-CSE-MsgGUID: 3ljQ5rWrSViQaLUlL6ZkqA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794844800"; 
   d="scan'208";a="161037990"
Received: from mail-westus3azon11012062.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.62])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 15:54:18 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NhjEH7ZVpfc50RD7MGsVmqr7uU9MH3Y4VnRy8241UnwJnrLIWsoJYcUldeHJMdoEm/zrciqYmTfeEx623cTAYc+b+5F/QlH4MLivCcZmu6X9/S/P6n1+mrrRPLWWGR7nCtC+2k8c0j3fLfjfz61MsgyfxKLPvFlsL0m1rSRcxTi0iiKdGM4+zNiLDTJH0ZboUtjcTMtQ3P3oa1yLRBCwQ8rUIhGEHnw0D7WTI80bCXkR5wAoX+7IpdxVKYx1eTZuVjUsKu5cAqAGKikt5r/Cm21DTuVEp+xtZ9XUvDWSKnTMo7AhIr5WvEYWBE8Vc360RpB5JQF23S6GoypLQ+vu2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yjJ+hGD74q2xo4zN/CrauDLUyY9fmE/yA7taFCOlZDw=;
 b=IpU9JcRaMlLKHzyqOVDpwW4z5/mrU6vBCI/owTb/Q8c2inR6Nbo8F2Pj7SacRHubjvGJLqNx8gScFPlP1zDLqn1YBGUodTRjdRkE1W013falMzkz0ojUyaODxeOlFge91rC76hdBAtbJWASfmg+5tfabfTLE0VlQZx66Q8vnqV9b1h/X1Zhfh6w5HqVzEGdNg7Rf6AIw6fV5ykmKvq0hrojukGbS2rqGyreQiKu6zkluxejT3UB+yue4+sJbm6jQZknu2z0UKf93lie0Siv5jzrCAr3jXjUFdItLAFy0rsXwZahJqKpsyBaAxEEdhuJGLEuvI204gMZFFYLylCkWvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yjJ+hGD74q2xo4zN/CrauDLUyY9fmE/yA7taFCOlZDw=;
 b=jItG/QKFDSG77mtidV0qBo7ajgvem1xo6eIfMiIQjCc0uGULk4LN1zAWiUx/Atao8dZ/8OoBVizfvWVsGXK+X8C17QgkAaG6OBZOH6Mtyk3ftX4oE5mVWtuev/1QLNBvK7IRf92NaRq4/bch9hfwQz1WqMDxTIF3yg7J2rB+rKE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from LV3PR04MB9258.namprd04.prod.outlook.com (2603:10b6:408:26a::17)
 by BY5PR04MB6755.namprd04.prod.outlook.com (2603:10b6:a03:22d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:54:15 +0000
Received: from LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2]) by LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:54:15 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 16:54:11 +0900
Message-Id: <DNEC777IX104.2TKTWFORBX5RL@wdc.com>
Subject: Re: [PATCH v8 07/27] btrfs: zoned: use the regular allocator for
 conventional metadata block groups
Cc: "Damien Le Moal" <dlemoal@kernel.org>, "Naohiro Aota"
 <naohiro.aota@wdc.com>, "Boris Burkov" <boris@bur.io>, "Filipe Manana"
 <fdmanana@suse.com>, "David Sterba" <dsterba@suse.com>, "Josef Bacik"
 <josef@toxicpanda.com>
From: "Naohiro Aota" <Naohiro.Aota@wdc.com>
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>,
 <linux-btrfs@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261125102956.266389-1-johannes.thumshirn@wdc.com>
 <20261125102956.266389-8-johannes.thumshirn@wdc.com>
In-Reply-To: <20261125102956.266389-8-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TY4P286CA0021.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b0::6) To LV3PR04MB9258.namprd04.prod.outlook.com
 (2603:10b6:408:26a::17)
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
X-MS-TrafficTypeDiagnostic: LV3PR04MB9258:EE_|BY5PR04MB6755:EE_
X-MS-Office365-Filtering-Correlation-Id: b0173817-0645-43d5-2035-08df54374a54
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|19092799006|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	sXQ/P+n2cIeGc5HkZQzWe8T5b5Z8fMoARq4ayJPPRluwOHKdEW0G/3Bfd6bv7/A3kvyFx2OVBpFy1Uuzw/NSDkrITFgkxn7UJfMU1f7prZA9gTMCL6w5NrxMACbMomQjQkJ9QWE32+3KSr80DWZyJLOfmgQB4OLEpoGjFv+dvJc3/hyyEHT0dXDneT871GFn/Ksr3L6ZMsumssMB20xITCj/UTU5zbvUBy67s5XLVfVDGHxofdJR6+zhHhE9lkPXxG9n343kxNsIYEuVUfzyhS+BoYOc9QKQ7aJUMuoNFmQOp2yzN04YL9ITGH5HdWl7caHSlnQTM0ke84sQAXnKm8B3wIkG2AO8OR+lx+bu2ivNcc+NnZUGJ8YZ6Ql+uF/vJnog67WtL7nqVPxaGHAzFA//4KYNi1Osq8Oxa6gLfH2bPFJ8S9rM9QG1h4UnbrK/s6D+SlPI6F/9uUbEvPtURv5gq/Oy+oDbtZ1Gepu/CWXTUFnrQFiiIRXwq7/1D6sXRp3XjpSomJPnTnpzb5LQ8rLR6yQpMuHR5cUXFDk5rNiKmE50bmOIWLxJy7ps2oaV9OvlQJDpaHJzK8Gv9kq2aNf75CF3LFCuc5o/umkmYzrm019qS47WBh0+VQXpzD6zfFeGlYcrcG5wYNX46snMrb7pc3l2E2SNPvyqo7hp2eI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR04MB9258.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(19092799006)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QlVYdkFESzZMOWVTNThNVW1NVDRtbmtoQXkxMWdiUEsvOEx4RFhxVXZERndT?=
 =?utf-8?B?blI2c1BKeStGTDl4VWZhZFpsTUFDdHczeTltS2dXWVNVcVF6aXF2dEhQWjFL?=
 =?utf-8?B?dkR4OVZrOTVlbXRxRFFEKzdBSUd1QkZ1UFBaQktyNnl1ZjhqdTUrOXlYY3hI?=
 =?utf-8?B?YVJJVmltaUNaVEZpZTFHYXE2SzczOUxPZVdlWkNMVlJKazdLU1ViY1pjakZS?=
 =?utf-8?B?dEpUaWxrbE1XMi9tVWNpdG5lRFFORkRzZ255cHViQlJTM1Q1NEtTbXJpYjQ4?=
 =?utf-8?B?YmpWeG5xR2I4WUZUdzlOaUxSS2l0SmZyRlp4dUtscHlrbzZVVnNUYlpVcHd0?=
 =?utf-8?B?aVFrUlhzeTNFbkxOTEF5VVFIVXBCYThLQmp4UEVmRW9IOVpjM0ovR0ZERHYv?=
 =?utf-8?B?ZkRramE1dWI1endXOENaSXRoTTBZTHdrbnV2R2hCL0ZpYjN2d1FFRklLNHRD?=
 =?utf-8?B?TlZmWVdWYUZmM3NSRGVjK1QvWUlKV0srSWtUVGJKZXB3bmRocEFVZHZQQVNw?=
 =?utf-8?B?dzRQd1pUeXZ0ZDYwalI0ZnpBT1dmYVhWdk9WMzF2ak5MMGVBNVBvRVIvL0th?=
 =?utf-8?B?L21va0I1Vjl5VXBpbGVIdmF5SkgxZXZ6VGpyL0VZb0RtM0lPZE1qRkNTdmEr?=
 =?utf-8?B?c0E0SER2RWNJZ0w1bkJycUsvTjF5Z3RYdnVwM1ZGTG1nTXZobGg2NzAyc1kw?=
 =?utf-8?B?ZjZ4ZHpOR1l2ZHRZWFIySDBQNXJqcFJzSVBzL29jZk84ZWpLRWJLbzZaSGN3?=
 =?utf-8?B?MVlMSjRVaGVvdGFtRnc0YVh6MGdWczRsMXRlSnFVQXRJLy9aWWkycTFqb1Vq?=
 =?utf-8?B?V1RWblExMG92a2lUT3c0bVE5UXhsUDFrcnFXMWZjdysvLzdEM2xzYUVFekkx?=
 =?utf-8?B?WDJhcnFOeUNLbFpyQ0o4MGMyQlVpWm9KNFNyTm1aSHZxWFowdCtUNGl4SDc3?=
 =?utf-8?B?M3YrMzByUVordCtTa3FPOURRV2dJMGxTTG5nZ1V3d1lMeHlrUzdtRmFQV3M0?=
 =?utf-8?B?YStoRXFkZVowSFg0UjVxTDBpUmxTd1hScVRCcFpJTU1YTmVpLzE4bWttaVJn?=
 =?utf-8?B?NUhuNkx1NC9vdW9YTXRpMlhITVZ5MnM1bW9vZW5UVnBvYWNjaFFTWlpoWnVU?=
 =?utf-8?B?cXdGRnZDNEdtcEhpUmFSQWVuOThtWFJzVG9hZzFjZVpwcnJobm9oOVdBNzZY?=
 =?utf-8?B?dHZUdjNLQ0ZQYkJLY2VpMUZKT1BUTVl4dVp0eG84MndMU2FsRXpyVGRYKzlV?=
 =?utf-8?B?eVFVQ1N4dmpaMVlmSm5US040T2ZLdmZMdDYyMm54cHNTNHRqQzBMb1BEQWEw?=
 =?utf-8?B?TVVZc3I0VnF2QWtMcjdxTGdNZGI2UDR1N1NDRGxOdXBicHhaYlQvMDhFNU0w?=
 =?utf-8?B?cDFOUGdBSUt1dk53ckFRQ3BWMkI5azdhQjZ6Y0lRMlBGSkd2VGxqUi9ZTGN2?=
 =?utf-8?B?UGNYNGlNZS96VU1NWnpOTHNCVTNqRDNoTHVKOUZOMGpmSWtzWXZpck5HNlAy?=
 =?utf-8?B?NWVUTVg5S05rZ0RhRU5zTjF0N0ZpQmdPaThheG16d0ZHaGU4ckJiZFRieUpr?=
 =?utf-8?B?cm5OT1EzTmh5OTczS3VoSzFieE50RGdtMXg0cmJWc28wQkJReVZEdnhwa0pF?=
 =?utf-8?B?UjFEZ1htN24xZW1iYUUzVlBOMWxycnByUDMwdFFmRmQzeDRmNGpOTytSQkFB?=
 =?utf-8?B?ZWh3cnNSUXpnZFRtLzVNc04zbzdpWitHTGkrS2NNbU80bGRXVVBraTAzdW9G?=
 =?utf-8?B?aTl4NElFV1FrbTF1cHIzeW1mdzBKQXJpTjdYRTRRSGpWbFpmSE5zaFJrdTJi?=
 =?utf-8?B?eGdlQWUwUHNHU2JGUWczczJUMzZhVk1lNHVHbmlKNG5KMnlEVmM3WjMzMXVI?=
 =?utf-8?B?QWlqUEV2MlYvUTlPc0J3ekc1RE9nYmpZTHpmUnlFei9KU0lCOWxaRjJBOHVN?=
 =?utf-8?B?alc1T2ZUeUVTeTdXSmFBTGlTdWFUZEVsNTI3VUlEazIzbGJiOEJ2R1ZmWmtq?=
 =?utf-8?B?R1FWOFhIbU9TazFzME4wOWpJK2lXYzlzY3FwMm5BMnRldVVsUkh3YjNqOEo1?=
 =?utf-8?B?TVJNRXN0b1NMUU4yQUVBZENobHk3dDZ4Z2VCQUh3bGRKL3BaRkxIWWpOVDNQ?=
 =?utf-8?B?V3lJS2hMdEthNkw1Zm9FZkc5YmN6RU81NFlla3dmTWdrc0JJTFBYNkVWdktx?=
 =?utf-8?B?OWFkdXkwUjJZM1h0ZEdTUmEyaG1FLzhmdVhDcnVQQ0dGNUc3aEZYVFRUSmxW?=
 =?utf-8?B?N3o0ZUNoSHR2Mzl6WWZNdHhZY3drbHFjOGVFSzlxQkRpQjlEMXc3dzFSTVNU?=
 =?utf-8?B?R2h4V2wwRnRGdmVIeWZ5c0dxSExMSUNSRXZhcmtpUUNpaFRadkkzMVNGQ1Bp?=
 =?utf-8?Q?JDEunfLywx3xpr2xZm72PhcbCxUO7reHGrvS70qN6L5ix?=
X-MS-Exchange-AntiSpam-MessageData-1: 9HF6Hx3AHxODHw==
X-Exchange-RoutingPolicyChecked:
	EH3T/Sv+TeewofG3MibbkPWZpJWO5moY5H5ifi/m6x+ZKIvoenzf3HGL8dOOXVfDGRYMTpXymQeae9KACX0aqopTrv/kyOn33huLal7wmnTZzyu4uUunjoMs3zUb1Tx1EPn/DUDxrNmoqwyNl/bFBYIbkntTevHF7vqae4LNptOiINR5UHmqxJyRQHaZZKh0uCn6V3zzD0yl46J4B0QuwdboyTu/iiQ8utH2dyA/8ZBqVH7pRtHX+t4cp+1zXQyaATmnnT9SGIqwgp4KFkahEaX7M8CtTufz852er+yFI4yyUXNH+5PbJ9IWf/2V08DYBq6xMg01XouPISw/H8gcDQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	B+FVEJ1QlKHdYVt5PqyBUNh+MiSRC3tvuVFP+wZ4X6NDl71SvO+yUT8leF9A46JgMzfgArJuhnrCFr8juuoxsnlNclS7m9r2pXejlussFPzrR9QIHb6DLQD/7Dfc2huS3mavNNnd7rBvIB8p171TSzCsZwTIERSxGd4XDllCrkJvgjEYPAcihfwhsXTBB2TXqKi9lPobHuxoKRSX6emmAANTguXPFmC67MiAz7A0JduNKwKszGhyQ9SemvFIRXF38YJvzyCwZIos1/0HXZ19D0IBg2QLz4SsdP1mxQP8dQjB7nt1N4Nh+g3ZOvHlQTBXSJ58TumG/Ws4VlyNo5m7jSnVkaYEC/KbDCCIibiSOh7o5gGWQe6nwREunDfLxNGcffw4Yyef8avGDYJG7QW6258OD3Q85OsKG3+vGxdgw4qxjaEEQaxLqc8DwSCJUaWsFek65wx7ooI4aWhNg9uuXdEe72zQ4/vYiWDDpk/2xL6G3b3rUjk/sh66VA0+AlOwiImBdUdwv6OAoiBzBAdjVaqJJe59yJBvyh44TlsEyNVlTXuoeFA2BkTPiNdjOb2/mvLcjT2bUIK8Ma0/BAckDpxiMBidj482RWw/6jbELulJ2RqXWTGhNo9SzaqMHoc1
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0173817-0645-43d5-2035-08df54374a54
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9258.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:54:15.7910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: okw8FCljxYH1MBFGeYl9ZHFuc5Zu5fPePD1YTzOODETjSOCoCX1uGZlFL5t5ECDerToVxE1zwTpihOCDFjUWeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR04MB6755

On Wed Nov 25, 2026 at 7:29 PM JST, Johannes Thumshirn wrote:
> The zoned allocator hands out space strictly sequentially from
> block_group::alloc_offset and accounts everything freed below it as
> zone_unusable, so freed tree blocks can only be reclaimed by relocating
> the whole block group.
>
> A metadata or system block group backed by conventional zones only can
> be overwritten in place, so it can use the regular free space cache and
> the free space cache based (unclustered) allocator instead, and freed
> tree blocks become immediately reusable.
>
> Pick the allocation scheme per block group rather than per filesystem,
> replace the filesystem wide zoned tests in the free space tracking, the
> space accounting and the extent allocator with a check if the
> block-group is append only.
>
> Such block groups no longer need an allocation pointer either, so skip
> calculate_alloc_pointer() for them when loading the zone info. As a
> consequence they are no longer marked active and put on
> fs_info::zone_active_bgs.
>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>  fs/btrfs/block-group.c      | 16 ++++++++--------
>  fs/btrfs/extent-tree.c      | 33 ++++++++++++++++++++++++++-------
>  fs/btrfs/free-space-cache.c | 23 ++++++++++++-----------
>  fs/btrfs/zoned.c            |  6 ++++++
>  4 files changed, 52 insertions(+), 26 deletions(-)
>
> diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
> index 77bc4176cb3e..622b9abbb2d8 100644
> --- a/fs/btrfs/block-group.c
> +++ b/fs/btrfs/block-group.c
> @@ -956,8 +956,8 @@ int btrfs_cache_block_group(struct btrfs_block_group =
*cache, bool wait)
>  	struct btrfs_caching_control *caching_ctl =3D NULL;
>  	int ret =3D 0;
> =20
> -	/* Allocator for zoned filesystems does not use the cache at all */
> -	if (btrfs_is_zoned(fs_info))
> +	/* The append only allocator does not use the cache at all */
> +	if (btrfs_zoned_bg_is_append_only(cache))
>  		return 0;
> =20
>  	/*
> @@ -1458,7 +1458,7 @@ static int inc_block_group_ro(struct btrfs_block_gr=
oup *cache, bool force)
> =20
>  	if (!ret) {
>  		sinfo->bytes_readonly +=3D num_bytes;
> -		if (btrfs_is_zoned(cache->fs_info)) {
> +		if (btrfs_zoned_bg_is_append_only(cache)) {
>  			/* Migrate zone_unusable bytes to readonly */
>  			sinfo->bytes_readonly +=3D cache->zone_unusable;
>  			btrfs_space_info_update_bytes_zone_unusable(sinfo, -cache->zone_unusa=
ble);
> @@ -2559,8 +2559,8 @@ static int read_one_block_group(struct btrfs_fs_inf=
o *info,
>  	}
> =20
>  	/*
> -	 * For zoned filesystem, space after the allocation offset is the only
> -	 * free space for a block group. So, we don't need any caching work.
> +	 * For an append only block group, space after the allocation offset is
> +	 * the only free space. So, we don't need any caching work.
>  	 * btrfs_calc_zone_unusable() will set the amount of free space and
>  	 * zone_unusable space.
>  	 *
> @@ -2570,7 +2570,7 @@ static int read_one_block_group(struct btrfs_fs_inf=
o *info,
>  	 * in and be done with it.  This saves us _a_lot_ of time, particularly
>  	 * in the full case.
>  	 */
> -	if (btrfs_is_zoned(info)) {
> +	if (btrfs_zoned_bg_is_append_only(cache)) {
>  		btrfs_calc_zone_unusable(cache);
>  		/* Should not have any excluded extents. Just in case, though. */
>  		btrfs_free_excluded_extents(cache);
> @@ -3252,7 +3252,7 @@ void btrfs_dec_block_group_ro(struct btrfs_block_gr=
oup *cache)
>  	spin_lock(&sinfo->lock);
>  	spin_lock(&cache->lock);
>  	if (!--cache->ro) {
> -		if (btrfs_is_zoned(cache->fs_info)) {
> +		if (btrfs_zoned_bg_is_append_only(cache)) {
>  			/* Migrate zone_unusable bytes back */
>  			cache->zone_unusable =3D
>  				(cache->alloc_offset - cache->used - cache->pinned -
> @@ -3734,7 +3734,7 @@ void btrfs_free_reserved_bytes(struct btrfs_block_g=
roup *cache, u64 num_bytes,
> =20
>  	if (bg_ro)
>  		space_info->bytes_readonly +=3D num_bytes;
> -	else if (btrfs_is_zoned(cache->fs_info))
> +	else if (btrfs_zoned_bg_is_append_only(cache))
>  		btrfs_space_info_update_bytes_zone_unusable(space_info, num_bytes);
> =20
>  	space_info->bytes_reserved -=3D num_bytes;
> diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
> index 14d3cbd00f24..213331042d08 100644
> --- a/fs/btrfs/extent-tree.c
> +++ b/fs/btrfs/extent-tree.c
> @@ -2896,7 +2896,7 @@ static int unpin_extent_range(struct btrfs_fs_info =
*fs_info,
> =20
>  		if (readonly) {
>  			space_info->bytes_readonly +=3D len;
> -		} else if (btrfs_is_zoned(fs_info)) {
> +		} else if (btrfs_zoned_bg_is_append_only(cache)) {
>  			/* Need reset before reusing in a zoned block group */
>  			btrfs_space_info_update_bytes_zone_unusable(space_info, len);
>  		} else if (return_free_space) {
> @@ -3685,8 +3685,8 @@ int btrfs_free_tree_block(struct btrfs_trans_handle=
 *trans,
>  	 * contend with.
>  	 */
> =20
> -	if (test_bit(BTRFS_FS_TREE_MOD_LOG_USERS, &fs_info->flags)
> -		     || btrfs_is_zoned(fs_info)) {
> +	if (test_bit(BTRFS_FS_TREE_MOD_LOG_USERS, &fs_info->flags) ||
> +	    btrfs_zoned_bg_is_append_only(bg)) {
>  		pin_down_extent(trans, bg, buf->start, buf->len, true);
>  		btrfs_put_block_group(bg);
>  		return 0;
> @@ -4037,7 +4037,7 @@ static int do_allocation_zoned(struct btrfs_block_g=
roup *block_group,
>  	int ret =3D 0;
>  	bool skip =3D false;
> =20
> -	ASSERT(btrfs_is_zoned(block_group->fs_info));
> +	ASSERT(btrfs_zoned_bg_is_append_only(block_group));
> =20
>  	/*
>  	 * Do not allow non-tree-log blocks in the dedicated tree-log block
> @@ -4191,11 +4191,28 @@ static int do_allocation_zoned(struct btrfs_block=
_group *block_group,
>  	return ret;
>  }
> =20
> +/*
> + * On a zoned filesystem ffe_ctl->policy is BTRFS_EXTENT_ALLOC_ZONED, bu=
t block
> + * groups that are not append only are allocated from with the regular f=
ree
> + * space cache. As prepare_allocation_zoned() does not set up a cluster,=
 this
> + * always ends up in find_free_extent_unclustered().
> + */
> +static enum btrfs_extent_allocation_policy
> +bg_alloc_policy(const struct find_free_extent_ctl *ffe_ctl,
> +		const struct btrfs_block_group *block_group)
> +{
> +	if (ffe_ctl->policy =3D=3D BTRFS_EXTENT_ALLOC_ZONED &&
> +	    !btrfs_zoned_bg_is_append_only(block_group))
> +		return BTRFS_EXTENT_ALLOC_CLUSTERED;
> +
> +	return ffe_ctl->policy;
> +}
> +
>  static int do_allocation(struct btrfs_block_group *block_group,
>  			 struct find_free_extent_ctl *ffe_ctl,
>  			 struct btrfs_block_group **bg_ret)
>  {
> -	switch (ffe_ctl->policy) {
> +	switch (bg_alloc_policy(ffe_ctl, block_group)) {
>  	case BTRFS_EXTENT_ALLOC_CLUSTERED:
>  		return do_allocation_clustered(block_group, ffe_ctl, bg_ret);
>  	case BTRFS_EXTENT_ALLOC_ZONED:
> @@ -4209,7 +4226,7 @@ static void release_block_group(struct btrfs_block_=
group *block_group,
>  				struct find_free_extent_ctl *ffe_ctl,
>  				bool delalloc)
>  {
> -	switch (ffe_ctl->policy) {
> +	switch (bg_alloc_policy(ffe_ctl, block_group)) {
>  	case BTRFS_EXTENT_ALLOC_CLUSTERED:
>  		ffe_ctl->retry_uncached =3D false;
>  		break;
> @@ -4401,7 +4418,9 @@ static int find_free_extent_update_loop(struct btrf=
s_fs_info *fs_info,
>  	}
> =20
>  	if (ffe_ctl->loop =3D=3D LOOP_NO_EMPTY_SIZE) {

How about adding comment here to say we could have a block group with
CLUSTERD allocation + NO_EMPTY_SIZE left. BTW, in that case, we can skip
bg_alloc_policy() =3D=3D ZONED ones.

> -		if (ffe_ctl->policy !=3D BTRFS_EXTENT_ALLOC_CLUSTERED)
> +		if (ffe_ctl->policy =3D=3D BTRFS_EXTENT_ALLOC_ZONED &&
> +		    ((space_info->flags & BTRFS_BLOCK_GROUP_DATA) ||
> +		     !atomic_read(&fs_info->zoned_conv_meta_bgs)))
>  			return -ENOSPC;
> =20
>  		/*
> diff --git a/fs/btrfs/free-space-cache.c b/fs/btrfs/free-space-cache.c
> index d6bdc421f578..2fb475c24142 100644
> --- a/fs/btrfs/free-space-cache.c
> +++ b/fs/btrfs/free-space-cache.c
> @@ -26,6 +26,7 @@
>  #include "accessors.h"
>  #include "file-item.h"
>  #include "file.h"
> +#include "zoned.h"
>  #include "super.h"
>  #include "relocation.h"
> =20
> @@ -1384,7 +1385,7 @@ static int __btrfs_add_free_space(struct btrfs_bloc=
k_group *block_group,
>  	int ret =3D 0;
>  	u64 filter_bytes =3D bytes;
> =20
> -	ASSERT(!btrfs_is_zoned(fs_info));
> +	ASSERT(!btrfs_zoned_bg_is_append_only(block_group));
> =20
>  	info =3D kmem_cache_zalloc(btrfs_free_space_cachep, GFP_NOFS);
>  	if (!info)
> @@ -1513,7 +1514,7 @@ int btrfs_add_free_space(struct btrfs_block_group *=
block_group,
>  	if (block_group->flags & BTRFS_BLOCK_GROUP_REMAPPED)
>  		return 0;
> =20
> -	if (btrfs_is_zoned(block_group->fs_info))
> +	if (btrfs_zoned_bg_is_append_only(block_group))
>  		return __btrfs_add_free_space_zoned(block_group, bytenr, size,
>  						    true);
> =20
> @@ -1526,7 +1527,7 @@ int btrfs_add_free_space(struct btrfs_block_group *=
block_group,
>  int btrfs_add_free_space_unused(struct btrfs_block_group *block_group,
>  				u64 bytenr, u64 size)
>  {
> -	if (btrfs_is_zoned(block_group->fs_info))
> +	if (btrfs_zoned_bg_is_append_only(block_group))
>  		return __btrfs_add_free_space_zoned(block_group, bytenr, size,
>  						    false);
> =20
> @@ -1543,7 +1544,7 @@ int btrfs_add_free_space_async_trimmed(struct btrfs=
_block_group *block_group,
>  {
>  	enum btrfs_trim_state trim_state =3D BTRFS_TRIM_STATE_UNTRIMMED;
> =20
> -	if (btrfs_is_zoned(block_group->fs_info))
> +	if (btrfs_zoned_bg_is_append_only(block_group))
>  		return __btrfs_add_free_space_zoned(block_group, bytenr, size,
>  						    true);
> =20
> @@ -1562,7 +1563,7 @@ int btrfs_remove_free_space(struct btrfs_block_grou=
p *block_group,
>  	int ret;
>  	bool re_search =3D false;
> =20
> -	if (btrfs_is_zoned(block_group->fs_info)) {
> +	if (btrfs_zoned_bg_is_append_only(block_group)) {
>  		/*
>  		 * This can happen with conventional zones when replaying log.
>  		 * Since the allocation info of tree-log nodes are not recorded
> @@ -1677,10 +1678,10 @@ void btrfs_dump_free_space(struct btrfs_block_gro=
up *block_group,
>  	int count =3D 0;
> =20
>  	/*
> -	 * Zoned btrfs does not use free space tree and cluster. Just print
> -	 * out the free space after the allocation offset.
> +	 * Append only block groups do not use free space tree and cluster.
> +	 * Just print out the free space after the allocation offset.
>  	 */
> -	if (btrfs_is_zoned(fs_info)) {
> +	if (btrfs_zoned_bg_is_append_only(block_group)) {
>  		btrfs_info(fs_info, "free space %llu active %d",
>  			   block_group->zone_capacity - block_group->alloc_offset,
>  			   test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE,
> @@ -1852,7 +1853,7 @@ u64 btrfs_find_space_for_alloc(struct btrfs_block_g=
roup *block_group,
>  	enum btrfs_trim_state align_gap_trim_state =3D BTRFS_TRIM_STATE_UNTRIMM=
ED;
>  	bool use_bytes_index =3D (offset =3D=3D block_group->start);
> =20
> -	ASSERT(!btrfs_is_zoned(block_group->fs_info));
> +	ASSERT(!btrfs_zoned_bg_is_append_only(block_group));
> =20
>  	spin_lock(&ctl->tree_lock);
>  	entry =3D find_free_space(ctl, &offset, &bytes_search,
> @@ -1985,7 +1986,7 @@ u64 btrfs_alloc_from_cluster(struct btrfs_block_gro=
up *block_group,
>  	struct rb_node *node;
>  	u64 ret =3D 0;
> =20
> -	ASSERT(!btrfs_is_zoned(block_group->fs_info));
> +	ASSERT(!btrfs_zoned_bg_is_append_only(block_group));
> =20
>  	spin_lock(&cluster->lock);
>  	if (bytes > cluster->max_size)
> @@ -2803,7 +2804,7 @@ int btrfs_trim_block_group(struct btrfs_block_group=
 *block_group,
>  	int ret;
>  	u64 rem =3D 0;
> =20
> -	ASSERT(!btrfs_is_zoned(block_group->fs_info));
> +	ASSERT(!btrfs_zoned_bg_is_append_only(block_group));
> =20
>  	*trimmed =3D 0;
> =20
> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
> index ee315443efee..554c383adde1 100644
> --- a/fs/btrfs/zoned.c
> +++ b/fs/btrfs/zoned.c
> @@ -1969,6 +1969,12 @@ int btrfs_load_block_group_zone_info(struct btrfs_=
block_group *cache, bool new)
>  	}
> =20
>  	if (num_conventional > 0) {
> +		if (map->num_stripes =3D=3D num_conventional &&

Do we need this condition? If num_stripes !=3D num_conventional, we have
the SEQUENTIAL_ZONE flag set. So, we anyway have
btrfs_zoned_bg_is_append_only() =3D=3D true, not hitting this branch.

> +		    !btrfs_zoned_bg_is_append_only(cache)) {
> +			cache->zone_capacity =3D cache->length;
> +			goto out;
> +		}
> +
>  		ret =3D calculate_alloc_pointer(cache, &last_alloc, new);
>  		if (ret) {
>  			btrfs_err(fs_info,

