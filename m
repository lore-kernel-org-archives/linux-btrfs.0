Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451407;
	b=2oQcJ2PPyyg5iBGahOHSDZVcCOmyEvCgYp1jZAQRC/ouQntG8qG4zTSY0lTycUjyeMVf
	 MxuUW/NdxDl4mwmTqryaR1rgnehn9MvPTrG/svl2tyZaAf+2SDJP3p9AzbX3xGApMXs9G
	 IzNcqoVHQodK6FDFJA7TsR797MUKi82armna6l5SxOxoA7yKlzV+79wBHBadWI4mmu7sM
	 UAMHTfjnlOKk4zanyeOJSgPz/X2KzFpzmq5u3yJF0+gfR1DmsVDzTSlNyDe/hl25nUZDh
	 S8XNyYfoXHQkhrEZ3YgrBJtB4v7ExRXZua5eCzdVBg7pGIIvCeAYyWw2L5j3TttmqyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451407;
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
	bh=v/71gnNOgxSWLo07ICr7kOQTbzHYASeJ2WNJLH/dCyc=;
	b=fz7Jl7igZHrbfXC5bitEDSrSJW6OuXjp1ie+SzbEqZf0hvBUnd53C4ECGtd9vYnzVSXC
	 /1akjy/kVrCYyIw2yhQz//teR+KnDM5b/ASHyM8+4pbJ96I++4GjYkSfiBtrlFemZI9s0
	 heI2pF8A2oza3PfsRc0P3zor1xxGf8w+aC/M7N4dQR0CT5R0rbb43HoWaxVidkJh8qPJt
	 2wY/vhV72prNHYDFEkz6iUdw9LsvXOis2uH/Ak2VmOobArxcLGWn1vhXzlZdc0lb5T5SF
	 7x/MewvrdqqKS1koBYD928T4Tjeo/f77YRgL4uaRuLggrdYnXSj4Fm3HHLqDeI0dbHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Puj4cbDu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBC3606A333;
	Wed, 16 Dec 2026 20:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBC3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Puj4cbDu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HgepXzEjwL3t2Xw3wyQSf5URqltVLhEnfzxe+hAPy9DLpaOpndRPFbbFUTJ5mSmLbtC7BYW/18wm2QmWJIK3/VW4QsD3MGYB7gm+HmlXA4wZnpd8HB8ZTWYlsQURYgLsXX49Eq02SK4RdorDp6em8f+y+zZMSYs8Zw5B2REuVCT0d4zD0NgIRre9hXUP1tO1UiV+Pu/z8Hc4fwEV68evvoxhGVm+TugJWJXzWtsRwpurpArY966aEG+i4hBL7iky3uet5z+Joc2HNzXyTJbXwRY3yBmG/mOKpzFi1Z6jd8ngwoJswjFwz9Yr9oEotqYys+u+XVgHxkUN9J7njSnHAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v/71gnNOgxSWLo07ICr7kOQTbzHYASeJ2WNJLH/dCyc=;
 b=IJP7LA6Gpn9Y7OVyCDdPPdo3EieNdPeKf9RlyOOWwix3zhdN33408dieFrpQu8cPVlZM9MFdBgbuDzpqdD/cmuaLGERCcBNnI/sUro58J3qXwkD1v9dlCjcVXtepUxDT4geaJgL0wNU/1n+C3b9zE/sX8q5AGLGkZPrE05qx3bAl2hxyOEigceFKFFtwJeOyh1m89KuddtOu458Q0wLM8gUCIBdrQHNjms4JzV/srwIXHPHTfwS5KfwrfU4AYYMc0DIG9IaL1GSPK+X6KIfSOTFrWyZ7d9Vz0v6zpTXjnjvvH8WS0T31ikXhO31/p9ZvxyGFeYRnbOPUDOYJkaDTeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v/71gnNOgxSWLo07ICr7kOQTbzHYASeJ2WNJLH/dCyc=;
 b=Puj4cbDuelo5BSkxur1J6hTSjxJjnMN8Yef4WKBPQFLa3b5iYN8mQ1z3oQToRZo7bsIZegN9MUTK+eqY4kgvHcr4pcBdoVEuVw0t/dRVtjVdlKhKIE2O0NRVayXvwJP5+YIS4oqfQYm55rYoNx4gP44xynu6BH5MZ/k/uIlMgNdw3Zs+4xN6ZFCnsVP1ZleKNkcrU2znGe6j5noOzkaQ3DKFI7nCsSeoaBWQOrDe7NBTl8CQBaB/ZEWNGFcV7hwQf16qXH17FetfRhBG0CN1gbYX8CLkHRyyJ+aZP9fAL3KWFAklaRGsO0SPJs/8uv+zgQ8t9dOekCMJfBvwOe1koQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:09 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:08 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:53 -0500
Subject: [PATCH for 7.6 02/26] mm/page_alloc: add alloc_folio_pages_exact()
 for NOMMU
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-2-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQZPR01CA0096.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::29) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 802cb3eb-50ca-4e4b-6b8a-08df5baf9a52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	87xBWBKb2tl173qcy7GpMlmOUqTcIfamHJXtZTkpTwRH6Xu4FHSwdDm3KhTLtX1jKsjxrz2fDKNSzof13EfQztfd4LiIKOYJ1H9p4cT20tBdKyaMS1hBv9PTKSRetinkHsOS7rlS4tws2fcrEs3ulW1soca05NuJwbZFjlJwvUnfI7VlgCMjFqs+wpjWxwV7/UMd0DJ4ND1MwuyFpgHwqZIEsGI5yMdWE2Q0DWfLewAzg5uPmyS5qOqAqDusIWdHxwOZDzdtBTSCWcbbnBPsQvyVETh+uTbXnsJbVBPWivRD9F5QOZ7WyIZiv4V0fQ1bR5XKhIpJB7YcGTVP4zSb4U4jBIVFmAQlthXdUAHYu8BzZlFTMiuLZ/Up7/PBQgFfDORDe1DpWMYVREC3Un8T3VFFO5uNVM+pZWDw3U1uSDj/w+QVsHwPg17XDuCx2n1NnpDX+a9hAvSisXA40gOI9lgjHJj1hVOhvXaT2pVQsGCjfEX/D+iPkAheSUZJKuX5+SqHZwVayVVd6W6PcFYvVGtQX0BTuo0GLkWubB6YG6hce6C1hvh3rxZRWieXr8XutQmIpSw9MJRXqXmNq7aM4OrGR7fzx1JA8RJBwRVccqn5AIok5Ow11zOxnx1/2Rvc0EhRZcBzpk+N3MPFpOQtFuxXPx71luxwHcX1z59xenM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YTZUR2RJMk4wOVY0WnY2RUR5MVJFNCs1cUNsU3FjQnpacVlpN0JPWFNNN3ZY?=
 =?utf-8?B?Zy9MMUhrRm9iY2dkRlR3cENHcFB1NXFlV2ZXQWg4ZVB0NkMrMmFrUWd0ZXYz?=
 =?utf-8?B?b25wSU5mdUM3Q2NNUTNVanpQRmo4aWdiYU8vdlFoMXdmQ3h2dk1vUnI4Rkt0?=
 =?utf-8?B?aWVIZDNkZjNhSU93MlRIdC9BNWJSUjJOWEVaV1RwNnpnVGpQRjJxM1kzc1Rt?=
 =?utf-8?B?M3hNbFpaYWMzczRkVnJXTFQ1VExmQ0RhZUhtNjhNclRmb1BSVTlzM0VabWd6?=
 =?utf-8?B?TXdBVDduKzRiejVmb29tbzEwSkw4MHFhbElndzdXWEhacGEwclJvWnprb3g4?=
 =?utf-8?B?T24vL1dIVy8yd0xSdm9oWEF5cFQ1anY1RTdJTVlnY2s3Mjd1SUd0dUt5Rjll?=
 =?utf-8?B?YkdwaURQYmIzaW92S1FMb1VZMS9MUVVsZlExNm8vRTBEdzNrdjBVdm9jQWZT?=
 =?utf-8?B?SDdsUXJLbnB2VDg0Q3NxLzRSRG1OTStkazBkUlBSeDJ3bS9GVWRtSmt4bzVE?=
 =?utf-8?B?NEFSVFBCSktWWG9iSDNQWWEycCtwaUR6ZktwWVJrNndGRWVkNGMvYVpBMlAr?=
 =?utf-8?B?SXhLVzZJU3h0cHlHeEp1blZEQzRxWWFiOWtRRE02eUdjbDdZdERCT29UMHFI?=
 =?utf-8?B?WnBUYmt5SWdlMDg2ajQ0MW9DMFhBTUE4R1paRXloOFh3ZWRTSzNnb2phUGQy?=
 =?utf-8?B?Z21aR0NmUnlrV3FlYmtsNkdaZmFhbTJrcnR2d0pBeEJDYjFPZ2lYS2RvMFVv?=
 =?utf-8?B?bHp3WkJJNnZ2UFYrYThTeFk1TkRybkNsdG96Y1FBbWZ1cGpxR3plSXBNd2ps?=
 =?utf-8?B?V2JMTzR1dUJnZFpjQkJKamRueE5LUGljbDVWbG9Tb29aUjIzYmxFMWNwYmUr?=
 =?utf-8?B?NmNhbVo4dnNRZGhUWW9RRHpLQUpwd1ZQZ05TVTAyUnpZUXN4Z3h3Kzg4WG1h?=
 =?utf-8?B?ZEZUWkxWWVQ0WERHV3hEM1gvdGxaS2x0djlPQU1oT1ZUK2t6RklVT1RCUW45?=
 =?utf-8?B?VVpZVFoyRGZCdVFJWGFXeUdDRXlzUko3VnJGcnNpZi82dEhwYnQzdjVWQjB5?=
 =?utf-8?B?NXZ0THJEb2x3N2xjVlduaXVrRTRXQ0JBM3JvZ2tLRjNQdi8zWXp0Z20rcXFp?=
 =?utf-8?B?SmNURllBUkdOK2lUc1RjYWNENnhjN3NUbGNiSjRrSVFMQkNYVWhIVUlJUWZP?=
 =?utf-8?B?bkhSY3NTRXBVdGIrSGFOdURBRTFQTDF2WGxSbXRzYU85V3RlSG16UlpYS3pa?=
 =?utf-8?B?K2JvL3pkN0VCQVVuSkJEc1h4YTZvcHI0STZodkpwZjJjcmNrNFdRWS9uQjVM?=
 =?utf-8?B?a0pHTm54NkdkZzFMdlB2MlBIYkkzQS9ONGluM283N0k4Ung1a0JqTG00NURl?=
 =?utf-8?B?aTlPRy9vZHBKcGwxU29JWUZlZmNGZlRGd20wNWExamtXMTZnbWlGNisxaDVL?=
 =?utf-8?B?d3VUMDlYYzZ6cnFuRnJNRTU5ZUFiR0luZ2pkaXdrTXVUMEJBb1N0cVY2c2pT?=
 =?utf-8?B?aU0ybERzYVUrblFORGo5UDJaaWRkeHJvdFFRWWx1eDFiZHZ0SGo1Y0NXdjFh?=
 =?utf-8?B?cWZBcnpNWWJjQTJHbC9qVk1OVEdScFZPMlpnQ2ZVK2FEV0ZJUHJCWFlOM2dz?=
 =?utf-8?B?ZW9wVVpKTHM0aXhwY1NwWUwzclRRS1U5SnlsTWUzdDFkd2NDdWZDR28wZHdV?=
 =?utf-8?B?V3RBR1ZvUHN5M2pPVjJ0RUljK1JHalRvOGk4akJBK3B4WU9aTTJ5bXVnVkZl?=
 =?utf-8?B?NDdiYkwxdDVhbnluYStueDNtdDVhTGV1NTBpbzR6eS82QmE0V1Q2S3Y2NjVz?=
 =?utf-8?B?K0J4ZHBZZ1MwUWxkM21WUEpnNndSQnBHdUlEVDJDeThYNllKdzZTNDBINmlY?=
 =?utf-8?B?ek1pTUowRTZXd0RlZ25XMm14bmRVVzhYSE9JUmJPaklnWk5OYVp1bWc3MHhm?=
 =?utf-8?B?Nkd2V1R3VE5TUTZzT29aNXFZV29veXkzUkphdHA2alRjWmJSWExEVGlFeW1J?=
 =?utf-8?B?Y2hGSzk0a2pGTWxCWEVpR1hDRnM0YUlqRXlONUhneHZTZ1pOSzZvQndwT3JT?=
 =?utf-8?B?NXFXbmV6K04vYXFIUkR3dXBDeWxSeUdjYjVqRjV5WVlTSmtnMzh0a08rb1hC?=
 =?utf-8?B?dzMxNlUzeTR5aXNMSC8rbVVIU05EdURLdHpQTnZNSEVYcWNLTlVlTVNBeWh2?=
 =?utf-8?B?UmZUeVlJOU1SUnQ0UnZ5VHNmZU9yMGJyUEV5ZmNSeTd3QlVEcVp4WUhhNjMx?=
 =?utf-8?B?djAvMGtaK3pJUXdLMnZtWGR2ajFYU0IxOGd4aUl1cGszVDRYZDN6ZUMyU3R2?=
 =?utf-8?Q?tHYorKTNCQf/teVvB7?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 802cb3eb-50ca-4e4b-6b8a-08df5baf9a52
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:07.8751
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hBnC3/jdiRBSFwdMgPYfzvfUwZ3yHuOdZaZdsr57NkrMZzfB6tYG+QSH//bofvFk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982

Add alloc_folio_pages_exact() under !CONFIG_MMU to allocate an exact
number of physically-contiguous order-0 rmappable folios.

It allocates a power-of-two frozen block via alloc_frozen_pages_noprof(),
splits it with __split_page(), frees excess trailing pages while still
frozen, and converts each remaining page to a rmappable folio before
unfreezing it with page_rmappable_folio_unfreeze().

This prepares NOMMU ramfs to allocate page-cache folios without
converting refcounted pages into folios after allocation.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Vlastimil Babka <vbabka@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
To: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 include/linux/gfp.h |  6 ++++++
 mm/page_alloc.c     | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 52 insertions(+)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 63a7654c725fc..73b1d4f4973e0 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -323,6 +323,12 @@ extern unsigned long get_zeroed_page_noprof(gfp_t gfp_mask);
 void *alloc_pages_exact_noprof(size_t size, gfp_t gfp_mask) __alloc_size(1);
 #define alloc_pages_exact(...)			alloc_hooks(alloc_pages_exact_noprof(__VA_ARGS__))
 
+#ifndef CONFIG_MMU
+struct page *alloc_folio_pages_exact_noprof(unsigned long nr_pages, gfp_t gfp);
+#define alloc_folio_pages_exact(...)					\
+	alloc_hooks(alloc_folio_pages_exact_noprof(__VA_ARGS__))
+#endif
+
 void free_pages_exact(void *virt, size_t size);
 
 void *alloc_pages_exact_nid_noprof(int nid, size_t size, gfp_t gfp_mask) __alloc_size(2);
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a4695cd493afc..d62ce3f9a4e9d 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5820,6 +5820,52 @@ void *alloc_pages_exact_nid_noprof(int nid, size_t size, gfp_t gfp_mask)
 	return make_alloc_exact((unsigned long)page_address(p), order, size);
 }
 
+#ifndef CONFIG_MMU
+/**
+ * alloc_folio_pages_exact - allocate an exact number of physically-contiguous
+ *			     order-0 folios.
+ * @nr_pages: number of order-0 folios to allocate
+ * @gfp: GFP flags for the allocation, must not contain __GFP_COMP
+ *
+ * Allocates a power-of-two frozen block, splits it into order-0 pages, frees
+ * any trailing pages beyond @nr_pages while still frozen, and turns each
+ * remaining page into a rmappable order-0 folio before unfreezing it.
+ *
+ * Return: pointer to the first struct page of the contiguous array, or %NULL
+ * on failure.
+ */
+struct page *alloc_folio_pages_exact_noprof(unsigned long nr_pages, gfp_t gfp)
+{
+	unsigned int order;
+	struct page *page, *last;
+
+	if (!nr_pages)
+		return NULL;
+
+	order = order_base_2(nr_pages);
+	if (order > MAX_PAGE_ORDER)
+		return NULL;
+
+	if (WARN_ON_ONCE(gfp & __GFP_COMP))
+		gfp &= ~__GFP_COMP;
+
+	page = alloc_frozen_pages_noprof(gfp, order);
+	if (!page)
+		return NULL;
+
+	if (order)
+		__split_page(page, order);
+
+	for (last = page + nr_pages; last < page + (1UL << order); last++)
+		free_frozen_pages(last, 0);
+
+	for (unsigned long i = 0; i < nr_pages; i++)
+		page_rmappable_folio_unfreeze(page + i);
+
+	return page;
+}
+#endif
+
 /**
  * free_pages_exact - release memory allocated via alloc_pages_exact()
  * @virt: the value returned by alloc_pages_exact.

-- 
2.53.0

