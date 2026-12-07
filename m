Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659703;
	b=biiD62b6Wm7jqNBsIijkMirYbg1rHvRxHX3dlYQzwJmu93UbpVkd7PyEcwuZeCFZ6/uZ
	 74+DoxhTKxrIm8jQWeasNjtggYllXBrcQle26UcnKFpRr+bsTVxp0pbaRc1rBF0gRho2J
	 ljbAg/CGd76o6N8bodQKdRJfV8qqriY71MnQ4Hi+pkhuPd31eg0KtoYl+kMPJifCxGrJi
	 UCstCzTQD2IvVa3v81BM1ZQmejHhqDa8l4Y5uvdmMTHwIwBGCA4Y9JVWbD8dIezsAmHjq
	 6kh1ag+gmC+mygK4ifUPXa6iPpycx9IeYo9WNuAznGuSoM6RzHGCX7aQ07Ul++nQ92Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659703;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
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
	bh=AOggEu9z9JDtBEpG4Ty+V2dCA83Vynlg9Tg1SBV8610=;
	b=c6dC5mMOBJZlJHyJjLrrr0XvhxXMllJElQPFR7/bxVBSpNGvTx03d/JIBi8N52msoqvs
	 XAvq4qbKPxMBStHUEvtUEW0hxNwm5Q/IstBsk8fOWfajnJIy7SHcwrHdcpN1mPh6YmFyR
	 6nk8wREKdORFw6czWIc6COtxKUq83Sv54VzgVhQ2PtL6a8AruHSRutawATiQOtoFpIthZ
	 02i1uqVDTUjyH15S54cImG9l2xQsByaLcKvJDHnjmB4w78TLsNqSVwqpxFs/CiCIozLtJ
	 mjzv4fMPIkD+xBGSOLcB++RTCYyols9DAjgW+FPO63h7UHyKfyQZXw9OKqgvUBZJoRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=j4QalIba;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=bxg8YjvO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF72606A31D;
	Mon,  7 Dec 2026 16:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=j4QalIba;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=bxg8YjvO
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796659711; x=1828195711;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ztcnHUmKZIo4L9FY7FKrYBrHcl3XmaVohoD/xnHOyC4=;
  b=j4QalIba7qzCJWJl20v41b9vY7IKhMvpJUe48nU3JZCYg/foAFkLrxYE
   5GyxALyQfDg87USJhpSc4UMZ/rS839lr2zd5rMvX5nvpdBJwEhWe3+0o4
   z2Xr9wsfcs+oDCMgJ2aBN+hXFhg6bBQFWV9uyhRbE2xVCq+smQxAEy996
   7+7vw0ZD2fZgZoI3G4li7gdV5IJApIe4gwPwN8p4mlVzvraeoDttrmrT2
   KZ44ES+4WooueF9vucphQzBV7KLDMKI5f/4RsHzC98IRDzDmCa7gfuP2U
   NLbpiu+RQkxz9nOH7b4m6nkUpsIbkhNmtE6SGZUFE3ysma9csWKzyJk+o
   A==;
X-CSE-ConnectionGUID: YFmfZrOnScSRC0Hc6xxnRA==
X-CSE-MsgGUID: 1uRUrXJ9TsG04XdVON5McQ==
X-IronPort-AV: E=Sophos;i="6.29,84,1794844800"; 
   d="scan'208";a="161070133"
Received: from mail-southcentralusazon11011045.outbound.protection.outlook.com (HELO SN4PR0501CU005.outbound.protection.outlook.com) ([40.93.194.45])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 08 Dec 2026 00:08:30 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=opmAIqL89KGiGRShEQhh9Ci6MBZxFS61fLH7gS2Wo4BOzZOY5NEW7sAXmt3FlSwig14kRT3PCMtTXKBbxhroB9sGPOto4dQvmbPDuXOuCGbSm7NnJ6CGhpACx4WAX6GDMwjS7WnlhWeD159S16cH6mx6yyDmSccZ3iBmsVIaDnNG8W9XJdYvDjfekzh4rMonciIr+NtFlNi/IIpKHFg3j/pfnEtWzMNdwVuk5UTOiQcQSLPdVz4tAUuWuD0w+bxHlr5uAAGSwMSUCZCUIEXx19XuTCpKFUduhTqCteIKOxQJl6KzZ4anW2ohv59PWu+iZFSlRpVIJ3nl7nXXtSyUWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AOggEu9z9JDtBEpG4Ty+V2dCA83Vynlg9Tg1SBV8610=;
 b=fRNqLdFIc4MPefbB7zwGyMKeTa2V7kiXsEcWVuO2Mk8gYG4Zc1B35t/DfMZzIHpojo9a8mQj506gWqAKUbB4CShQpiwzeodDQoZ27sczBsPEwoPCGAdFDaxUGvYItoBdUv8XxXVHmAag5VD3k6HwU/wi7R0a6LKk05DELzC3BrAUBlnX28U5edq+LO3lFmQGueiy0xtFii/mtjycuNhofUEK5aohBrZgWeg1KtUfN+eagDBY88X8RG171NbIsmHm9O+kdhp9ID/Vlw1HuCVA+w/MT7AqyAVdxh6qjPpZwmGG3xT5qOadZP3gCaD3BZnGsEEQlmV5q5fPtcoFHIP35w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AOggEu9z9JDtBEpG4Ty+V2dCA83Vynlg9Tg1SBV8610=;
 b=bxg8YjvO4LpfGjf/CfdH8oWkimXig8a8txKPcSBtBXFlMcEPm6IBLl88fEcwii4whn0Q/sDiPeVSbReaJ14SReV6uNvp8NFiJsaUlb3Q8d95mUeNLfwuwbp09KCe1///ubNxkg9fDttJZjKvW8TDHK5HEOIg8QDvbw8z23URUi4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DM6PR04MB6827.namprd04.prod.outlook.com (2603:10b6:5:246::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:08:19 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:08:19 +0000
Message-ID: <7c81923d-e41e-4bf8-8606-db609a4a2830@wdc.com>
Date: Mon, 7 Dec 2026 17:08:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] btrfs: zoned: fix partial truncation in
 btrfs_finish_ordered_zoned()
To: Ziheng Wei <zihengw03@163.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <e7b96c5c-aeef-4168-9dfa-a912326706cf@wdc.com>
 <20261205071730.77541-1-zihengw03@163.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261205071730.77541-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0410.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::15) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DM6PR04MB6827:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e986579-7335-44d7-6756-08df547c4f74
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|10070799003|23010399003|366016|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	+Ntmolw3SGJo5wv9HF/m9UmNEPHvNe37RIChi9HFX4yxscGfydP3IXbKrnu9yrHGW+esXx5pGb5hdODju+qoKPLlX4xYWaxLUl8GuFWPLgnqnOgeM7riV4HJMrS4NBuYK06uwzvV+N+A2LihwKHeqMWUhY+WUMGkX6ndXbFB3wR/BPnQqWxlrXcuPe2+dLcFCATe6FrNZbAME/lRu6ydDWAgYsKwEIOCrMqmhrPskDvjhT3ejqaTJcHQbE2jtP5Np5776i+1/Ja7Kvec466IpbKNrrOfEvtfnkTl2cyqYUJa/SlmvHi9h7j2S23rzyeOtRgga/RbG9hLponEVSRkQaR2EYypvT0vNja8Qme8y8PmfSqBzvo1PfLPUv8+OLmESgscKWJgKm+6i3dQKrMgP9zzw26OLBtbH1171p2T8Zdl2wqFDgSTiZaIAUtAUgH3SGMTaYpZnxE3P6RQ//XKayYRufblYdF2rThE/rYAZSGbWhg/LbzUeEZ2kd3zd2D0Thcm0phtNw7u+xMrXPOn/GCIDv5wmwAPF39S5N8rGmom5CQCrD1OoUEXD5k0YDIEo9vai8Pm03e+wKrny6AENRraecmHoFDaXwG5nsiHo+xp1KdHAZQX0aNwxwPpE166GecF2upbMBZY5HaQLxRS6gLl0lbu0xltAnbiKOY/0KY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(10070799003)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NElBQ1FnTVBad2tNRllkTzNod2VHNzVJbEduNzlqS0lPT3pBMTdhYUxyYzBN?=
 =?utf-8?B?aEhqNSttZWJKYmhLMDVMb1h0UE1IUlIzNUx1aVZnRUszMWt4czh5N09vRzF0?=
 =?utf-8?B?bnYxVGFWY0EwMVROakpvUlVwWVRJcmFMeThZeXNwZEFZNnBXTmd1SWw0SW0z?=
 =?utf-8?B?Z01ENlhiMzYvdysvZVFaVTFUS2l5MmtuSms3dnZ1QnljaXRON0paRGhabmRR?=
 =?utf-8?B?bWF5LzhqR3FoQTRuS1c2eG94dVJhMnBQMFZHNmR4MUtlZXprcjFKRTZjUzNl?=
 =?utf-8?B?QW9sWUlDUkZ1SFNWR1IvY0cvZnpEV1VDeG56Z3dOZGhRVjB2MEVUbjdqUzE3?=
 =?utf-8?B?Qlg0TGtqSmJUV2dwd0RqaE5IS0poZkV2YklZWkVqdEJyazRKMmJFTUpKLzdG?=
 =?utf-8?B?a0paRjlINWdJbmlTQlZYOG0vazdvODBTRGFFc3lrc3NyYlJJckE5czlTY3lu?=
 =?utf-8?B?T1VZdVhTbmlNMGVSVkMyakpWWGtxRjA2ZXlYOEhjUml0ODk2d1NEN3pHMlVG?=
 =?utf-8?B?UUx1alZvMWJRY3lqU3pNN2dqb1pnNWRQZFBERmREaWdrMERaajVZZ1Jka2Nu?=
 =?utf-8?B?NEtvbWtLTFZEMHgwai9STzlyRVFieDA1ak4rU1EycHJveHhrU3ZkVFQzd2tE?=
 =?utf-8?B?N1g3OGxtMnRqMFVpRlFQOXdiV29ZeWlZbEg0OXJQNENoZW5qVUxpQi82a1FH?=
 =?utf-8?B?UlViaGdHbUc0MStVY0kvSFJJYnN3SHZMT25ndVRmOVIrNHNRTitGSW1SSy8z?=
 =?utf-8?B?cmRVdUpnek5uRlhoVCt2b05ROUVSaHUwNy8wZW4vNzFXb1F0MitXQlBDc2lH?=
 =?utf-8?B?NzFKK2hsWGpLejRWdUFlQWtLcnp2WkJlOGhPdjFYQTJucUQ5aUluQVdkT0ZJ?=
 =?utf-8?B?WDZuZlQrSTF5a2FDUFdVcGVzVG1zN3pyUEJ1SmcvL1AxWEVUVmdoQWpVSk1T?=
 =?utf-8?B?MDJJakZMbldlOHZqSFdvMVVqOXlubjhYQW5weTZJNlNNdW9KNDcwQ096dUV0?=
 =?utf-8?B?eE1MK2t3RVp5dFFNWGlDbWU2cWVmQTR4VTRaN3JXSXBFTEV3ampCRWRLZzNk?=
 =?utf-8?B?c3AyL3pSbHpmVXdtbDVQWHRGQ0lobEFHKzNjamFhMkxkSytHQ2Y5MzYrZmc3?=
 =?utf-8?B?M2huTE1QKzYrenRwN3J5bXgvaEZlcm5XS0RUbHNIdGlsdWZnUGhRVHVKSmcy?=
 =?utf-8?B?dzRhTFVaNzhObUtJQkkwNVN3a3lhVVd3SXpxdTFEUVYxR0plL3F1Wm9IeVpo?=
 =?utf-8?B?MzdIY0V4bytaTjNFK2pUNXU2ODdvRHBCNGV2bzhPcWIvR3Z3WW9JakhNZUV1?=
 =?utf-8?B?RE9Kc0p6d3BOdkcrQk8vL29CNEpvSWJ3VFk1bGMwMzFHWXlFUGxqTXcrYmRE?=
 =?utf-8?B?dGlLWVY5TDdSYmxGSEhaRW5IRlczbk1XVm1RSXdBWE1odC90RkkxOG5XSkZB?=
 =?utf-8?B?K0ZpVFFXUW1kd0U1NmJZRmlyQm1rYnpXdzdqN2M1aktUS0hMeS9zTDZQSVVk?=
 =?utf-8?B?V0tuekdWMFZka2lIZ3Byb0xURGJYb1RzMDIxalBIWlFPV3JMcVgyeGoxaU92?=
 =?utf-8?B?VXlyR1VsVy92dWh4WS93ZHVzSUs4anc5OW5uT1RXcjVXVjN4MG1raEliTFBK?=
 =?utf-8?B?aDJiakZEZktFOEtuTlBTaUh5RDBwR3lWU08ydWtQektWcDh6cDBWVnhiTEVl?=
 =?utf-8?B?N0dSQ2ZiSmQ5aGNXYWZWU0I2NWM3NmlJaEhnRGwzUWhOTWpudzBSMWpuRnZ2?=
 =?utf-8?B?UTVjK1hkUnMrbk5SV1MzakNGT3dkaENmMWxhcG5XeUJxVUJ1WnRyTnNudW1k?=
 =?utf-8?B?T0NNOEJvU0I2d2MrbjhlZ2JMRUdndm56ZW5NS2RoSkg0WkJJR1habDRMRjV2?=
 =?utf-8?B?VVRKWWdXRGxqWHZBU3lDZG9QVkRnRmo1cUNHenl0OXYyaHB6WkR1S2phby9i?=
 =?utf-8?B?WHVlVGJCQVdGZFhOb2Q2VytvUWl3Q2JYN1RjUXBPMUFiYkJwSTlNVWVUb0pq?=
 =?utf-8?B?cEtoOVUveGx4Tk8yVW5KVElHQVNLWjc1V240Q1RoRHJsZ29xcFJkcXplSVVN?=
 =?utf-8?B?dmNsWEUwSGVpdFVkek9mQ0hFYUZ4RGdqZnlObktoeUxjYWlrSm9nT2ZqNFFP?=
 =?utf-8?B?bkd2S0RWViszNjZJMDF1d1BwYnB4N0RHaWdmWmxueEpuUVV5d2pFTnlCRTNY?=
 =?utf-8?B?Z0dSc2IrSjZod2Q3bVVzMVZTUHF4aVBPUm1qcjB2M2FRRWpxeGpsZW1TT0Ri?=
 =?utf-8?B?OVE1eWVOTk1saDRDUFlxaVRQTWdYNmIrVDhsSGJzT1pKUS85RjNGRUNFWXdD?=
 =?utf-8?B?RmphZ0VDemRONlpHWGRCTVdzbXAzejR6dTk3dW11eHF6YkRYU0JlMGdQWHEx?=
 =?utf-8?Q?Bc2JKGiEpTg8BLjy4+kZzMORlcgCOJsC/lnpNYG9aRguI?=
X-MS-Exchange-AntiSpam-MessageData-1: WZ/g1j0chBzbJJHTi5CbX/WA2lfNJAu4R3c=
X-Exchange-RoutingPolicyChecked:
	mZG4xfa/MNlPtA37O8FO3v1WV3Vf8kyr1f78m/dOJ8UYTEN+dhBUFDfcRnsovgTYWYjmMJ/SLKyuqJCZ1SZQ1lq0bxT+C+nJVWlBfTrjZeD58ArQ7FKG2Ep+/z7b+Iji+XRLitwMI7zmXRxX2/qxxvJCBZxYIhtEg3GWZ/+6IqOy+UjcfR1INsdLNIkH4soKC6AWex6wlm1B/zdi9GW5cRG9s/nKlB0XUGfh2DqXtd39dliqC156JdQHHVHuHI/xBvJViKF0EfLJG4C4lgZ2CqdHAumGD0pOzTTjOMustUcOSE3RCpJSX1/95upF5/r/x1jHHKi9qtVopPf2hSc3Iw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	YDaKsxy2HpBqRV1PcGe02sUtBSbdwYf2FCNmI1U+WvomN1gydAJT341ZldEHwJrRicDIan6V+HfkQySR40LH+qqlp7WbOnhruIgT76UnPoi+xidHwMg05HgmDN0G++GRHQ2YUVAwPJZeTTJ7I2NRDu/r09kocNu0dDZZfqrzYrKQfUEjsGUJ/gyPd1zsKueeTlsLeNxY9ElwYsGK8+UOXukzm+XVzmteX6N4DTBOpb78hrY1o6mcmkvaSx29mclh4OTRA1neOj56W8lW1zx1hlpCTZo7/39Fggi7mRz1rZkDsFBFrLDRsXJObpf1d2IGn48d6iF9KzJRCm4jtNJ9g2AUvg8OuFsGKZ9BtkLX2WLtguWGKoEmi5fvljK8gcnP0jWmVQWlFsufFngK28AhFEPSbf6T0hu8DPWZABzBWyk+sHzW6NaKT1fuF52dwCxsXI6TBjxkHS5cPTbJVR41CqAijONC0jeQvqJ70tzMENgZMQ/uRzVxpbiuwCbG4JcKht9/2q9gqITHLhjWaO2isUgZQP8sQqEh16DE1HqRIxoUThFzQKn1KQ1S76FzNM4Y8rXsnLIk2hsmBJpAqylWUlDGtifQrpaeaV50NXNgi/mgDJdspgUwPYo+NmI+WhXQ
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e986579-7335-44d7-6756-08df547c4f74
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:08:19.7140
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EpEpz8MZ+ig7iUN1e2do0eu6S809MzYVL27BpRKEt8HVgn18efbY409SH5sIAbdGQTGtpPakyOI+5bvmRlLlImRYOJwm4UUH48OeFrn3ZD8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR04MB6827

On 05.12.26 08:17, Ziheng Wei wrote:
> Reproducer
> ==========
> 
> Kernel cmdline (32 x 32 MiB sequential zones on null_blk):
>    null_blk.nr_devices=1 null_blk.zoned=1 null_blk.zone_size=32 \
>    null_blk.zone_nr_conv=0 null_blk.gb=1 null_blk.memory_backed=1 \
>    null_blk.bs=4096
> 
> Setup (-o commit=1 only shortens the default 30s commit interval so
> active zones finish quickly; default mount also reproduces on unpatched
> and passes on v2):
>    mkfs.btrfs -f -O zoned -m single -d single /dev/nullb0
>    mount -o commit=1 /dev/nullb0 /mnt
>    gcc -O2 -Wall -Wextra -pthread -o repro repro.c
>    ./repro /mnt/testfile
>    umount /mnt
>    btrfs check --check-data-csum /dev/nullb0
> 
> repro.c:
> 
>    #define _GNU_SOURCE
>    #include <fcntl.h>
>    #include <pthread.h>
>    #include <setjmp.h>
>    #include <signal.h>
>    #include <stdatomic.h>
>    #include <stdio.h>
>    #include <string.h>
>    #include <sys/mman.h>
>    #include <unistd.h>
> 
>    static int g_fd;
>    static volatile char *g_map;
>    static atomic_int g_stop;
>    static __thread sigjmp_buf g_jmp;
> 
>    static void sigbus_handler(int sig)
>    {
>            (void)sig;
>            siglongjmp(g_jmp, 1);
>    }
> 
>    static void *mmap_writer(void *arg)
>    {
>            volatile unsigned char v = 1;
> 
>            (void)arg;
>            while (!atomic_load(&g_stop)) {
>                    if (sigsetjmp(g_jmp, 1) == 0) {
>                            for (int i = 0; i < 16; i++)
>                                    g_map[i * 4096] = v;
>                            v++;
>                    }
>            }
>            return NULL;
>    }
> 
>    static void *flusher(void *arg)
>    {
>            (void)arg;
>            while (!atomic_load(&g_stop))
>                    sync_file_range(g_fd, 0, 65536, SYNC_FILE_RANGE_WRITE);
>            return NULL;
>    }
> 
>    static void *truncator(void *arg)
>    {
>            char buf[65536];
> 
>            (void)arg;
>            memset(buf, 0x5a, sizeof(buf));
>            while (!atomic_load(&g_stop)) {
>                    if (pwrite(g_fd, buf, sizeof(buf), 0) < 0)
>                            continue;
>                    if (ftruncate(g_fd, 4096) < 0)
>                            continue;
>            }
>            return NULL;
>    }
> 
>    int main(int argc, char **argv)
>    {
>            const char *path = argc > 1 ? argv[1] : "/mnt/testfile";
>            struct sigaction sa = { .sa_handler = sigbus_handler };
>            pthread_t t1, t2, t3, t4;
> 
>            sigaction(SIGBUS, &sa, NULL);
>            g_fd = open(path, O_CREAT | O_RDWR | O_TRUNC, 0644);
>            if (g_fd < 0 || ftruncate(g_fd, 65536) < 0) {
>                    perror("open/ftruncate");
>                    return 1;
>            }
>            g_map = mmap(NULL, 65536, PROT_READ | PROT_WRITE, MAP_SHARED,
>                         g_fd, 0);
>            if (g_map == MAP_FAILED) {
>                    perror("mmap");
>                    return 1;
>            }
>            pthread_create(&t1, NULL, truncator, NULL);
>            pthread_create(&t2, NULL, mmap_writer, NULL);
>            pthread_create(&t3, NULL, flusher, NULL);
>            pthread_create(&t4, NULL, flusher, NULL);
>            sleep(8); /* adjust duration as needed */
>            atomic_store(&g_stop, 1);
>            pthread_join(t1, NULL);
>            pthread_join(t2, NULL);
>            pthread_join(t3, NULL);
>            pthread_join(t4, NULL);
>            munmap((void *)g_map, 65536);
>            close(g_fd);
>            printf("repro: done\n");
>            return 0;
>    }

Btw can you turn this into a fstests test case? No need for null_blk in 
fstests, we have functions setting up zloop devices there (can be on 
TEST_DEV or SCRATCH_DEV, even on zoned ones).
