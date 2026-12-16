Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451407;
	b=W91tjsoITkyW04bLfrONnOYxtNaA48HhnfhPXMu4C/zSkhJl9I6uUhNyyvRMJk6VuYPv
	 m8n1WVFD7djCGp/YIoLUUoqwLf/O8Gm+UPIvGNYUL8qLunbQN947rhnsHRQdCJpCWcfxG
	 G4BLsWE/97Jah9hzyoWBALidDpcq7xzsx/4b6tAaTdAq9V2B5l8LJln3qQNoevl05E9J7
	 76w9zL39D22qXrvyTrDrnqR0iz4zRokuSpMRaOyZXt1sBp3G5EKqTkusEygeRrfHk/OLq
	 jrchWxvcjsQ2y73yhr8ZQtHCYE8LJRR1OtxLGqHKnK1SfCSRr0wwoEwJEKGQ5ymELMQ==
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
	bh=pvZLivSZL+LA+bMQ2BOmweFC46F4+bYmxmMwUVQnfgM=;
	b=n+bL4RJCCNS8N711uMrasL46mbcVgCQbMdOEH/gtUNoEd3U+DDl5x8SMZJVpMxOOSYrh
	 J6WO0EU+toMubul/XjctvGdz3MzIU/dk1rwzxzHCHPVV5ZIa04Jh/uxktanRPLl1PfF54
	 WPrG3svKM2RrOLrfdlqZrdmHLAXep8jclMf2TyG0npXScaVwgah6PJSifI+LjMRwiuy7R
	 HkyQQfxYWhGqmQBPSCIehBlemivgLCtnzlWC695DbGiKl6Yqdd6aIUzBph0qI1PJFX/bI
	 R4HotWZ7nSEIw4mZxjgXLEBSMgX5edMlb+eV49CWkxOkNjl+6ksDfwGQVXxHRGuvC+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zk4rlV12;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010010.outbound.protection.outlook.com [52.101.85.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780C6606A33E;
	Wed, 16 Dec 2026 20:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780C6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zk4rlV12
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q91jwPEiaaicyj+y9n47o8jynsMuX3N3XDv+S2C+tkYbBhcC8El2QDKpsEw5Q/BegCVYLmlTE6fd64Cc81kOaqdQ9FZmdb3JDWUAkPJIA2YG3p9mflwyvAA8LCB7cJLgugq3fChyTAFjAxLzzwdiQUfVVUY7Oo7pS7Vli+IEJQXwnqJhw35GauRsAaKd6xyIEMdAgGA6/OMG8mpm6Bk9X/I1/ikJwdLetuKl2D0I6qCDnrcKxgkNkbaHbwh+0Vd8qrqr+RN0taYRl3J1jv8PN99/IqtZ7ylsl+8eYPvqQ+y0+fu6+rAsO5JU05LfwKQEt6tDtA2uDdoy9X4Ma+6X5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pvZLivSZL+LA+bMQ2BOmweFC46F4+bYmxmMwUVQnfgM=;
 b=rassegVpz0B6F0XgjwJQtrxJK1I3WfWF3J3G/pBpiQ/PJBIF9JTXAP3xku6gNpiUQhnw0g6xJNdgBB0MuxUCjgezVeR3GEapo8vKbIt4oo6wh67WugiZaGc/qSTDtxTvNkM+iVxq/m0KfI7AH9dXxjmGu08FKcso6DorfBTRKjIyQcjUYLRKrQoTgaap3oD8a4MMkqImml3dUAMcG5ON7JnsfLP4KBrBI3Gn/ereCH9zp0iHtUjER+7yjikzPiySbpULZoAGJy457aIFnNNBqLlRcawgaPmycJ+Io1kZqd6lj3qYa4KVF8N7AfRSoiQeFp3g1E6PDYAOxHaU4pRi2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pvZLivSZL+LA+bMQ2BOmweFC46F4+bYmxmMwUVQnfgM=;
 b=Zk4rlV12YnD4kcBIdA5DvA/gtrBKvcDS8/5Uwo/lzR6tK+zzrE1vYJcH4dBxrvgecNRUJP+BKpe2iTvTeu6PzjGWXsg1VAzi4Ocv/fndhx4pgX+UiyewxBqSjAWhT7GIholZqAWJ7EVeZV3SGwy8lRr4Ij9gH7K4GHSdhrNcre4JzBVVlGNJpqo20SjW8vIo1nm2cT14r6EUBI1lkNI2hq3V5oYOdQRop5anJlECOPKU9KKsQglzRV/iulc6acAQD6aowtgHTUNtWdOhK7YuwMFqw89etzi78wMzzXqrplsrruBHlN242jgkiqhFrzQexshhW9mpITwLKlAu/x3Vow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:18 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:18 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:58 -0500
Subject: [PATCH for 7.6 07/26] lib/test_hmm: allocate folio instead of page
 when order is 0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-7-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BN9PR03CA0395.namprd03.prod.outlook.com
 (2603:10b6:408:111::10) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 841002cf-6fea-4cac-208a-08df5bafa046
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ezeG6McO/Q8DX1TlO2VAZt/z0U7j0Yo8N01GFjjJ2e0drlpkzsa9dXNxLkq2FRq/ZKUp2GOcuXe7iGtxO0vV0ytPhkk8NXwCsNt2TDmBH/Ga3ywjMCE/wARJQNjEsTjINzf0l9JRfUUGlOEyD6vaPLFR8FgmZdyBsHbLBywc1BQa1n9u3HL44bSi50JrZGkNWGllYmLnMAnfVR2RDFD2I22TKjSDSD4wjvUhbwRKFUP0mUT99yAXr0uMq5GxTvHJUgGAQvOGBG/LuAvy5IBa6E1LSpKgLn//Ctfy8fA65UFScfS8kkvB5DTzHM9qz5gsxyyOGLcpropPfrQCbqvoZmIxtaXlwNSxIUzOW+G1EZ01D4ktfsHz3gD4i3ozzO+fYSbQG6D+8r3JpqJt/gpA+ygxN7WoohHwYbM9gFgsbvm6Sl7mYlNpxyT4BWs4PLvueXM8Vym2TT5l+gPIToJGI+c8UG1dM+CPJfNgglgeoVuUoD0aWfhy8HIRv6qYr2jgUQGBTHPPpAohWWpEm9G1vG7osSdhOZU7wD2ZfRKww2NVNS5ms3dhXrJ50k0SmrGm2461oK33chONDFchvAXZCz1nVaTcUBta06VnDEVvmbFMldouJE+8kCkIaVyyuLtzCB5JWGHwQZC2hsqqOdm6WsiFQ5J1uzni86IigorXFV0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bWZxNGVML3Arb0g4TERKYjVITXBBSDFpclFCVXQrYjZPUHd2NElxcmRwVGpG?=
 =?utf-8?B?SmhXQXVidU9FdlNyVFBmSFFXTzRIaklORndtTEFVODNqMzZKNFRSQjYxQ2Y1?=
 =?utf-8?B?YWJaYWh0bERGdnZ4VXc5UTQ0K1Uva0VxbnB3YkF5SWs0QmhDQ1ZHbHFiYlkx?=
 =?utf-8?B?MGp4UGw2RkUrZFNKNURBTjFHRGtYVmI0NFo5SG5kd2tUVjNSdWo5dXpFVGMv?=
 =?utf-8?B?R3lzRmFxZzVnMm5nZjBlNVkvdFdQQVAzOFc2dTFzU1lsdmdBcW1LNWYwVHEy?=
 =?utf-8?B?NHhWN05McWtTZld6eTRmVnpJNm1uQ3hLK2t4NGZYQzRleVhVYmwrWDRRaVFj?=
 =?utf-8?B?NFoxM3RDR29tWkUrV0ZVaXdKTjJoajB0aVlXcjRERlVlVmZjdEVlbGxrM1V0?=
 =?utf-8?B?NnJjelFNbFJMYzlLanFwODdLQm9CNjNKcUxUZHBHUmJrYk9TbHdGQUdQYzM3?=
 =?utf-8?B?TmNjb2dobnBJNDVlcDc2azkwbEhFTlZTTkdpYzJFKzZrTE1zM0tDTUdPTXYv?=
 =?utf-8?B?UTdTK29BUVZ1Rk81UDIzYzdlRmJBNlh1dXBPdi9ZSzU3WVJmZEEvWlB4Qmpz?=
 =?utf-8?B?eU15TG1zVHFWd3ZnVW1aMjVxKzgvc2dkdHpGTm9Ccm1LRnljVHhaZHZCUmpv?=
 =?utf-8?B?RCs5QXVxQnIyb3NlT3pCZUVteU14ZXhmbDRGZytzQ3AxR3liSlVHanNCVUpT?=
 =?utf-8?B?ZFN5bWtQMzAxQWI1emRXejlYSVR5dmd2YWtDTDRISzl3MUUyVzNTZHdadXNz?=
 =?utf-8?B?UWFEZUhuZTd6Snp4aGJGdTMwajRnOUV0NDY0ckZYazlEcVBLbmJuL1NIVDdN?=
 =?utf-8?B?UzRyMGZBLzVRd0YrbU82SE9YODdTcCtJaTlqN011VnF0SU5LYkZOdTEwem5Z?=
 =?utf-8?B?bkFmU0lwdVd6QkhLYW5vaHcwaFQyZTk2NmxKdGlaL2JXYTVIbkZjaG00WVZG?=
 =?utf-8?B?b2lmWVgzWVNKUEw0N0xTQmR4YjJNKzdTTTFiZ01EdlA4YjFqWUhBMlBjQjBJ?=
 =?utf-8?B?dWZqN1A5N3Ywd1R1UHhlWkE3Nm5uenNzOUxoUGhIVllkU3AzdkxxK2hJN0Rv?=
 =?utf-8?B?MnBZV3dockpleGR1eFVhajZXNHd5cDcrZGJLcWtadzdiQlBvT0VOR0JuSnY5?=
 =?utf-8?B?ZnNna0MwM0VVejNmQUJxZ2h5bkdzMXZYTlAwSkl6djZmTWpkOHdTdFF4YWdR?=
 =?utf-8?B?WW5TMmRob3ErYm5qSlM5YjhQZnpVZkhqQ25rQzk3cmVUL3A5eVo4MG53MVhV?=
 =?utf-8?B?WEdMRlAyZVlXREpmVUpmTFhPS2xlMjhJaUxFenRHbXFuMHl0UXpOVkhCSUZO?=
 =?utf-8?B?cGlJUzA5QmdpbVMzMllZRGl5L0N6d0lSRmlMOEJFS2hQRmRrcS8xMWQ3V1Jn?=
 =?utf-8?B?SC9vSWgwQTdNM0srSDlRV3RKTU4zeHBrQzZicXdSV2F5dmRZdDlqbFBLMzlx?=
 =?utf-8?B?b05EZDNndVZtUWVmblkranFZa0tMdzR6TW1Qcld3a0RwVWxTOThFczRRNmhH?=
 =?utf-8?B?SXFGbGcrWDE5TDN1NExuaGtkemdpQ3ZJa093WlZLWDVHa3VBZTk3OFN4bW10?=
 =?utf-8?B?QUtlWko1Z2xTY0RGQythS3k0Zkg5aUhkYUd2aktVbjRKUzk2d3plcnJwRjla?=
 =?utf-8?B?MHhJUnQ0ZVhEMERYMjhPL1hZQTVGRWViejFpdUNwSkxXOElYc2oxcVpOUlhW?=
 =?utf-8?B?K3lod1BXazJzS2FVNjI2ZVBtSyt4cGEwcytrWEl3ZEtDQ0VxOHdwUFJlbTcv?=
 =?utf-8?B?VjRGSzFUSUg1b1BoZjR1QVk2T3ZkTlFSQ3ZCd0x4bWlYdU9KOHd0WlJVN0l6?=
 =?utf-8?B?V3dmcXdoME9GdEoyQnZjM1dXSXduR1BXSDRvV2JHRzRFNDFaRnpyVjVoZGpG?=
 =?utf-8?B?UnAya2VhVUhVWExUdElKTHdMZ2E3SEpSUUtKWGRqc1lQV2F0Tlk4Tm50b0ZM?=
 =?utf-8?B?dG5ZNzViNHB0YS81Q1pEbDFxOVpESmkwbHkyZGJVcEpIcGtIak81eS9qd2xv?=
 =?utf-8?B?T3dYVklGd0NpQUxMREJXSkkyUnFPYnltUDhHM3FwVWUzSFdHbFVaYk15OHRS?=
 =?utf-8?B?ZksvZnVDQUpXMlloZ0QzaWZyK3pCYkJYMDRvZzNvS1JCRm8rdXVici9DY2xX?=
 =?utf-8?B?RVBNQ3RoRnZ2TGdpMk8vWmNkaFlCa2VPSXZScEtQZFlWS0tYVVY0WTRZSVNF?=
 =?utf-8?B?ajRHSGtaeHJpUEhKSXE4K3JNVTFpOS9idi84NUxCUDhvSGkrVWI1cnpvR0VC?=
 =?utf-8?B?WEJXQUg1QXhLZHB3cHdFeGZGcDdPTE1Iano2MkVXdWpPc2RNRnFqQmhWeDlo?=
 =?utf-8?Q?9Z8bw8Ky1B426o2Y/C?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 841002cf-6fea-4cac-208a-08df5bafa046
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:18.3222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lLvZVoI6sXcYoF9n1EaK5hH21mHaEulu/Rvcx3WuQ5tiju6Joqpwt6f8qV+ZIf8J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

Match high order allocations.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Leon Romanovsky <leon@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-mm@kvack.org
---
 lib/test_hmm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 8ab6b3ea0e5f4..25ef6a25918ff 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -218,7 +218,8 @@ static void dmirror_device_evict_chunk(struct dmirror_chunk *chunk)
 			dpage = folio_page(folio_alloc(GFP_HIGHUSER_MOVABLE,
 					      order), 0);
 		} else {
-			dpage = alloc_page(GFP_HIGHUSER_MOVABLE | __GFP_NOFAIL);
+			dpage = folio_page(folio_alloc(GFP_HIGHUSER_MOVABLE | __GFP_NOFAIL,
+					      0), 0);
 			order = 0;
 		}
 

-- 
2.53.0

