Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451419;
	b=BM7WofWk04lm/2Pm2O/7jo7Cvj39r+hV3A7F7oWRwinUyZUaI9mgfDpJvUjUZqkwq3VG
	 4lbDPdtdcQ+P4WPAqzMWu1JxH6IPFARtO5eRelnjZ5EfWQkWnWsrecqG15g6ugD6Kq9Zx
	 p2NKI0b37+n4Y3d8MQKLVhy5vjdnN7R86tEISkbgO16Iwu/tQjRnz4wgSx86+y9SmqXYU
	 a7OmosKcNwGGbsiPB8MS+ml/1SBn8eCGfpoJ7qnhcGzXBdgRb/4hclEQI9q/BWPGnMZVV
	 shPboKapb0KSuijA7WgvPSL8y2RDAdylIqL1rMiSaB88d/j1/GGyzXAhWSrGUmAiKtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451419;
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
	bh=ZzhoyZ6Z2PRbHdZdA14xD2fzcyunGVprhCRbF0d/Va8=;
	b=fuVzVLM8RC4nnjiLYMopE7L+SaYCH5Er4YQq146SP3Rsuhk9k3muUrCRNXiD2c/mgeu8
	 Tu86nCFX15ySdbqL6jVYlq9f4IhnBUgposrRnbF6ks2bu+9m4hYSIgu1H+0Tx3L4belEG
	 CK6h1sSvVXK/fukcw2+/4/RMDMSd4VHTCsVf5TTwka+0eajiL8QN+G1UX/vxze8lEPSfl
	 bh9SYgf1Gck6pu76UlladuEh5LfqbCNmor+l/ArimvuJCwlV78gzwB2m6fFhu+aKXhA/c
	 IyDwDqg15w/9xRy5XWA0Vy6/yLawMvld3MGhRkX3koG2OgtTggmtmfO6cbuflb9O/zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n4UqYDzn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.55
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012055.outbound.protection.outlook.com [52.101.48.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC05C60A2618;
	Wed, 16 Dec 2026 20:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC05C60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n4UqYDzn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OM4NZZlEUnnyUvVF4KuYgKsccKRlszasH+lGO9i8uTvkQyr8Ab0qrPCnPQvLZPLLPoXhfYaT+v8Q8xbU6ejM5SFVCNN9Jt4zoGZzT+XPzcSdPHRS/ffCHnsr7sK46xfaOpydz/PLovHTBjhrDo/jD84Povr7lTaeVF6FNs1WRjhJ7pHBJYpQQbXCK1p6AoGT93T+uOvHXMeeoGu7rr7gxBI0sJXJv/0ngpzPKSPlm9vRTY6YAj02B5qnEnPS/QE3QNyE9h3P9TTa5zN5K+AMpn/bgNnSpnuBUvzKeXTcgkzoddPTdmFdJmNfk8hij1H5mHHxKOMjREZEkdYMrSjf2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZzhoyZ6Z2PRbHdZdA14xD2fzcyunGVprhCRbF0d/Va8=;
 b=O3PxgbOyZAJ1AVa0cq7yJ22zogxOdKQq38fpql5UaXCxu5xr1JGuInDYP0YW0fSHaCluZoqeGjagcFA7Ywv7gKejs0tPewJEith8J2n5KTTdjGtLtkActvYA2BIeHzOK1Ps48dxblQ/mB0e+dg5UBCjcVMuE1BtLA9PNALYiW5fFSyHa7lw0OUJEFhZMRqVEXI1CyTSIZ0Dfin76vG6ixqOnOsAAIK5iQOPpnqWcpb/fUu4QT/s5uKnfPJ8gsvuGBX0kqD54PNENxGURc2iFcUvLPXhIFTERRKZQETk3nhFj9pWlwYiJ/haBX2Ir9vwExj0WFArIEROOcNFuabpEXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZzhoyZ6Z2PRbHdZdA14xD2fzcyunGVprhCRbF0d/Va8=;
 b=n4UqYDznXhfVi0u5j2PEa2clmiuZZo7zaesyc6xfrKdcaNsR0Ver5aTkcTzfrY/WjFyZD3KEuBrQqrmqLB53Z74X8tcdPFQkm7bps5bjuugMZbaLGbdxLrb6ZMG6e0kTExQehc0o087P6k+xR3KXcaf94ij/5sskLJOA1zHdGVo6HDV153wMs1nijK5aTky+TE27xwo8UGIwYHvbbFuV6qkWz6biGL7wY/2PN93y71djJPlW58jNQL0kOansxTKgn7pYwsZkpCR2ayDy9wg0PvUSp6K4oxut7bUPtmY56V828suXVdlo0MgiB5iv3ByVIX6kJgWfhmAq1tqiaOHeOw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:23 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:23 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:01 -0500
Subject: [PATCH for 7.6 10/26] mm/zone_device: convert
 zone_device_page_init() to zone_device_folio_init()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-10-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQ1P288CA0004.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::22) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 809492b0-28a6-44a9-d91c-08df5bafa36d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fdX3qA2Hi5yvNMAPwR69mTRQRwjwvWQvWF0ozgl2DlY0VUeXu+/EGW6wjjwbI7oEdSGJxhPkLSF/CxdKBunL9P1Jm5B2nl67HStm9t8pGko/ZfkKNYwwjOr2ZK20Gnetm6UBH3r1wcritLks7rLXLjs6T2O7Bg61k5dBszAiCDAwHLWf54joZrBqh1y25GlIxRlt0IyifATrTdWd+BLIc6V0rtgGXK+aNulUY+1ELpOF3xEYzB2LvjKNpBrltEgvVKt/CQPbhGiWdNt+zE1JNaBmoSGBwmalDa+Z++ouUzA7/e75YRZK+rRQFDCUOwY/XQMSzR/FTPkWR5cOpvm2jVrhhuoQL6RM0M5pJvt/r+bHti/HcA8HPROKWeK7ILrxvAe/reXtCefQWuDBo2mZxcfXKPtK+h/aI5ghERFXKUh3ReBGaZOsnPfwi1DrwEXWT0HxIdF779C1T7mXtDR909LLkOgo4hSLkptbZWIc5hFy5dFFJTXHydUfvtdvNftmkB5hSu2yZRyx85LncEIOkgPhXBmJ2RR8nsJ96YPGyw/wzDa1B+sBcRkTwgtKjONF4VW6oj3d0adWwxkBkzT8i/++zPhpiWmsFSMn19U18+sxpsAwMSJARMWMvQ/yd2BPHsIn3xskirolNx6wn5/BwiKQ1o2wPd0HM/aMeBdiLso=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102130727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RTZHTVIwalNBN3JoaVVBenA1bXY4d0hIeHpJV282QWdCWGhQSG1EelI2Z3BR?=
 =?utf-8?B?TCt6ejltbk81UU4vOGRVS0tPeE00QmNSbTc3Uk1ydEE1MGxOT3NlZGJTaUh0?=
 =?utf-8?B?OHNXWTN6OGRHZUZ6SWI0cXdjM3haTENidmk4UFVTbEtqdjhNMDgyV0drNU5D?=
 =?utf-8?B?RldFSzNHeXJwOFVPWE9RNksrOXYyRU9GRmZhaXZ3YTRtSW5yR3dVTVdCYkhm?=
 =?utf-8?B?ME15Z2IzVVd4TEcySnJQcnFETDlQSXp6d1JXSWZQMSt0VFFER0w2Zzc1L1BP?=
 =?utf-8?B?NE5IVUc4Vm1yRmhNSklVcGcyMGx4amt4UHNQdVkrdGZ5N1VuS2RwUTB6MXJq?=
 =?utf-8?B?bmdIYittdVZ0aDV6N1NyU1FORjRsWVFvek4rdHZ1cjBlc1V5Q2FvVGhieUgx?=
 =?utf-8?B?VWdnd3d2cnIra1ozRGNSOE5wUkdxbW1hOVowdDJFOHpMUTB5eFY0NzVlVW5L?=
 =?utf-8?B?cGZhVzFHR01SNklRcTd2QmVCRytqbTdHMVJRbk85RVpHVWRWRHNaMFNGTnRo?=
 =?utf-8?B?VWREYlJkR3RSMjdhcXYwZTJUaW1qOE9RUzluS2s0emhUY3Y4ZGxpMUpsWWUz?=
 =?utf-8?B?dFVRRlNDNHVjL1gyYlFlbjd6Wm5Lc0RXanFzaG91UnpDZWdaRFdraGdGaVlz?=
 =?utf-8?B?aHNhY3d0SHJwWkdYK2R1ZjUyN3RCWkNJU1g3eVpHUGlUUkRMTjJKU2cxLzZj?=
 =?utf-8?B?d21nOG82M1UycWJickpaV1V1OFlCK0pSUlN2UDVTMkZkdzJZV2E0TUpOdGF3?=
 =?utf-8?B?VDdIaHduRkZXbWZjVGYzeWt6WFVKMVBNMzlyTjhsTFVaK0NQWjlTYUt0UVQx?=
 =?utf-8?B?VWJQSm9iQTYxTk1EbXAvS3VBMEQwUXQwRXpPNEZNL1o4L2pJZXZ1eFZyYkNz?=
 =?utf-8?B?MmFncXB1RTlPQmtISnZxd1dFNUZFbU5Nc3pMNEEvaGJ2YUtaWlRWMDVLWUlQ?=
 =?utf-8?B?VGhoSEozQmdwOTZobHdXQ08vZjhZWlpaSGZ3OEJGNGlXZGtIdHhNRXJUcG5y?=
 =?utf-8?B?VGk4UzQxWEdJSG5FdzVJYUxFT053RkdGc3hiV1FnampZRThXN0JIelQxY1lj?=
 =?utf-8?B?YUw3TXU2TkdLbVNjV1cxL2FQeUwwRGpOY0t3KzZTVTNoMGdUdy83eUJlRSti?=
 =?utf-8?B?T2FTY2tuTXdjbW9qRXMxenRESXZKZkp1bFk3ZEtidngrUHVLUkNvKzZCa2Nm?=
 =?utf-8?B?NDBNeUdkQ1JadlZFYlhLOGFDRG9LTGorV3hISnRUd3NaU1U3eUxMNms5ZEZC?=
 =?utf-8?B?SWovaVZLY3pIdTdoekM0ZlFOQk5VZTY5S2tzdHNyV2lqNFF3aFA5OUtBT0w1?=
 =?utf-8?B?ck4rclVHMGZwYkQ0T0N0WWtOMzYzeGt4c0ZJZTRQbFZ5VEludVoxT3Z4WEx2?=
 =?utf-8?B?Wm9ObXQydWNxWGlPaXZiSnNSaHNuTDFVd3RpR3BlcmZydzY2NzdLVnllTEhN?=
 =?utf-8?B?UmRwMURkdXRKK3Y5eGhkSjdqY0RyZHl3RVgzWVV0dGw3UngyTSsvcU9Vckt5?=
 =?utf-8?B?UHRlZEQ4YlBCWGxiUXgyVFhIeGNRR2ZmR0pOcGVFLzl0L1NseUM3bHNWVE1Q?=
 =?utf-8?B?Q1hsV1BCTmpWUWxONVB6bTIzMnFGZHJZQkZsanJwWjd4NnZEVkJ2YUZWWHRQ?=
 =?utf-8?B?SU5sVHBTd3d2OVd3WTUwYnlZTHdsUGlra2Jqd0pZdHkvMjJkTXdzb29CY1cw?=
 =?utf-8?B?RVNrcE9HMmRwVWxQUUdNdHUyUVM4Ry93dS8zWTR6WXBWbTYwV1QzM3k3OU9Z?=
 =?utf-8?B?MlE2Ti8rSk9RU0VodDJyMlFlYWFKSzdCWGhtTlVKck5MdUtlVmdwSkwxZXI2?=
 =?utf-8?B?YmViRHM5aGtGaTVuU2F0bjduY3ZsNmY3SEQzVzhGNEVhZXMvNUVmWGpvWHZs?=
 =?utf-8?B?QnRCSkl3NERTYkZnTFZzZjB4N2w0M0ZGUmlIcW5JOFF0clhyQ3lRNm51ejRl?=
 =?utf-8?B?ZTNlNThZMTVDZEVMdjVvQmk5WXJ2NitRN2NHNWRrR1ZLN0xQc0JHdEhUbjdK?=
 =?utf-8?B?VGw2cFlYS29sNkpncEpxSko5RlBSOXJJVlhLMVdYN1FZQ3U3RlpWU1pjSkpk?=
 =?utf-8?B?N1d2U29PdmZUTkUzMmVmUHFNeXM2SG5kVERiQWNWcVV4c2RrbmZVVXcwWWtE?=
 =?utf-8?B?TGdWd1dLWXlNSlJtZFdWUmN0VnROWmtvdnhzQkhSaWg0K2hkanZ5RWw3VlNB?=
 =?utf-8?B?NU9ZQ0pJVHI4OXh5U2NGVjB0WDZMbGlEWGhIbzQxc1lETHg4WHU4cFBmaXJM?=
 =?utf-8?B?d3g2c1liZCswVXFiSzBsUmtPUlNmNGprWWE5T0RsbnZQN0tpaW8vV0RxS3Ba?=
 =?utf-8?Q?kKMAibZZboeZqvhJAp?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 809492b0-28a6-44a9-d91c-08df5bafa36d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:23.3380
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PAnU1ZTiSfm7/9Dmm5Wx9G4uYbFtfUxD0DctBSUrBazFHcbSEMgdeX7nVnEJSWfb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

No external zone_device_page_init() callers remain (only the
zone_device_folio_init() inline wrapper called it), so convert
zone_device_page_init() directly into zone_device_folio_init() and remove
the wrapper.

While here, fix the order upper-bound check from MAX_ORDER_NR_PAGES to
MAX_PAGE_ORDER and call folio_set_large_rmappable() before
set_page_refcounted() and folio_lock().

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Oscar Salvador <osalvador@suse.de>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: linux-mm@kvack.org
Cc: linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 include/linux/memremap.h | 11 +----------
 mm/memremap.c            | 20 +++++++++++---------
 2 files changed, 12 insertions(+), 19 deletions(-)

diff --git a/include/linux/memremap.h b/include/linux/memremap.h
index b5e5e626c7a59..2f95ac90e4ba0 100644
--- a/include/linux/memremap.h
+++ b/include/linux/memremap.h
@@ -224,7 +224,7 @@ static inline bool is_fsdax_page(const struct page *page)
 }
 
 #ifdef CONFIG_ZONE_DEVICE
-void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
+void zone_device_folio_init(struct folio *folio, struct dev_pagemap *pgmap,
 			   unsigned int order);
 void *memremap_pages(struct dev_pagemap *pgmap, int nid);
 void memunmap_pages(struct dev_pagemap *pgmap);
@@ -236,15 +236,6 @@ bool pgmap_pfn_valid(struct dev_pagemap *pgmap, unsigned long pfn);
 
 unsigned long memremap_compat_align(void);
 
-static inline void zone_device_folio_init(struct folio *folio,
-					  struct dev_pagemap *pgmap,
-					  unsigned int order)
-{
-	zone_device_page_init(&folio->page, pgmap, order);
-	if (order)
-		folio_set_large_rmappable(folio);
-}
-
 static inline void zone_device_private_split_cb(struct folio *original_folio,
 						struct folio *new_folio)
 {
diff --git a/mm/memremap.c b/mm/memremap.c
index 11d1746077c5a..5d979f0d83219 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -491,13 +491,13 @@ void free_zone_device_folio(struct folio *folio)
 	}
 }
 
-void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
+void zone_device_folio_init(struct folio *folio, struct dev_pagemap *pgmap,
 			   unsigned int order)
 {
-	struct page *new_page = page;
+	struct page *new_page = folio_page(folio, 0);
 	unsigned int i;
 
-	VM_WARN_ON_ONCE(order > MAX_ORDER_NR_PAGES);
+	VM_WARN_ON_ONCE(order > MAX_PAGE_ORDER);
 
 	for (i = 0; i < (1UL << order); ++i, ++new_page) {
 		struct folio *new_folio = (struct folio *)new_page;
@@ -532,11 +532,13 @@ void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
 	 * Drivers shouldn't be allocating pages after calling
 	 * memunmap_pages().
 	 */
-	WARN_ON_ONCE(!percpu_ref_tryget_many(&page_pgmap(page)->ref, 1 << order));
+	WARN_ON_ONCE(!percpu_ref_tryget_many(&folio->pgmap->ref, 1 << order));
 
-	if (order)
-		prep_compound_page(page, order);
-	set_page_refcounted(page);
-	lock_page(page);
+	if (order) {
+		prep_compound_page(folio_page(folio, 0), order);
+		folio_set_large_rmappable(folio);
+	}
+	set_page_refcounted(&folio->page);
+	folio_lock(folio);
 }
-EXPORT_SYMBOL_GPL(zone_device_page_init);
+EXPORT_SYMBOL_GPL(zone_device_folio_init);

-- 
2.53.0

