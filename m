Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451425;
	b=uxrEW/M7eSPZ4AM8CBHMMOMf0pdUOwkwurXN3HvY6GonkA8A0/NUXQdLbj6akG18QVYv
	 WSnOVZPb57ONo96RprVeAYtKBKW4niXbH1jNkB7YskhfjaIOzd+iJ3aQ6NcVN/VXVhMFr
	 6wlbl0s61TKdv6z8qIOaTPnqCqyI87UsQxQzj+/KAg0Tx5ADc/UuEQoh+9QYjrsbe09wo
	 p9Pmqk0FMG5mHmOto9boOXt0jsODx0NAU/wwUEoiRen1HGjBVqgAOz3fvTuNS/t5qw8Ms
	 cWN5dLgnxsdi0il2eZOCbqrRNqkSMTvhK49pI6aGUd4e3RGfrsCNJ22Qh6C+upI/tSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451425;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RS+TXNO4FgY8YQrmdMmkWKwBNP7OajujJs/SX4B3fqA=;
	b=eaEOA35mkae0KYw6xWAVpQZamF14A0puMt3sdwUZCH7dy4xaKsSP00R4iRIzJZqBUKFS
	 IH7+ib5rcUAUlaFLto+4i+O562PHlgCj3wQuutPvl+ZXoVE+VXVDDZGe+ACEXLcdBLy2/
	 6fSetSPQz7OSP+p7JW7RDFbzGDb1dlZwX2ZcMmJvN31mlwZ4bdpv6LnMYphQzFi65t4mJ
	 lbDNkJnQG2LFUPL+otI5CdUaBp427g2Udk+0TvvBXgFTbIDXlmU22Cl5er+hL5aFlYjOh
	 blYPyQMXE2u1Jh6CNg0DbbIjSzRCwcQw400DsjLU5BHvUMroN7ZaczYArR1A1L8qlrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P5gy8zEr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EF3606AC65;
	Wed, 16 Dec 2026 20:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EF3606AC65
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P5gy8zEr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I21Ns2MZb/jz6t1IKTe6VtbcoVZ5ioQfOLa/wY8yHeUKSeaE1n7Wa9sAGkOSt//8lw8PrRptwUXVNjD5gLRk2HCyh0m9HaN2q63tg7x+Sh4wMld/6spOBOrXVIhJMqx8GMLcQdFC4Mm2HcHrZEa67cL4qitm+11F9cvbCK1G0lhnf0ih6puES4yoWmD7WIxUiLd0/oHwxabaMSnxBwHlCKh7hFGkTuTJ40bZVTFzMMh0a0jbhBU6xxqnR37ESrNOeAt6ltLe0nEiF4hEzSGFwk4wElJgjfwyyRuKb62wJyU6K+GUs1X1mXs7kEkCjx2jigJOpiylFhWVIWHtnfnJiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RS+TXNO4FgY8YQrmdMmkWKwBNP7OajujJs/SX4B3fqA=;
 b=PZxT+W7S9EJZmqn5QSgUteWf9wVEoUFfmU4VOR05SHX53CKKXxcZYdYqXiRqCiXGL5f5BzXiVpwLFs9jYG8wfyUT+lFb9cMBCWkPZQGnoKYYssmOgbWJeugGmlTqRxhkDdbd0y50/bSigWRb7Rx74SE9S1etPTY4e4Fwvp2/3ohQm0ZhQMq8fjamHSiHjTDkvbybpmlUsrXoRdoVR57qMg3ghD/9AIJbu3lmfcltrWBFhuKkS5evwU7SZh73Ol8pHxTJ24Bjm9dXgr/X+gVYkSbQcCeEdaKPHELLhjwG4RAZ/6OI7E7J+rcxhcp0SOCPVR9WyGpv1aED2GeVysK50g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RS+TXNO4FgY8YQrmdMmkWKwBNP7OajujJs/SX4B3fqA=;
 b=P5gy8zErAdcQffEdXeRn8kaeDcZYoaBPCc70EDLKwIxb8ndb/8Xvrwk1QQD6LNyTeZDVxFd2XdTWtnJp38hB9NPvQkfn1jReHwTDIRfoI0QWDKaWUmhijBlBjpO7Uc4lX37v1W5U+ew5EpsVpVijwldYxwfr/oM5Plr2ljKQ6FDgFJ75IiaUO+ixxF6Rz6zFu+jo+gO4K50pEQOqFuWQ5Xh0Pqv9BCocMEHqG7NkPlBLo7DpMzhJcvimJKoWv8HxgkOOPD5ynKC8jCdjRTojj12SJ3qdk2U0m37WaafD/t5a0H2/0OKwT9tLPkFHXhhLSk1Dn2t5cGEcA0rysciK+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:35 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:35 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:07 -0500
Subject: [PATCH for 7.6 16/26] mm/vmemmap-optimization: support PG_folio on
 shared tail pages
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-16-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SA9P223CA0014.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:806:26::19) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f3e23b3-fede-41e9-9f4e-08df5bafaaa2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|5023799004|261009223027099003|22082099003|18002099003|261022113327099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mLkGl5M2D41ZU6b6t4ws3luLJlySUI/Mf3oUuJ8z0AN60dt0qQXOZj9ahHCSFOdQng+EZZ0jMGCOCpbJLUpHoImnj2clY6EaK6UF27KH+G9D2ocf+ZRRKS3E0tuCb5VSF1ysAE1bMWPHkge1XB/IkjE8Lt5PZXEq4ySlBSGeFndU3tluNWDD0m+9LA4B/b+tQNDussaM4UH6JtaGA+AeKqxWjaorxAmfLxIDqat2eZsRf1RkrvOhnwCStXbpG8ukvf9v0d2T3RVttv2bV0s1IJivu52OvpYlRE8KoaosH5muNeQVkX7tbSx4Gg2GtiaeotqOLgsBYSEztoEawjsuJtlTGoczPl4Xg6Q2JBjve5xHuN2aAfsvTwxIW9Ryj2Cc4eGtIwjb44N+TCXi7F0jqRM/HIFTXlcfnoJC5/LarhlHvn56mayv07yOpao35UceTjNppGzAOMO+NE9S0bKlUSMFKjbIEDJyl4bnjYFrXJDheKWK3r9w/bOFC0ISeygTybrWhXiymXFx5DWBjNzfHnJfFpoqshM36gtQTvt6mabHk4iZ33ZAKHShvHNvj7yFmtp/WAycSwXxblKSTzu/QMR4O5QPAuZyCG6k84nggbfz++umtCDe5jPZvQp1ng6uVDHQ9vDS103TliKv/OjkV8Jxp/kkKtLuh/xggmOapsA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(5023799004)(261009223027099003)(22082099003)(18002099003)(261022113327099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eW9zYlNxUk90cUU0OEZlVTRmalJaNTdFOU02eW9WalB0aFhUdlNnaVlDTE9V?=
 =?utf-8?B?K2NoUEE3bzl1ZDV3L2FQemljMzk0YzhjQlU3a1Vhd2UxS2dSS2V3SmhvdXI4?=
 =?utf-8?B?TE5aRG5UV1JsU1QvdW51bGlLWkdwVlJvRWxqeHV0T3pnN0piWEpGTnEwV2FD?=
 =?utf-8?B?VHNDRUg5eDE4ZEhQT09nZFpBQ3FLczFtbWU1OGh5T3kycU9FRWlzNGdOSFAx?=
 =?utf-8?B?clg0U3B0Snl3YjRoVmJLUUZWSnNkUUlDU2xhS3VNY3J6N0tHWVJyN3lDYTBO?=
 =?utf-8?B?TkNtcjZ1VlhQT21ENjNpRExvVlZYZXljOTRnYUZXeWhMeHhxc1lrNGRKYWt6?=
 =?utf-8?B?Q2FtOFZxbFh3Z0dndVlTZ05QSWJCczhXdHNwdlhzNDZuU1JGYUdXWjBPSGVt?=
 =?utf-8?B?WTVKN1o2NDduZnlpZ1BvYzdGUytVREwvWEJWL3RZaVpMeks1dGhTejlud1BY?=
 =?utf-8?B?TzVCMGhJOStaMGhPMS9KYnYvTkN5azhCeW9nS3FTbGE2b09WVWVjaHYyaGR4?=
 =?utf-8?B?SHp5SnRDK1hEV1NhY1g1N1VVWG1nRW05Y09RQmZ2dTdSTXZ3bUNVQlBhN2ov?=
 =?utf-8?B?dTB2d2NOVm9GeUkySDBHU1lYb3lMRmt5MGhsY1NMNndSdEg3ajhmSlgza2tp?=
 =?utf-8?B?ZUlWUmZ4TFp6QTEyakxOdjZ4OVRvSTd1dDNPa0toWURRd1JYaDV5QkRacGt0?=
 =?utf-8?B?OTVNRGwyUW5WWnFocUVwZmRPdlgvWTVjTUYxQzNNUWdzaERqdncybXZqdnl1?=
 =?utf-8?B?N3doKzBQWE4wc2NldGI2b0hCSFROSUU2MEVYOFVKcHRhcHVHTGxlbXdPanJ1?=
 =?utf-8?B?bTc1VjE5d3YvcnYwajl2Y2twRlFWalVxclVBeGVERC93OHJZSE0rbzh0cEpr?=
 =?utf-8?B?WnU0SmoyVzMvSm5YVHZoM2FoMllaZmVKYUNXMjMrMFgzcW8yOHpJWmR0NnZE?=
 =?utf-8?B?ZVpJUmVhTW5Mby9uMmw0M1YzSVhzS3kvL2M0WVMvM3NUVzcxelpKVGMxdEc0?=
 =?utf-8?B?YjZHRmM4SitRUm1jbnhHWGkrSkI4QTE1eVg1U1lYTVJ1ZjdoaCs4SDR0bk9F?=
 =?utf-8?B?RFU0Z0gxV3dxTW1PQWQ1QkpiYTNlVGFGaEdhZXk0K0xkWjJoRGRXTXc3Rzdj?=
 =?utf-8?B?UXA1R0dEaXVBL0psOW0vbDhyRm1Fbk4rTVh5WFlEdGt2ZFliYzJDRFJYdTAx?=
 =?utf-8?B?NjY1ajVocmNoMmkxNU1HQ0EzcjZMWU5GbjFQMzdaL2NFRGFYeWN1N01PN21L?=
 =?utf-8?B?RlFuNGdmVmpTMkh4M2FBYmlTaVhwMnc2ZFlWNW4yZ3kzVi82ZnNYeTJZOEtT?=
 =?utf-8?B?OS9hWmlWSExScUtYeUcwU0JQRWxYZktsVWRiSCtCWXU0eDNuWlZ3Nk9lNVlV?=
 =?utf-8?B?Q1ltNUZ5NlJHZnpOc01NaDMwcW5CdmZRRnpERHpWVkt0d1dYQktLdDNSNm5r?=
 =?utf-8?B?R0Q0V2JYL09LWmVMUGlSdnhpY2lLQnpYNWQxZjF3ME90TEx6WmtrZndwYWto?=
 =?utf-8?B?SGxsRGNod0NaMmc4RDdZaFd0d0hBcTVJWHBEc0c1bEV1NGxOS3VwazEzTVNJ?=
 =?utf-8?B?a2FVaEdGNFRpeGhlV1ZNY2wrYXE3VVlKcG50d2FMUXhGRTZ2VVBoR3YxVHlH?=
 =?utf-8?B?cFhPMnhSSjIrUHVwY3g5ZmEweXptL1lJU3had1VST25lak5OVVhQdlNOVE5I?=
 =?utf-8?B?V2JtTEdna1NqMWZJbm1jaTUycmFxWCtReWlyTUlkbVJqNFRjWlBvQUNXUUJP?=
 =?utf-8?B?QWNvS0lBemk4dlVyRStYU3BadlR5ejdFRk1RQzBRM2FmMWZZV0pDSDF5WVIy?=
 =?utf-8?B?ZEROOHRVZG1SejRUSjhGTlgva3E4bUpHbXR6bmc0bEV6K0c2MXFPUExRUGNF?=
 =?utf-8?B?Qm5kV0NTaTZiTmo1OU5DNkJVT2p3RS8vU1RBR1FxYWhWeC9Yek91OHJ1NTA3?=
 =?utf-8?B?dWNhVStHMWJjL2l1c1NZTU9iNkoxZ0NKL1lwSCswaEZMZjZQNXhuanE3bFBU?=
 =?utf-8?B?anMvS3hCNnlHd1FSeGZRTlB5Qk45RG9CQmRpOUpqMUs1NEQ4VW82VlBzVlNU?=
 =?utf-8?B?eDRHY1h6Q0IrQ3dBOCszK3VyVDIxalYreFJwUFV1ZHR2Y0xLbzN1ZjJCc1Jk?=
 =?utf-8?B?YzFmOTBMWUdJbXBFNU00ZGd6OC94UjVSSFJqZDJqY2VTeTMvRThCWVlwZlpQ?=
 =?utf-8?B?QU9sV0lSSEYyd2JFTDQxRHZmaDFHQnpoa2ZDcllrblBlMFlCY0tJc2RiVmVj?=
 =?utf-8?B?bXBvWGIyc1BpK0MveTU3b2M0TkpSaEhBSnloeEJiUmZUVnZkV2hjTUZtWmkx?=
 =?utf-8?Q?lRJMa+ZIC6LTDXTD8B?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f3e23b3-fede-41e9-9f4e-08df5bafaaa2
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:35.2258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gTDdDyShJFVXkKh82N5JPDuWt1gK2Qi6pJrWSN/GJrncQVGQg8OaECRjn+Fuuhwj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

vmemmap optimization can be used by hugetlb and ZONE_DEVICE (when
pgmap->vmemmap_shift > 0). Hugetlb does not have PG_folio set. Some
ZONE_DEVICE users (e.g., mshv_vtl) are not rmappable folios, so they must
not carry PG_folio. The other ZONE_DEVICE users, like devdax pages, are
rmappable and need PG_folio. When they are using vmemmap optimization,
PG_folio needs to be on their shared tail pages.

Add PG_folio support to shared tail pages by expanding vmemmap template
from per (order, zone) to per (order, zone, set_pg_folio) and calling
__SetPageFolio() when the template is used for folios.

This prepares for adding PG_folio on devdax pages.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Muchun Song <muchun.song@linux.dev>
To: Oscar Salvador <osalvador@suse.de>
To: Andrew Morton <akpm@linux-foundation.org>
To: Mike Rapoport <rppt@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-mm@kvack.org
---
 Documentation/mm/vmemmap-optimization.rst |  9 +++++----
 include/linux/vmemmap-optimization.h      |  5 +++--
 mm/sparse-vmemmap.c                       |  2 +-
 mm/vmemmap-optimization.c                 | 24 ++++++++++++++++--------
 4 files changed, 25 insertions(+), 15 deletions(-)

diff --git a/Documentation/mm/vmemmap-optimization.rst b/Documentation/mm/vmemmap-optimization.rst
index 9c84412804b76..91864f527eeeb 100644
--- a/Documentation/mm/vmemmap-optimization.rst
+++ b/Documentation/mm/vmemmap-optimization.rst
@@ -33,8 +33,9 @@ information about the huge page.
 For the remaining tail ``struct page`` structures, the information that must be
 preserved is limited to fields such as ``->compound_info`` and ``->flags``. The
 former identifies the head page, while the latter carries information such as
-the zone/node. For huge pages of the same order in the same zone, these tail
-``struct page`` structures can be initialized identically.
+the zone/node and ``PG_folio``. For huge pages of the same order in the same
+zone with the same ``PG_folio`` state, these tail ``struct page`` structures
+can be initialized identically.
 
 To save memory, HVO remaps redundant tail vmemmap entries for huge pages to a
 shared backing page. This optimization is referred to as Hugepage Vmemmap
@@ -59,8 +60,8 @@ The shared page is mapped writable by the runtime remapping path. A lockless
 get of a page reference can read a non-zero refcount before the remap and
 attempt its atomic update after it. The refcount of a tail page is zero, so the
 update fails without changing the page. Nothing else may write to the shared
-page: it is shared by all huge pages of the same size in the zone, and a stray
-write would corrupt all of them.
+page: it is shared by all huge pages of the same size and ``PG_folio`` state in
+the zone, and a stray write would corrupt all of them.
 
 Mappings created by the section-based interface are read-only, to catch
 illegal writes. For pages optimized at boot, nothing can do a lockless get on
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 30233e2fb776b..76cdfba479e66 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -103,7 +103,8 @@ int vmemmap_optimize_folio(const struct folio *folio,
 			   struct list_head *vmemmap_pages, unsigned long flags);
 int vmemmap_restore_folio(const struct folio *folio, unsigned long flags);
 void vmemmap_free_page_list(struct list_head *list);
-int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr, int node);
+int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr, int node,
+				     bool set_pg_folio);
 void section_vmemmap_optimization_disable(unsigned long start, unsigned long end);
 #else
 static inline unsigned int section_compound_order(const struct mem_section *section)
@@ -127,7 +128,7 @@ static inline void section_vmemmap_optimization_disable(unsigned long start,
 }
 
 static inline int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr,
-		int node)
+		int node, bool set_pg_folio)
 {
 	return -EOPNOTSUPP;
 }
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index d67272e20b3b7..82282a316389b 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -159,7 +159,7 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 	void *vaddr;
 
 	if (vmemmap_optimizable_pfn(pfn, order))
-		return vmemmap_optimizable_pte_populate(pte, addr, node);
+		return vmemmap_optimizable_pte_populate(pte, addr, node, false);
 
 	if (!pte_none(ptep_get(pte)))
 		return 0;
diff --git a/mm/vmemmap-optimization.c b/mm/vmemmap-optimization.c
index 97c342a346c22..7e3feb2e707f7 100644
--- a/mm/vmemmap-optimization.c
+++ b/mm/vmemmap-optimization.c
@@ -41,19 +41,21 @@ struct vmemmap_remap_walk {
 };
 
 #define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
+/* one for pages without PG_folio, the other for pages with PG_folio */
+#define VMEMMAP_OPTIMIZATION_NR_TAILS	(2 * VMEMMAP_OPTIMIZATION_NR_ORDERS)
 
 DECLARE_RWSEM(vmemmap_remap_rwsem);
 
 static __ref struct page **vmemmap_tails(struct zone *zone)
 {
-	const size_t size = array_size(VMEMMAP_OPTIMIZATION_NR_ORDERS,
+	const size_t size = array_size(VMEMMAP_OPTIMIZATION_NR_TAILS,
 				       sizeof(*zone->vmemmap_tails));
 	struct page **pages = READ_ONCE(zone->vmemmap_tails);
 
 	if (pages)
 		return pages;
 
-	pages = slab_is_available() ? kzalloc_objs(*pages, VMEMMAP_OPTIMIZATION_NR_ORDERS) :
+	pages = slab_is_available() ? kzalloc_objs(*pages, VMEMMAP_OPTIMIZATION_NR_TAILS) :
 		memblock_alloc(size, __alignof__(*pages));
 	if (!pages)
 		return NULL;
@@ -74,13 +76,16 @@ static inline void SetPageVmemmapOptimized(struct page *page)
 	set_bit(PG_vmemmap_optimized, &page->flags.f);
 }
 
-static __ref struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
+static __ref struct page *vmemmap_shared_tail_page(unsigned int order,
+						   struct zone *zone,
+						   bool set_pg_folio)
 {
-	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
+	const unsigned int order_idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
+	const unsigned int idx = order_idx + (set_pg_folio ? VMEMMAP_OPTIMIZATION_NR_ORDERS : 0);
 	struct page *page, **pages;
 	void *addr;
 
-	if (WARN_ON_ONCE(idx >= VMEMMAP_OPTIMIZATION_NR_ORDERS))
+	if (WARN_ON_ONCE(order_idx >= VMEMMAP_OPTIMIZATION_NR_ORDERS))
 		return NULL;
 
 	pages = vmemmap_tails(zone);
@@ -99,6 +104,8 @@ static __ref struct page *vmemmap_shared_tail_page(unsigned int order, struct zo
 		page = (struct page *)addr + i;
 		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
 		prep_compound_tail(page, NULL, order);
+		if (set_pg_folio)
+			__SetPageFolio(page);
 	}
 	SetPageVmemmapOptimized((struct page *)addr);
 
@@ -144,7 +151,7 @@ void __meminit section_vmemmap_optimization_disable(unsigned long start,
 }
 
 int __meminit vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr,
-		int node)
+		int node, bool set_pg_folio)
 {
 	const unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
@@ -162,7 +169,7 @@ int __meminit vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr,
 	 * used. Obtain ZONE_DEVICE directly from the node instead.
 	 */
 	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
-	page = vmemmap_shared_tail_page(order, zone);
+	page = vmemmap_shared_tail_page(order, zone, set_pg_folio);
 	if (!page)
 		return -ENOMEM;
 
@@ -393,7 +400,8 @@ static inline unsigned long folio_vmemmap_size(const struct folio *folio)
 
 static inline struct page *folio_vmemmap_shared_tail_page(const struct folio *folio)
 {
-	return vmemmap_shared_tail_page(folio_order(folio), folio_zone(folio));
+	return vmemmap_shared_tail_page(folio_order(folio), folio_zone(folio),
+					folio_test_rmappable(folio));
 }
 
 static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,

-- 
2.53.0

