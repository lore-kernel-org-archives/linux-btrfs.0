Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451409;
	b=2nZ97J6rRTV0DyJ+f3OA5413rvWTeW/EhRWg9P0X5C1u9vPOukhJ7u+o31xK4EKYLZmo
	 6j7Ykbn5Tt50DvJFAOG1UgCUSw33lxy0k5sTiwvaFW/97RvacZW2aTHZxIJ5HZnNthAuh
	 RaUqrN+ZqXJoMBd3vP3MNwebg7+L6mZB0OJMOOVN3gmJJQqk7x8rXYZosZgptGWzS7Ijh
	 y6hmBt2f+Vsam3tIeNWA42Sq92m7VPORnBJumfMNHVbh7SCWYY3ISnb8DYIootWaaW2Of
	 pRkoruHcrFuiNqpyHI3z1TmPp/S5cHi7PMRS6jZskfmO0qbaaRGQnSXRO7qKU5rnXcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451409;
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
	bh=yIG1Z3BoghQGrC/jJnDtNKUPVaVkymZz6ZvzgRj4Yfg=;
	b=KVIe5NIf+HLOpULHIILYMhKVQXsPjxU5ibQgxyET41KIp1RlRBKbwVsZCv8D3H5qbYD6
	 SygI5oZneE3BR0tSrhXc4m1TZbStEGepuQVP6/O5X2soC4BTT1hI0UgXBhrtpTajzG+ws
	 ZFmCGL6bOG0DBjg3/wl7v3w1eamjAJVsTRgILME9VpaV3jjjHAkX+rq9q5m0aHSkhi6EN
	 v2tGpNuXFftRQHOffP/jKe1A8Iua4/6fvOsyoqh9wZH+CL997xsS7ebfdF780oUocjPKC
	 ykpkfithgoVDQCYEYBqjH0u6cAs2SwYXB3UjdjbdJRjmgENCVm3XO1m34ZYxqs7vx8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gpBrH3Cs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0BF606A33B;
	Wed, 16 Dec 2026 20:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0BF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gpBrH3Cs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qU6I0ufUDMfqFZoBE814wdSwFp2eu9hCeEWSpjX3ZrtDBUfOAa4tjLmqMuzUgPe6/NBXYUT+WIwyga2+D0wOvBofwa2+LHyHl+cidtTh7k/0oLIcKBEOtZnQ7eaFA27rcxE3VZMbUGh8YcJRxP8Kx3j+4/F2zKs8ZxFjPQPQPT3M8mfFYsfLWFAmSqW+JRzANqxg2tRI6mmL3HN9b32ReUj69Vyq8lS8UAFH8L/dlBnaPl7YviUteImPXt/tkPaUJHaVHJA8tghPLZW4D4TzZdYshEhZaptFOvPlXPZmoJPEF3jMJRhZWusfTbMe8ftgQ0rVJg2mQu6DSYDD5ZrxeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yIG1Z3BoghQGrC/jJnDtNKUPVaVkymZz6ZvzgRj4Yfg=;
 b=wFujkRP4ybSK2IQxCOeu1kFxCMUxIHYp4geebpuHeQALQNSLrNI+DZSVZbT/qDQsMNZCzQ5WK4l0Q4bNSrrhk6KRLMjZqBDoOaVQ3RbHOocD79PhiGFIhMWglNmd9XaRj6ldTsX4aym/M0E8WN3IYg7jToeRL7cHiySygeL4eGThJ8RCmyGq6sWMGHrxL1ntrtYLlO4r1VlQGosRSnL1/hO5Ofxy25ysBstVRdwXxqit48yBUwaTq8fv+4f/UTx+voqdzabWN2N+FLI6/c+DmJ8r8rgtPtBT2R5a7ZZvNagVlHLWB6Z+2qXdR03VQuaAk7z8vQMJkiFdoXcFIionUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yIG1Z3BoghQGrC/jJnDtNKUPVaVkymZz6ZvzgRj4Yfg=;
 b=gpBrH3CsyC394IDOk03htAgERa1ra5BqwqRbr83HgbOtMyfccit5MbO/wxwYRd5l9gVac+FudU9BhcnlWP1fxo8bedCJGm6ePYJcVudDszt2jLux7kt+bGNR7ZPxWcQfMYz94/1ox18cn23haVMsdObwhOeD7xdn00yTHSZ8gWg7x509sqtdoPyWk1y3pejvBbSK8GCIC9dTFfgo4MCjW7hSvNireo5lGNlaaN3mikDqrlLIZagGeA/+KDI+NPoD6PpGFdUuXzUx5UCYhpnzJerW/VUJJpYwE4uRGECf1I4aFNNi1QLwQ0FkA98RA/qnhyXvnbYue6QAqSfXwE81eg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:09 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:09 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:54 -0500
Subject: [PATCH for 7.6 03/26] ramfs: use alloc_folio_pages_exact() in
 ramfs_nommu_expand_for_mapping()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-3-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQZPR01CA0084.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::21) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3eb2ff5c-ada3-46bb-4223-08df5baf9b43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	mzoAxUS8eJ0PTjygwuOjXyVz+xmVoemigVmc9yn6E02Uqz0Wz77EfiH6yzNshDKl4g66vNM6FyDpCW+6wqC2wAIEdbHmAI2Z8jgWXmDByEOrkGu8VrhHyXNqCg8eVyElzER9BXf1O0IwDP8eV7PVljy/H6xAWY0U/8mLxld+yxg5srdNfZf8zP+xDBhvcgZBqPKhV39LdounJtgzF/x6v3pdEpizkYdP7j1n8xR6r+HnCoFU402kKkfcJ40molRJ9kZ0o6I7ATy9T/2lloW+t9GlMARvPz1C5JETD2SjobMuC+axamKIHnVoJ9/PUgjKti9BT5Iuc6g9TfvkBP09zywXMHE2TUTMiRX4qoWCrAK7QlvkKH55/JjuDYedrpzUH0wqnbXtjHGpnm/+Z5z9+HnZwbTOxtuCrX6d7ggK1wanZOhIhF/wUv5ILEoOvJN99gojine8MqUyULoAAY4d11PwPXKB3UZR+W+05xkWlvFMeJC79p3An/fMfJJdG77yWxeYoKJlemM6c/CZmMEZI7Ic03GVCTIgeBK6SOngUXyLcKaR2u4aNQGRD4QcdIeglgsPH4tTU9Ksi7qcVdUHK1sHCy4ka/H5X0GYGbz2khrZmnJaFEt7eZzYO9sY3JS8inCnGkwQq2BUnypl9ueBO/WQU6AEqhrPB5m64wAup9Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?US8xR2pHbjgwdE42QUZqWHhNR2w4SnZZM05sZ3pvZ0ZOUGlFNXpncWVBVGFW?=
 =?utf-8?B?d1NDeStaY3p1VWV4M0R2RWRBb2E0S1R1NUlWRHdpZkc3a2w5c1pPNlNlUTlW?=
 =?utf-8?B?Zk5ORmdaL1cvMXB4enNYc2hGQ1ZNV296UVA1NmJyUW1kQTF1WGR1Slp4Z1l4?=
 =?utf-8?B?b2tYZkdCTFBNaTQ1ZzlkZ29VdVJ1aUh5U3VZWXpIWW1GUzRYOWo5YTY2TytR?=
 =?utf-8?B?dFVpRlRtSG5CSmVwR3h6cjBaMyt4dnpBMDNnaWJwdmRFM1hFVkxLdnZYc2Qw?=
 =?utf-8?B?aWpFQkZ5U2lhZk5mR0FpVFFEaEMwKzdoWm9kQzM2cStWRk05MFNCY2dlTitr?=
 =?utf-8?B?YU5NejZUUWg1QWQ5M3hnZXR6Rm40MHVld09CaDV5SW01VDlSU2dzSGw0aGdh?=
 =?utf-8?B?dWg2Z1ZyWUpEV1ZDcFM3cEc0WXd2S1Y3VDZhbWZzVE03QjdwYVFIYmNucU1H?=
 =?utf-8?B?ekJpb0hzTEkxQjBEVVJhVDE4VTg2WWZZSC9jL3hCVUVTaFErZit1RlBhSWhS?=
 =?utf-8?B?MmFjZFFGV0t2ZXdGR3hyNUxGTFRuSmFrbzdrSE41N2tncDFGYWl1Rnl4TlIw?=
 =?utf-8?B?d1NST0JVSTJ0emZnYUNRck5CU3N0aC9iRS9ueWlWWTU2U1prblhaaVlnYjdt?=
 =?utf-8?B?OE0vaFN1UGJIdFVObnA3ZkdaRlNCZ2tEY3BlL1ljSVBoUHRja2xGRUVrallw?=
 =?utf-8?B?UUJSaVNIQk81UkNPQ1ZrNCtVZXN4V1pNOWgzSjNkc252Ylc5bW5pMytGcFh4?=
 =?utf-8?B?alA2cFBKc241SmE4RTNSNmVjbzNGZ3VPdDdFZXg2V005c3dvdkxmTVY1L0VP?=
 =?utf-8?B?MHdNakJJZTRnak5VNStTQU55WnI0a1g1L0V4UWNhRktvL0tLVitldnVJbzZt?=
 =?utf-8?B?OC9JTkpPS1FZWVpXY0dtWlUyekFEbHl2dTJZb0VIdm5vQ2ttTU50eFEzTE93?=
 =?utf-8?B?QVUxT1UzMjBibFN1eURUa0ozUlh5NjNwYjlKeDRzL3dyN0JwampvOXIyNGRP?=
 =?utf-8?B?bjNaNlA2M2JKZjNTL1pUYUkxL3JLSDd3SDNIWnhyZFk2NWlJbHBjSEJvTURo?=
 =?utf-8?B?RG4vS2tNRDdDYzg3dnU2M1c4d1dkc2NoVVZZd3NHTVJaOUN3dHhGT2VUYkRl?=
 =?utf-8?B?Wll4bittVzg0Q0R1WmtqK1JQeHZwcDZ2Z3psL2FWZGl5OFN2cjlVREEwekZH?=
 =?utf-8?B?dE1OUDJDS3JmTzhobldSdXMvaU8vTDNUUzJkOWp6Zmh1OUlMNUFDTEdrenNL?=
 =?utf-8?B?TWI1d2lpZ3g5LzNCRndqU2JUNU9sTE91NXY3OUFUbC8wWktWUC9tTnFieUZO?=
 =?utf-8?B?dnZIREtTbjhOdzV5S1ZwREpON1d3cHhBS3FzT1R4NXJvWC9pajlJdFFwL3da?=
 =?utf-8?B?TDVNcjkzS25sU0xyUnU2SXluRmsxajJISVpJM3RiWHBGbXRtWmh0N25OZ1VO?=
 =?utf-8?B?T3oyd2k3RW04MFVER21qSUhLUWJPdFBmZFJMYjR2RnBHRkNaRXhQN0p2MEZX?=
 =?utf-8?B?cFc5cDlWZ0tIUzhVd2dtMi95eEczNzNxci9xVTBSSkN1cFN4WHpLQWZFWnU5?=
 =?utf-8?B?bzhTSUFUMGR1bm1jMk9LeVFqcWtEOXNQNG9SMUtjem1NcGpwNUJQSmxlemN1?=
 =?utf-8?B?S0YycWl2TWxUdkdjZW5LY2dLMTFiS1lMRDRlSXkyR0lWclpFc0dZL215RFZa?=
 =?utf-8?B?dkMzWW5BM3JqVzdCWTE2VWhHMmlQcnNjd0ROTUc0anlHTTRaKzVabkZYL2pQ?=
 =?utf-8?B?SmtwSWM1RDlDQVdBUGFoY1hTVTF0aDE5NFZoVzZoRTRQYS9lYSs1cUZwVnVi?=
 =?utf-8?B?VHcrRFA5d284MnpMWTl1QU83MzNvTUVTSnZERGQ5L2FLT3I4T3ZpcGRVYUhk?=
 =?utf-8?B?cGRWQlRNd3pZR0NXKzNLNG5veTRobFFNRUN3QUpzamV5TFZrSmFwRHkzbk8x?=
 =?utf-8?B?cENBL0t2SUxOZ0hmYlBSSFVPZUw0aTJpWTFoOENITytCN2dLWXhvU0xDNTRH?=
 =?utf-8?B?SGdMY0pFRlhyaFd4UjhsVGVYNFJ2WUJ0L1RyYWVMNTZKQ2hWMnNUdUs0RVk5?=
 =?utf-8?B?V3hrYXhuNmlJa2xwaFZXaVd5NVBBYXdwQ0JPQzlZRkdaV251R1hZZDBlL3Zh?=
 =?utf-8?B?VGxTQ216aVZiRnJBMlVSNFhBRC82V1hDOElEc2ZUb1NrS1FRREcvYUVIeEEr?=
 =?utf-8?B?YUxoQlhPYmF6NUljNVByMkg3YzJWY1NOSTZmd1pkcWl6M25Nc1h0b3F6Rlhk?=
 =?utf-8?B?b29BaUx3bWdpOUhnVXVHb2RkVEJ4S1NIOTNKdjNUUURWZndOY0pIWGRyc1F1?=
 =?utf-8?Q?TqSBXkmrJUWXAop30U?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3eb2ff5c-ada3-46bb-4223-08df5baf9b43
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:09.4712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AGy4ILkie0iMhHgaHZQdMm1qbccOAYbPd9LCnDiAMlRjuszCzlWt7Lzw0+oBD7Bq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982

ramfs_nommu_expand_for_mapping() allocates a contiguous block of pages,
splits them into order-0 pages, trims excess trailing pages, and inserts
the kept pages into the inode's page cache. These are rmappable order-0
folios, so use alloc_folio_pages_exact() instead.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 fs/ramfs/file-nommu.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/fs/ramfs/file-nommu.c b/fs/ramfs/file-nommu.c
index 7ed6fba134c67..1584ea3076234 100644
--- a/fs/ramfs/file-nommu.c
+++ b/fs/ramfs/file-nommu.c
@@ -61,7 +61,7 @@ const struct inode_operations ramfs_file_inode_operations = {
  */
 int ramfs_nommu_expand_for_mapping(struct inode *inode, size_t newsize)
 {
-	unsigned long npages, xpages, loop;
+	unsigned long npages, loop;
 	struct page *pages;
 	unsigned order;
 	void *data;
@@ -84,20 +84,11 @@ int ramfs_nommu_expand_for_mapping(struct inode *inode, size_t newsize)
 
 	/* allocate enough contiguous pages to be able to satisfy the
 	 * request */
-	pages = alloc_pages(gfp, order);
+	npages = (newsize + PAGE_SIZE - 1) >> PAGE_SHIFT;
+	pages = alloc_folio_pages_exact(npages, gfp);
 	if (!pages)
 		return -ENOMEM;
 
-	/* split the high-order page into an array of single pages */
-	xpages = 1UL << order;
-	npages = (newsize + PAGE_SIZE - 1) >> PAGE_SHIFT;
-
-	split_page(pages, order);
-
-	/* trim off any pages we don't actually require */
-	for (loop = npages; loop < xpages; loop++)
-		__free_page(pages + loop);
-
 	/* clear the memory we allocated */
 	newsize = PAGE_SIZE * npages;
 	data = page_address(pages);

-- 
2.53.0

